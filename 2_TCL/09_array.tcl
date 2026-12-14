#!/usr/bin/env tclsh
# =============================================================
# 09_array.tcl : 배열 (연관 배열 / associative array)
#   arr(key) 형태. key 에 숫자뿐 아니라 문자열도 사용 가능
# =============================================================

# 하나씩 설정
set score(Kim)  90
set score(Lee)  75
set score(Park) 88

puts "Kim's score = $score(Kim)"

# array set : 한 번에 설정 (key value key value ...)
array set price {
    apple  1200
    banana  800
    grape  3000
}

puts "size        : [array size price]"
puts "names       : [lsort [array names price]]"
puts "exists apple: [info exists price(apple)]"
puts "exists peach: [info exists price(peach)]"

# 배열 순회 : array names 는 순서가 정해져 있지 않으므로 정렬해서 사용
foreach item [lsort [array names price]] {
    puts [format "  %-7s %5d won" $item $price($item)]
}

# 값 변경 / 계산
incr price(apple) 300
puts "apple new price = $price(apple)"

# 변수로 key 지정
set who Lee
puts "$who -> $score($who)"

# array get : key value 리스트로 꺼내기
puts "array get   : [array get score]"

# parray : 배열 전체 출력 (디버깅용)
parray score

# 개수 세기 : 글자 빈도
set word "mississippi"
foreach ch [split $word ""] {
    if {![info exists cnt($ch)]} { set cnt($ch) 0 }
    incr cnt($ch)
}
foreach ch [lsort [array names cnt]] {
    puts "  '$ch' : $cnt($ch)"
}

# 2차원처럼 쓰기 : key 를 "행,열" 로
for {set r 0} {$r < 2} {incr r} {
    for {set c 0} {$c < 3} {incr c} {
        set m($r,$c) [expr {$r * 3 + $c}]
    }
}
puts "m(1,2) = $m(1,2)"

# 배열 삭제
array unset m

# [실습 과제]
#  1) capital 배열에 Korea/Japan/France 의 수도를 넣고 "Korea -> Seoul" 형태로 출력하세요.
#  2) "hello world" 에서 각 글자가 몇 번 나오는지 세어 보세요 (공백 제외).
