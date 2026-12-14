#!/usr/bin/env tclsh
# =============================================================
# 91_exercise_solution.tcl : 90_exercise.tcl 정답 예시
#   (정답은 하나가 아닙니다. 테스트를 통과하면 모두 정답!)
# =============================================================

# 과제 1
proc gugu {n} {
    set r {}
    for {set i 1} {$i <= 9} {incr i} {
        lappend r [expr {$n * $i}]
    }
    return $r
}

# 과제 2
proc stats {nums} {
    set sorted [lsort -real $nums]
    set sum 0
    foreach v $nums { set sum [expr {$sum + $v}] }
    set avg [expr {double($sum) / [llength $nums]}]
    return [list [lindex $sorted end] [lindex $sorted 0] $avg]
}

# 과제 3
proc fizzbuzz {n} {
    set r {}
    for {set i 1} {$i <= $n} {incr i} {
        if {$i % 15 == 0} {
            lappend r FizzBuzz
        } elseif {$i % 3 == 0} {
            lappend r Fizz
        } elseif {$i % 5 == 0} {
            lappend r Buzz
        } else {
            lappend r $i
        }
    }
    return $r
}

# 과제 4
proc capitalize {words} {
    set r {}
    foreach w $words {
        lappend r "[string toupper [string index $w 0]][string range $w 1 end]"
    }
    return $r
}
# 참고 : string totitle $w 를 써도 됩니다.

# 과제 5
proc count_vowels {s} {
    set n 0
    foreach ch [split [string tolower $s] ""] {
        if {[string first $ch "aeiou"] >= 0} { incr n }
    }
    return $n
}

# ------------------------- 테스트 -------------------------
proc check {name got expected} {
    if {$got eq $expected} {
        puts [format "  PASS  %-28s" $name]
        return 1
    }
    puts [format "  FAIL  %-28s got {%s} expected {%s}" $name $got $expected]
    return 0
}
set pass 0
incr pass [check "gugu 3"            [gugu 3]            {3 6 9 12 15 18 21 24 27}]
incr pass [check "stats {4 8 6}"     [stats {4 8 6}]     {8 4 6.0}]
incr pass [check "fizzbuzz 15"       [fizzbuzz 15]       {1 2 Fizz 4 Buzz Fizz 7 8 Fizz Buzz 11 Fizz 13 14 FizzBuzz}]
incr pass [check "capitalize"        [capitalize {hello tcl world}] {Hello Tcl World}]
incr pass [check "count_vowels"      [count_vowels "Hello World"]   3]
puts "\nscore : $pass / 5"
