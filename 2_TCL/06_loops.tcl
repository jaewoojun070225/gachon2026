#!/usr/bin/env tclsh
# =============================================================
# 06_loops.tcl : 반복문 while / for / foreach , break / continue
# =============================================================

# ---- while : 조건이 참인 동안 반복 ----------------------------
set i 1
while {$i <= 3} {
    puts "while : i = $i"
    incr i
}

# ---- for {초기} {조건} {증감} {본문} --------------------------
for {set i 0} {$i < 5} {incr i} {
    puts -nonewline "$i "
}
puts ""

# 1 부터 10 까지의 합
set sum 0
for {set i 1} {$i <= 10} {incr i} {
    set sum [expr {$sum + $i}]
}
puts "sum 1..10 = $sum"

# 2씩 증가 / 거꾸로
for {set i 10} {$i > 0} {incr i -2} { puts -nonewline "$i " }
puts ""

# ---- foreach : 리스트의 원소를 하나씩 (가장 많이 씀) ----------
foreach fruit {apple banana grape} {
    puts "I like $fruit"
}

# 두 개씩 꺼내기
foreach {name score} {Kim 90 Lee 75 Park 88} {
    puts "$name : $score"
}

# 두 리스트를 동시에
foreach day {Mon Tue Wed} temp {12 15 9} {
    puts "$day temperature = $temp C"
}

# ---- break / continue ----------------------------------------
puts "--- continue : skip odd numbers ---"
for {set i 1} {$i <= 10} {incr i} {
    if {$i % 2 == 1} { continue }    ;# 홀수는 건너뜀
    puts -nonewline "$i "
}
puts ""

puts "--- break : stop at first negative ---"
foreach v {5 8 3 -1 7 2} {
    if {$v < 0} {
        puts "found negative $v -> stop"
        break                        ;# 반복 종료
    }
    puts "value $v"
}

# ---- 중첩 반복 : 별 찍기 ---------------------------------------
for {set row 1} {$row <= 4} {incr row} {
    puts [string repeat "*" $row]
}

# ---- 중첩 반복 : 구구단 2단 ~ 3단 -------------------------------
for {set d 2} {$d <= 3} {incr d} {
    for {set k 1} {$k <= 9} {incr k} {
        puts -nonewline [format "%dx%d=%-3d" $d $k [expr {$d * $k}]]
    }
    puts ""
}

# [실습 과제]
#  1) 1 부터 100 까지 3의 배수의 합을 구하세요.
#  2) 다음 모양을 출력하세요.
#        *
#       ***
#      *****
