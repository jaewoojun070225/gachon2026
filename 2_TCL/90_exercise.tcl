#!/usr/bin/env tclsh
# =============================================================
# 90_exercise.tcl : 종합 실습 과제 (약 30분)
#   아래 proc 들의 TODO 를 채워 완성하세요.
#   맨 아래 테스트 코드가 모두 PASS 가 되면 성공!
#   정답 예시는 91_exercise_solution.tcl
# =============================================================

# 과제 1. 구구단 n 단을 리스트로 돌려주기
#   gugu 3  ->  {3 6 9 12 15 18 21 24 27}
proc gugu {n} {
    # TODO
    return {}
}

# 과제 2. 리스트의 최댓값 / 최솟값 / 평균을 {max min avg} 리스트로 돌려주기
#   stats {4 8 6}  ->  {8 4 6.0}
proc stats {nums} {
    # TODO
    return {}
}

# 과제 3. 1 ~ n 까지 FizzBuzz 결과를 리스트로 돌려주기
#   3의 배수 -> Fizz, 5의 배수 -> Buzz, 15의 배수 -> FizzBuzz, 나머지 -> 숫자
#   fizzbuzz 5  ->  {1 2 Fizz 4 Buzz}
proc fizzbuzz {n} {
    # TODO
    return {}
}

# 과제 4. 단어의 첫 글자만 대문자로 바꾸기
#   capitalize {hello tcl world}  ->  {Hello Tcl World}
proc capitalize {words} {
    # TODO
    return {}
}

# 과제 5. 문자열에서 모음(a e i o u) 개수 세기 (대소문자 무시)
#   count_vowels "Hello World"  ->  3
proc count_vowels {s} {
    # TODO
    return 0
}

# ------------------------- 테스트 (수정하지 마세요) -------------------------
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
