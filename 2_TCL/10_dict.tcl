#!/usr/bin/env tclsh
# =============================================================
# 10_dict.tcl : 딕셔너리 dict (Tcl 8.5+)
#   key-value 쌍. array 와 달리 "값" 이므로 proc 에 넘기거나 중첩하기 쉬움
# =============================================================

set person [dict create name Kim age 20 city Seoul]

puts "dict        : $person"
puts "name        : [dict get $person name]"
puts "keys        : [dict keys $person]"
puts "values      : [dict values $person]"
puts "size        : [dict size $person]"
puts "has email?  : [dict exists $person email]"

# 값 변경 / 추가 (변수 이름을 넘김, $ 없음)
dict set person age 21
dict set person email kim@example.com
puts "updated     : $person"

# 삭제 : 새 dict 를 돌려줌
set person [dict remove $person email]
puts "removed     : $person"

# dict for : 순회 (넣은 순서가 유지됨)
dict for {k v} $person {
    puts [format "  %-5s = %s" $k $v]
}

# 중첩 dict : 학생별 정보
set db [dict create]
dict set db Kim  age 20
dict set db Kim  major EE
dict set db Lee  age 21
dict set db Lee  major CS
puts "Lee's major : [dict get $db Lee major]"

dict for {student info} $db {
    puts "  $student : age [dict get $info age], major [dict get $info major]"
}

# dict incr : 개수 세기
set votes [dict create]
foreach v {red blue red green red blue} {
    dict incr votes $v
}
puts "votes       : $votes"

# dict lappend : 같은 key 에 리스트로 모으기
set groups [dict create]
dict lappend groups fruit apple banana
dict lappend groups veg   carrot
dict lappend groups fruit grape
puts "fruit group : [dict get $groups fruit]"

# 없는 key 를 get 하면 에러 -> exists 로 먼저 확인
if {[dict exists $person phone]} {
    puts [dict get $person phone]
} else {
    puts "no phone number"
}

# [실습 과제]
#  1) 책 정보(title, author, year)를 dict 로 만들고 한 줄씩 출력하세요.
#  2) 단어 리스트 {cat dog cat bird dog cat} 에서 단어별 개수를 dict incr 로 세어 보세요.
