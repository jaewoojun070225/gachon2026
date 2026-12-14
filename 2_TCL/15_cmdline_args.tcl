#!/usr/bin/env tclsh
# =============================================================
# 15_cmdline_args.tcl : 명령행 인자 argv / argc / argv0  - 간단한 계산기
#   실행 예)
#     tclsh 15_cmdline_args.tcl 3 + 4
#     tclsh 15_cmdline_args.tcl 10 / 4
#     tclsh 15_cmdline_args.tcl 2 x 8        ( * 는 셸이 파일 이름으로 바꾸므로 x 사용)
# =============================================================

puts "argv0 (script) : $argv0"
puts "argc  (count)  : $argc"
puts "argv  (list)   : $argv"

# 인자가 없으면 사용법 출력
if {$argc != 3} {
    puts "Usage : tclsh 15_cmdline_args.tcl <num1> <op> <num2>"
    puts "        op : + - x /"
    puts "Example run with default values : 3 + 4"
    set argv {3 + 4}
}

lassign $argv a op b

# 숫자 검사
foreach v [list $a $b] {
    if {![string is double -strict $v]} {
        puts "ERROR : '$v' is not a number"
        exit 1
    }
}

switch -- $op {
    +       { set r [expr {$a + $b}] }
    -       { set r [expr {$a - $b}] }
    x       -
    X       { set r [expr {$a * $b}] }
    /       {
        if {$b == 0} { puts "ERROR : divide by zero" ; exit 1 }
        set r [expr {double($a) / $b}]
    }
    default { puts "ERROR : unknown operator '$op'" ; exit 1 }
}
puts "$a $op $b = $r"

# 환경 변수 읽기 : 없으면 기본값
if {[info exists env(USER)]} { set user $env(USER) } else { set user "student" }
puts "Bye, $user!"

# [실습 과제]
#  1) % (나머지) 연산을 추가해 보세요.
#  2) 숫자를 여러 개 받아 모두 더하는 sum.tcl 을 만들어 보세요.  (tclsh sum.tcl 1 2 3 4)
