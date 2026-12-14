#!/usr/bin/env tclsh
# =============================================================
# 13_file_io.tcl : 파일 입출력 open / puts / gets / read / close , file 명령
# =============================================================

# 스크립트가 있는 폴더 기준으로 경로 만들기 (어디서 실행해도 동작)
set DIR     [file dirname [file normalize [info script]]]
set OUT_DIR [file join $DIR out]
file mkdir $OUT_DIR                      ;# 이미 있어도 에러 없음

# 1) 파일 쓰기 : open 파일이름 w (새로 쓰기) / a (이어 쓰기)
set fname [file join $OUT_DIR memo.txt]
set fh [open $fname w]
puts $fh "Line 1 : Hello"
puts $fh "Line 2 : Tcl"
puts $fh ""
puts $fh "Line 4 : File I/O"
close $fh                                ;# 꼭 닫기!
puts "written : $fname"

# 2) 파일 읽기 - 한 줄씩 (gets 는 읽은 글자 수, 파일 끝이면 -1 을 돌려줌)
set fh [open $fname r]
set n 0
while {[gets $fh line] >= 0} {
    incr n
    if {$line eq ""} { continue }        ;# 빈 줄은 건너뛰기
    puts "  read $n : $line"
}
close $fh
puts "lines read : $n"

# 3) 파일 읽기 - 통째로 read 한 뒤 줄 단위로 split
set fh [open $fname r]
set content [read $fh]
close $fh
set lines [split [string trimright $content "\n"] "\n"]
puts "total lines (read + split) : [llength $lines]"

# 4) 이어 쓰기 (실행 기록 남기기)
set log [open [file join $OUT_DIR run.log] a]
puts $log "[clock format [clock seconds] -format {%Y-%m-%d %H:%M:%S}] 13_file_io.tcl executed"
close $log

# 5) 구구단을 파일로 저장
set fh [open [file join $OUT_DIR gugudan.txt] w]
for {set d 2} {$d <= 9} {incr d} {
    set row {}
    for {set k 1} {$k <= 9} {incr k} { lappend row [format "%dx%d=%2d" $d $k [expr {$d*$k}]] }
    puts $fh [join $row "  "]
}
close $fh
puts "written : out/gugudan.txt"

# 6) file 명령 모음
puts "exists      : [file exists $fname]"
puts "isdirectory : [file isdirectory $OUT_DIR]"
puts "size        : [file size $fname] bytes"
puts "tail        : [file tail $fname]"
puts "dirname     : [file dirname $fname]"
puts "rootname    : [file rootname [file tail $fname]]"
puts "extension   : [file extension $fname]"
puts "join        : [file join home user doc.txt]"

# 7) 복사 / 이름 변경 / 삭제
file copy   -force $fname [file join $OUT_DIR memo_copy.txt]
file rename -force [file join $OUT_DIR memo_copy.txt] [file join $OUT_DIR memo_old.txt]
file delete [file join $OUT_DIR memo_old.txt]

# 8) 파일이 없을 때 확인하고 열기
set missing [file join $OUT_DIR no_such_file.txt]
if {![file exists $missing]} {
    puts "WARNING : [file tail $missing] not found"
}

# [실습 과제]
#  1) data/sample.txt 를 읽어 줄 번호를 붙여 출력하세요.  (예: "  1: Tcl is ...")
#  2) 1 부터 10 까지의 제곱수를 out/squares.txt 에 한 줄씩 저장하세요.
