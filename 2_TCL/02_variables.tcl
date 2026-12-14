#!/usr/bin/env tclsh
# =============================================================
# 02_variables.tcl : 변수 - set / unset / incr / append / info exists
#   Tcl 의 모든 값은 "문자열(string)" 입니다. 타입 선언이 없습니다.
# =============================================================

# set 변수이름 값   (대입)
set name   "Kim"
set age    20
set height 175.5

# $변수이름 : 변수의 값을 꺼내기 (변수 치환)
puts "name = $name, age = $age, height = $height"

# set 변수이름 (값 없이) : 현재 값을 돌려줌
puts "set age -> [set age]"

# 변수 이름 뒤에 글자가 바로 붙으면 ${ } 로 경계를 표시
set fruit "apple"
puts "I like ${fruit}s"      ;# I like apples
# puts "I like $fruits"     <- 에러! fruits 라는 변수를 찾음

# incr : 정수 증가 / 감소
set count 0
incr count          ;# 1
incr count 10       ;# 11
incr count -3       ;# 8
puts "count = $count"

# append : 문자열 뒤에 이어 붙이기
set msg "Hello"
append msg ", " "Tcl"
puts "msg = $msg"

# 값 바꾸기 (swap)
set a 3
set b 5
set tmp $a
set a $b
set b $tmp
puts "after swap : a = $a, b = $b"

# info exists : 변수가 만들어져 있는지 확인 (1 = 있음, 0 = 없음)
puts "name exists?  [info exists name]"
puts "phone exists? [info exists phone]"
if {![info exists phone]} {
    set phone "unknown"
}
puts "phone = $phone"

# unset : 변수 삭제
unset count
puts "count exists? [info exists count]"

# 환경 변수는 env 라는 배열에 들어 있습니다
puts "HOME = $env(HOME)"

# [실습 과제]
#  1) 변수 x 에 10, y 에 3 을 넣고 "x=10, y=3" 형태로 출력하세요.
#  2) 존재하지 않는 변수를 $ 로 읽으면 어떤 에러 메시지가 나오는지 확인하세요.
