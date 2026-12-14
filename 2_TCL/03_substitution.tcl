#!/usr/bin/env tclsh
# =============================================================
# 03_substitution.tcl : 치환(Substitution)과 그룹(Grouping)
#   Tcl 문법의 핵심 3가지 치환
#     $var      : 변수 치환
#     [cmd]     : 명령 치환 (명령을 실행한 결과로 바뀜)
#     \         : 백슬래시 치환 (\n, \t, \$, \[ ...)
#   그룹
#     "..."     : 공백을 포함한 하나의 단어 + 치환 O
#     {...}     : 공백을 포함한 하나의 단어 + 치환 X (그대로)
# =============================================================

set name "Tcl"
set n    7

# 1) 변수 치환
puts "1) Hello, $name! n is $n"

# 2) 명령 치환 : [ ] 안의 명령이 먼저 실행되고 그 결과로 바뀜
puts "2) n * 2 = [expr {$n * 2}]"
puts "2) length of name = [string length $name]"
set double [expr {$n * 2}]
puts "2) double = $double"

# 3) 백슬래시 치환
puts "3) tab\there, newline\nnext line"
puts "3) dollar sign : \$name , bracket : \[expr\] , quote : \""

# 4) 큰따옴표 vs 중괄호
puts "4) \"...\" -> $name [expr {1+1}]"
puts {4) {...} -> $name [expr {1+1}]}

# 5) 중괄호는 "나중에 실행할 코드"를 넘길 때 사용 (if, for, proc 본문 등)
set code {puts "5) evaluated later : name=$name"}
eval $code

# 6) 한 단어 = 한 인자. 공백이 있으면 반드시 그룹으로 묶기
set title "My First Script"
puts "6) title = $title"
# set title My First Script   <- 에러! 인자가 너무 많음

# 7) 명령 치환은 안쪽부터 실행
puts "7) [string toupper [string range "hello world" 0 4]]"   ;# HELLO

# 8) 긴 명령은 줄 끝 '\' 로 다음 줄에 이어 쓰기
puts "8) [string repeat \
          "ab" 3]"

# [실습 과제]
#  1) set a 5 ; set b 7 일 때 "5 + 7 = 12" 가 출력되도록 한 줄로 작성하세요.
#  2) puts {$a + $b} 와 puts "$a + $b" 의 차이를 확인하세요.
