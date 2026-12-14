#!/usr/bin/env tclsh
# =============================================================
# 18_project_wordcount.tcl : [미니 프로젝트 2] 단어 세기 프로그램
#   텍스트 파일을 읽어 줄 수 / 단어 수 / 글자 수와
#   가장 많이 나온 단어 Top 5 를 출력합니다. (리눅스 wc 명령 따라 만들기)
#   실행 : tclsh 18_project_wordcount.tcl ?파일이름?
# =============================================================

set DIR  [file dirname [file normalize [info script]]]
set FILE [file join $DIR data sample.txt]
if {$argc >= 1} { set FILE [lindex $argv 0] }

if {![file exists $FILE]} {
    puts "ERROR : file not found -> $FILE"
    exit 1
}

set fh [open $FILE r]
set text [read $fh]
close $fh

# ---- 1. 줄 / 단어 / 글자 수 -----------------------------------------
set lines [split [string trimright $text "\n"] "\n"]
set nchar [string length $text]

# 소문자로 바꾸고, 문장 부호를 공백으로 바꾼 뒤 단어 리스트 만들기
set clean [string map {. " " , " " ! " " ? " " ; " " : " " \" " "} [string tolower $text]]
set words {}
foreach w [split $clean " \t\n"] {
    if {$w ne ""} { lappend words $w }
}

puts [format "file  : %s" [file tail $FILE]]
puts [format "lines : %d" [llength $lines]]
puts [format "words : %d" [llength $words]]
puts [format "chars : %d" $nchar]

# ---- 2. 단어별 개수 (dict incr) ---------------------------------
set freq [dict create]
foreach w $words { dict incr freq $w }
puts [format "unique words : %d" [dict size $freq]]

# ---- 3. 개수 기준 정렬 -> Top 5 ----------------------------------
set pairs {}
dict for {w c} $freq { lappend pairs [list $w $c] }
set pairs [lsort -dictionary -index 0 $pairs]            ;# 같은 개수면 알파벳 순
set pairs [lsort -integer -decreasing -index 1 $pairs]   ;# 개수 많은 순

puts "\n--- Top 5 words ---"
foreach p [lrange $pairs 0 4] {
    lassign $p w c
    puts [format "  %-8s %2d  %s" $w $c [string repeat "*" $c]]
}

# ---- 4. 가장 긴 단어 --------------------------------------------
set longest ""
foreach w [dict keys $freq] {
    if {[string length $w] > [string length $longest]} { set longest $w }
}
puts "\nlongest word : $longest ([string length $longest] letters)"

# ---- 5. 특정 단어가 들어 있는 줄 찾기 (리눅스 grep 따라 하기) --------
set key "command"
puts "\n--- lines containing '$key' ---"
set n 0
foreach l $lines {
    incr n
    if {[string match -nocase "*$key*" $l]} { puts "  $n: $l" }
}

# [실습 과제]
#  1) 길이가 3 글자 이하인 단어(the, a, is ...)는 세지 않도록 바꿔 보세요.
#  2) 찾을 단어(key)를 명령행 두 번째 인자로 받도록 바꿔 보세요.
