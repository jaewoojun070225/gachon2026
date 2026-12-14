#!/usr/bin/env tclsh
# =============================================================
# 12_scope.tcl : 변수 범위 global / upvar
#   proc 안의 변수는 기본적으로 "지역 변수" 입니다.
# =============================================================

set count 100            ;# 전역 변수

proc local_test {} {
    set count 1          ;# proc 안에서 만든 새 지역 변수
    return $count
}
puts "local_test returns [local_test], global count is still $count"

proc cannot_see {} {
    # proc 안에서는 바깥의 count 가 보이지 않음
    return [info exists count]
}
puts "global visible inside proc? [cannot_see]"

# global : 전역 변수를 proc 안에서 사용
proc add_count {n} {
    global count
    incr count $n
}
add_count 5
puts "after add_count : count = $count"

# ::변수 : global 선언 없이 전역 변수를 직접 지정
proc reset_count {} {
    set ::count 0
}
reset_count
puts "after reset     : count = $count"

# upvar : 호출한 쪽의 변수를 "참조"로 받기 (변수 이름을 넘김)
proc double_it {varName} {
    upvar 1 $varName v       ;# v 는 호출자의 변수와 같은 변수
    set v [expr {$v * 2}]
}
set x 21
double_it x
puts "double_it x     : x = $x"

proc push {listVar value} {
    upvar 1 $listVar lst
    lappend lst $value
}
set stack {}
push stack 1 ; push stack 2 ; push stack 3
puts "stack           : $stack"

# 배열은 값으로 넘길 수 없으므로 upvar 로 넘김
proc print_array {arrName} {
    upvar 1 $arrName a
    foreach k [lsort [array names a]] { puts "  $k = $a($k)" }
}
array set color {apple red banana yellow}
print_array color

# [실습 과제]
#  1) 전역 변수 total 에 값을 더하는 proc add_total {n} 을 만들어 보세요.
#  2) upvar 를 사용해 두 변수의 값을 바꾸는 proc swap {aName bName} 을 만드세요.
