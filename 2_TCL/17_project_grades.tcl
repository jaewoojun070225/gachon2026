#!/usr/bin/env tclsh
# =============================================================
# 17_project_grades.tcl : [미니 프로젝트 1] 성적 처리 프로그램
#   data/scores.csv 를 읽어
#     1) 학생별 총점 / 평균 / 학점
#     2) 과목별 평균 / 최고점
#     3) 평균 기준 등수
#   를 계산하고 화면과 out/grade_report.txt 에 출력합니다.
#   지금까지 배운 것 총동원 : file, split, list, dict, proc, format, lsort
# =============================================================

set DIR [file dirname [file normalize [info script]]]
set CSV [file join $DIR data scores.csv]
if {$argc >= 1} { set CSV [lindex $argv 0] }

# ---- 학점 계산 proc -------------------------------------------
proc letter {avg} {
    if {$avg >= 90} { return A }
    if {$avg >= 80} { return B }
    if {$avg >= 70} { return C }
    if {$avg >= 60} { return D }
    return F
}

# ---- 1. 파일 읽기 ----------------------------------------------
if {[catch {open $CSV r} fh]} {
    puts "ERROR : $fh"
    exit 1
}
gets $fh header                               ;# 첫 줄 = 제목 줄
set subjects [lrange [split $header ,] 1 end] ;# korean english math

set students [dict create]                    ;# 이름 -> 점수 리스트
while {[gets $fh line] >= 0} {
    set line [string trim $line]
    if {$line eq ""} { continue }
    set fields [split $line ,]
    dict set students [lindex $fields 0] [lrange $fields 1 end]
}
close $fh
puts "subjects : $subjects"
puts "students : [dict size $students]\n"

# ---- 2. 학생별 총점 / 평균 / 학점 ----------------------------------
set result {}                                 ;# {이름 총점 평균 학점} 리스트
dict for {name scores} $students {
    set total 0
    foreach s $scores { incr total $s }
    set avg [expr {double($total) / [llength $scores]}]
    lappend result [list $name $total $avg [letter $avg]]
}

# ---- 3. 평균 기준 내림차순 정렬 -> 등수 ------------------------------
set ranked [lsort -real -decreasing -index 2 $result]

set lines {}
lappend lines [format "%-4s %-6s %6s %7s %5s" Rank Name Total Avg Grade]
lappend lines [string repeat - 32]
set rank 0
foreach r $ranked {
    incr rank
    lassign $r name total avg g
    lappend lines [format "%-4d %-6s %6d %7.2f %5s" $rank $name $total $avg $g]
}

# ---- 4. 과목별 평균 / 최고점 ---------------------------------------
lappend lines ""
lappend lines [format "%-8s %7s %5s %s" Subject Avg Max "Top student"]
lappend lines [string repeat - 36]
for {set i 0} {$i < [llength $subjects]} {incr i} {
    set sum 0 ; set best -1 ; set best_name ""
    dict for {name scores} $students {
        set s [lindex $scores $i]
        incr sum $s
        if {$s > $best} { set best $s ; set best_name $name }
    }
    set avg [expr {double($sum) / [dict size $students]}]
    lappend lines [format "%-8s %7.2f %5d %s" [lindex $subjects $i] $avg $best $best_name]
}

# ---- 5. 학점 분포 (간단한 막대 그래프) -------------------------------
lappend lines ""
foreach g {A B C D F} { set dist($g) 0 }
foreach r $result { incr dist([lindex $r 3]) }
foreach g {A B C D F} {
    lappend lines [format "%s : %-6s (%d)" $g [string repeat "#" $dist($g)] $dist($g)]
}

# ---- 6. 화면 + 파일 출력 -------------------------------------------
set OUT_DIR [file join $DIR out]
file mkdir $OUT_DIR
set report [file join $OUT_DIR grade_report.txt]
set fh [open $report w]
foreach l $lines {
    puts $l
    puts $fh $l
}
close $fh
puts "\nreport saved : $report"

# [실습 과제]
#  1) data/scores.csv 에 자신의 이름과 점수를 한 줄 추가하고 다시 실행해 보세요.
#  2) 평균이 60 미만인 학생 이름만 따로 출력하도록 추가해 보세요.
#  3) 과목을 하나(science) 더 추가해도 프로그램이 그대로 동작하는지 확인하세요.
