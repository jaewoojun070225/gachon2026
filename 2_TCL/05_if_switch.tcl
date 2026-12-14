#!/usr/bin/env tclsh
# =============================================================
# 05_if_switch.tcl : 조건문 if / elseif / else , switch
#   주의 : 닫는 중괄호와 elseif / else 는 반드시 같은 줄에 써야 합니다.
# =============================================================

# ---- if ------------------------------------------------------
set score 82

if {$score >= 90} {
    puts "Grade A"
} elseif {$score >= 80} {
    puts "Grade B"
} elseif {$score >= 70} {
    puts "Grade C"
} else {
    puts "Grade F"
}

# 조건 여러 개 : && (그리고) , || (또는)
set age 20
set has_ticket 1
if {$age >= 19 && $has_ticket} {
    puts "You can enter."
}

# 문자열 비교는 eq / ne
set day "Sat"
if {$day eq "Sat" || $day eq "Sun"} {
    puts "$day : weekend"
} else {
    puts "$day : weekday"
}

# string match : 패턴 비교  * = 아무 글자들 , ? = 아무 글자 1개
set file "report.txt"
if {[string match "*.txt" $file]} {
    puts "$file is a text file"
}

# ---- switch --------------------------------------------------
set fruit "banana"
switch $fruit {
    apple   { puts "apple : red" }
    banana  { puts "banana : yellow" }
    grape   { puts "grape : purple" }
    default { puts "unknown fruit" }
}

# '-' : 다음 경우와 같은 동작
set month 2
switch $month {
    12 -
    1  -
    2  { set season "winter" }
    3  -
    4  -
    5  { set season "spring" }
    6  -
    7  -
    8  { set season "summer" }
    default { set season "autumn" }
}
puts "month $month -> $season"

# switch -glob : 패턴 매칭
foreach f {photo.jpg song.mp3 note.txt movie.mp4 data.csv} {
    switch -glob -- $f {
        *.jpg -
        *.png   { set kind "image" }
        *.mp3   { set kind "music" }
        *.mp4   { set kind "video" }
        *.txt   { set kind "text" }
        default { set kind "other" }
    }
    puts [format "  %-10s : %s" $f $kind]
}

# [실습 과제]
#  1) 변수 n 의 값이 양수 / 0 / 음수 인지 출력하는 if 문을 작성하세요.
#  2) 요일(Mon~Sun)을 넣으면 한글 요일을 출력하는 switch 를 작성하세요.
