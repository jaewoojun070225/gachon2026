#!/usr/bin/env tclsh
# =============================================================
# 11_proc.tcl : 프로시저(함수) proc
#   proc 이름 {인자 목록} {본문}
#   - return 이 없으면 마지막 명령의 결과가 반환값
# =============================================================

# 기본 형태
proc square {x} {
    return [expr {$x * $x}]
}
puts "square 5 = [square 5]"

# 인자 두 개
proc add {a b} {
    return [expr {$a + $b}]
}
puts "add 3 4 = [add 3 4]"

# 반환값 없이 출력만 하는 proc
proc greet {name} {
    puts "Hello, $name!"
}
greet Kim

# 기본값(default) 이 있는 인자 : {이름 기본값}
proc power {base {exp 2}} {
    set r 1
    for {set i 0} {$i < $exp} {incr i} { set r [expr {$r * $base}] }
    return $r
}
puts "power 3   = [power 3]"
puts "power 2 8 = [power 2 8]"

# 가변 인자 : 마지막 인자 이름을 args 로 하면 나머지가 리스트로 들어옴
proc sum {args} {
    set total 0
    foreach v $args { set total [expr {$total + $v}] }
    return $total
}
puts "sum 1 2 3 4 5 = [sum 1 2 3 4 5]"

# 조건에 따라 일찍 return
proc grade {score} {
    if {$score >= 90} { return A }
    if {$score >= 80} { return B }
    if {$score >= 70} { return C }
    return F
}
foreach s {95 83 71 40} { puts "  $s -> [grade $s]" }

# 여러 값 반환 : 리스트로 돌려주고 lassign 으로 받기
proc min_max {values} {
    set s [lsort -real $values]
    return [list [lindex $s 0] [lindex $s end]]
}
lassign [min_max {7 3 9 1 5}] mn mx
puts "min = $mn , max = $mx"

# 참/거짓 반환 : 소수(prime) 판별
proc is_prime {n} {
    if {$n < 2} { return 0 }
    for {set i 2} {$i * $i <= $n} {incr i} {
        if {$n % $i == 0} { return 0 }
    }
    return 1
}
set primes {}
for {set n 1} {$n <= 30} {incr n} {
    if {[is_prime $n]} { lappend primes $n }
}
puts "primes <= 30 : $primes"

# 재귀 : 팩토리얼
proc fact {n} {
    if {$n <= 1} { return 1 }
    return [expr {$n * [fact [expr {$n - 1}]]}]
}
puts "fact 10 = [fact 10]"

# 인자 개수가 틀리면 Tcl 이 사용법을 알려줌
if {[catch {add 1} err]} { puts "error msg -> $err" }

# 정의된 proc 확인
puts "my procs : [lsort [info procs]]"

# [실습 과제]
#  1) 두 수 중 큰 값을 돌려주는 proc bigger {a b} 를 만드세요.
#  2) 리스트를 받아 평균을 돌려주는 proc avg 를 만드세요. (빈 리스트면 0)
#  3) 섭씨를 화씨로 바꾸는 proc c2f 를 만들고 0, 25, 100 을 변환해 보세요.
