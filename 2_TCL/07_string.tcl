#!/usr/bin/env tclsh
# =============================================================
# 07_string.tcl : 문자열 처리 string / format / scan
# =============================================================

set s "Hello, Tcl World"

puts "length       : [string length $s]"
puts "toupper      : [string toupper $s]"
puts "tolower      : [string tolower $s]"
puts "index 0      : [string index $s 0]"
puts "index end    : [string index $s end]"
puts "range 0 4    : [string range $s 0 4]"
puts "range 7 end  : [string range $s 7 end]"
puts "first o      : [string first o $s]"
puts "last  o      : [string last o $s]"
puts "reverse      : [string reverse $s]"

# string match : 패턴 비교 (1 / 0)
#   *  : 아무 글자 0개 이상    ?  : 아무 글자 1개    [abc] : a,b,c 중 하나
puts "match H*     : [string match H* $s]"
puts "match *Tcl*  : [string match *Tcl* $s]"
puts "match ?ello* : [string match ?ello* $s]"
puts "nocase       : [string match -nocase *WORLD $s]"

# string map : 여러 문자열을 한 번에 바꾸기
puts "map          : [string map {Hello Hi World Everyone} $s]"
puts "remove space : [string map {" " ""} $s]"

# string trim : 앞뒤 공백(또는 지정 문자) 제거
set line "   padded text   "
puts "trim         : '[string trim $line]'"
puts "trimleft 0   : [string trimleft 000123 0]"

# string equal / compare
puts "equal        : [string equal abc abc]"
puts "compare      : [string compare apple banana]   (-1 / 0 / 1 : 사전순)"

# string is : 값의 형식 검사
foreach v {123 -4.5 abc 12a} {
    puts [format "  %-5s integer? %d  double? %d  alpha? %d" \
              $v [string is integer $v] [string is double $v] [string is alpha $v]]
}

# string repeat : 같은 문자열 반복
puts [string repeat "=-" 15]

# format : 출력 모양 맞추기 (C 언어 printf 와 같음)
#   %s 문자열  %d 정수  %f 실수  %.2f 소수점 2자리  %5d 5칸  %-10s 왼쪽 정렬 10칸
puts [format "%-8s %5s %7s" Name Score Avg]
puts [format "%-8s %5d %7.2f" Kim 90 88.333]
puts [format "%-8s %5d %7.2f" Lee 75 79.5]
puts [format "hex: %X  zero-pad: %05d  percent: %d%%" 255 42 80]

# scan : 문자열에서 값 꺼내기 (format 의 반대)
scan "Kim 20 175.5" "%s %d %f" nm ag ht
puts "scan -> name=$nm age=$ag height=$ht"

# 응용 : 회문(palindrome) 검사
foreach w {level hello racecar} {
    if {$w eq [string reverse $w]} {
        puts "$w : palindrome"
    } else {
        puts "$w : not palindrome"
    }
}

# 응용 : 한 글자씩 꺼내기
set word "Tcl"
for {set i 0} {$i < [string length $word]} {incr i} {
    puts "  char $i = [string index $word $i]"
}

# [실습 과제]
#  1) "tcl is fun" 의 첫 글자만 대문자로 바꿔 "Tcl is fun" 을 만드세요.
#     (힌트 : string toupper, string range)
#  2) 문자열 "banana" 에 'a' 가 몇 번 나오는지 세어 보세요.
