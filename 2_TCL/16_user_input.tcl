#!/usr/bin/env tclsh
# =============================================================
# 16_user_input.tcl : 키보드 입력 gets stdin  - 숫자 맞추기 게임
#   실행 : tclsh 16_user_input.tcl
#   gets stdin 변수  -> 한 줄 입력을 변수에 저장, 입력이 끝나면(Ctrl+D) -1
# =============================================================

# 1) 이름 입력
puts -nonewline "What is your name? "
flush stdout                      ;# -nonewline 뒤에는 flush 로 화면에 바로 표시
if {[gets stdin name] < 0 || $name eq ""} { set name "guest" }
puts "Hello, $name!"

# 2) 숫자 두 개 입력받아 더하기
puts -nonewline "Enter two numbers (ex: 3 5) : "
flush stdout
if {[gets stdin line] >= 0 && [llength $line] == 2} {
    lassign $line x y
    if {[string is double -strict $x] && [string is double -strict $y]} {
        puts "$x + $y = [expr {$x + $y}]"
    } else {
        puts "not numbers"
    }
} else {
    puts "need exactly two numbers"
}

# 3) 숫자 맞추기 게임 : 1 ~ 100 사이 숫자를 7번 안에 맞추기
set answer [expr {int(rand() * 100) + 1}]
set tries 0
puts "\nGuess my number (1 ~ 100). You have 7 chances."
while {$tries < 7} {
    puts -nonewline "guess [expr {$tries + 1}] > "
    flush stdout
    if {[gets stdin g] < 0} { puts "\n(input ended)" ; break }
    if {![string is integer -strict $g]} { puts "  please type a number" ; continue }
    incr tries
    if {$g < $answer} {
        puts "  UP"
    } elseif {$g > $answer} {
        puts "  DOWN"
    } else {
        puts "  Correct! $name found it in $tries tries."
        break
    }
}
if {$tries >= 7 && $g != $answer} { puts "Game over. The answer was $answer." }

# [실습 과제]
#  1) 게임이 끝나면 "Play again? (y/n)" 을 물어 다시 할 수 있게 바꿔 보세요.
#  2) 시험 점수를 계속 입력받다가 빈 줄을 입력하면 평균을 출력하는 프로그램을 만드세요.
