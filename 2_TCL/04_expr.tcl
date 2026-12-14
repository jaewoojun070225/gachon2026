#!/usr/bin/env tclsh
# =============================================================
# 04_expr.tcl : 수식 계산 expr
#   - Tcl 자체는 문자열만 다루며, 계산은 expr 명령이 담당
#   - expr 의 인자는 항상 { } 로 감싸는 습관! (빠르고 안전)
# =============================================================

set a 7
set b 2

puts "a + b  = [expr {$a + $b}]"
puts "a - b  = [expr {$a - $b}]"
puts "a * b  = [expr {$a * $b}]"
puts "a / b  = [expr {$a / $b}]      (정수 / 정수 = 정수)"
puts "a / b  = [expr {$a / double($b)}]    (실수 나눗셈)"
puts "a % b  = [expr {$a % $b}]      (나머지)"
puts "a ** b = [expr {$a ** $b}]     (거듭제곱)"

# 비교 / 논리 연산 결과는 1(참) 또는 0(거짓)
puts "a > b            : [expr {$a > $b}]"
puts "a == 7 && b < 3  : [expr {$a == 7 && $b < 3}]"
puts "a < 0 || b < 0   : [expr {$a < 0 || $b < 0}]"
puts "!(a > b)         : [expr {!($a > $b)}]"

# 문자열 비교는 eq / ne
puts "\"abc\" eq \"abc\"   : [expr {"abc" eq "abc"}]"

# 수학 함수
puts "sqrt(16)   = [expr {sqrt(16)}]"
puts "abs(-5)    = [expr {abs(-5)}]"
puts "round(2.6) = [expr {round(2.6)}]"
puts "int(9.9)   = [expr {int(9.9)}]"
puts "max(3,8,5) = [expr {max(3,8,5)}]"
puts "pow(2,10)  = [expr {pow(2,10)}]"

# 삼항 연산자  조건 ? 참일때값 : 거짓일때값
set score 85
puts "result = [expr {$score >= 60 ? "PASS" : "FAIL"}]"

# 응용 1 : 원의 넓이
set r 3.0
set pi 3.14159
puts [format "circle area (r=%.1f) = %.2f" $r [expr {$pi * $r * $r}]]

# 응용 2 : 섭씨 -> 화씨
set c 25
puts "$c C = [expr {$c * 9.0 / 5 + 32}] F"

# 응용 3 : 짝수 / 홀수
set n 13
puts "$n is [expr {$n % 2 == 0 ? "even" : "odd"}]"

# 16진수 / 2진수 비트 연산도 가능
puts "0x1F = [expr {0x1F}] , 6 & 3 = [expr {6 & 3}] , 1 << 4 = [expr {1 << 4}]"

# [실습 과제]
#  1) 가로 4.5, 세로 3 인 직사각형의 넓이와 둘레를 출력하세요.
#  2) 화씨 100 도를 섭씨로 바꿔 소수점 1자리로 출력하세요.
