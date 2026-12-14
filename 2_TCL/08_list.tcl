#!/usr/bin/env tclsh
# =============================================================
# 08_list.tcl : 리스트 (Tcl 에서 가장 중요한 자료구조)
#   리스트 = 공백으로 구분된 원소들의 문자열
# =============================================================

set fruits [list apple banana grape]

puts "list        : $fruits"
puts "llength     : [llength $fruits]"
puts "lindex 0    : [lindex $fruits 0]"
puts "lindex end  : [lindex $fruits end]"
puts "lrange 0 1  : [lrange $fruits 0 1]"

# lappend : 리스트 끝에 추가 (변수 이름을 넘김, $ 없음!)
lappend fruits orange
lappend fruits kiwi melon
puts "lappend     : $fruits"

# linsert / lreplace : 새 리스트를 돌려줌 (원본은 그대로)
puts "linsert     : [linsert $fruits 1 lemon]"
puts "lreplace    : [lreplace $fruits 0 0 APPLE]"
set fruits [lreplace $fruits end end]          ;# 마지막 원소 삭제 후 다시 저장
puts "delete last : $fruits"

# lsearch : 찾기 (없으면 -1)
puts "lsearch grape : [lsearch $fruits grape]"
puts "lsearch peach : [lsearch $fruits peach]"
puts "lsearch -all -inline *an* : [lsearch -all -inline $fruits *an*]"

# lsort : 정렬
set nums {42 7 19 3 88 25}
puts "lsort              : [lsort $nums]          (문자 순서!)"
puts "lsort -integer     : [lsort -integer $nums]"
puts "lsort -integer -decreasing : [lsort -integer -decreasing $nums]"
puts "lsort -unique      : [lsort -unique {b a c a b}]"

# split / join : 문자열 <-> 리스트
set csv "Kim,20,Seoul"
set items [split $csv ,]
puts "split       : $items  (count [llength $items])"
puts "join -      : [join $items -]"
set words [split "Tcl is easy to learn" " "]
puts "words       : [llength $words] words"

# concat : 리스트 합치기
puts "concat      : [concat {1 2} {3 4} 5]"

# lassign : 원소를 변수에 나눠 담기
lassign {Kim 20 Seoul} name age city
puts "lassign     : name=$name age=$age city=$city"

# 리스트 안의 리스트 (중첩 리스트) -> 표(table) 처럼 사용
set students {{Kim 90} {Lee 75} {Park 88}}
foreach st $students {
    lassign $st n sc
    puts "  $n -> $sc"
}
puts "lindex nested : [lindex $students 1 0]"
puts "sort by score : [lsort -integer -decreasing -index 1 $students]"

# 응용 : 합계 / 평균 / 최댓값 / 최솟값
set total 0
foreach n $nums { incr total $n }
set sorted [lsort -integer $nums]
puts "sum=$total avg=[expr {double($total)/[llength $nums]}] min=[lindex $sorted 0] max=[lindex $sorted end]"

# 응용 : 조건에 맞는 원소만 모으기 (필터)
set evens {}
foreach n $nums { if {$n % 2 == 0} { lappend evens $n } }
puts "even numbers : $evens"

# 주의 : 공백이 있는 원소는 list 명령으로 만들어야 안전
set l1 [list "New York" Seoul]
puts "safe list   : $l1  (llength [llength $l1])"

# [실습 과제]
#  1) {kiwi apple mango banana} 를 알파벳 순으로 정렬해 출력하세요.
#  2) {3 9 2 7 5} 에서 5 보다 큰 수만 골라 새 리스트를 만드세요.
