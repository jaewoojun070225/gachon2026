#!/usr/bin/env tclsh
# =============================================================
# 14_error_catch.tcl : 에러 처리 catch / error
#   에러가 나도 프로그램이 멈추지 않도록 처리하기
# =============================================================

# 1) catch : 에러가 나면 1, 정상이면 0 을 돌려줌
set rc [catch {expr {10 / 0}} result]
puts "rc = $rc , result = $result"

set rc [catch {expr {10 / 2}} result]
puts "rc = $rc , result = $result"

# 2) 없는 파일 열기
if {[catch {open no_such_file.txt r} fh]} {
    puts "ERROR : $fh"
} else {
    close $fh
}

# 3) error : 직접 에러 발생시키기
proc safe_divide {a b} {
    if {![string is double -strict $a] || ![string is double -strict $b]} {
        error "inputs must be numbers (got '$a', '$b')"
    }
    if {$b == 0} {
        error "cannot divide by zero"
    }
    return [expr {double($a) / $b}]
}

foreach {a b} {10 4  7 0  abc 3  9 3} {
    if {[catch {safe_divide $a $b} msg]} {
        puts "  \[FAIL\] $a / $b -> $msg"
    } else {
        puts "  \[ OK \] $a / $b = $msg"
    }
}

# 4) errorInfo : 에러가 어디서 났는지 (호출 경로)
if {[catch {safe_divide 1 0}]} {
    puts "--- errorInfo ---"
    puts $::errorInfo
}

# 5) 사용자 입력 검사 예 : 점수는 0 ~ 100 정수
proc check_score {s} {
    if {![string is integer -strict $s]} { error "'$s' is not an integer" }
    if {$s < 0 || $s > 100}             { error "$s is out of range (0~100)" }
    return $s
}
set ok_list {}
foreach s {85 -3 abc 100 120 70} {
    if {[catch {check_score $s} msg]} {
        puts "  skip : $msg"
    } else {
        lappend ok_list $msg
    }
}
puts "valid scores : $ok_list"

# 6) 스크립트 종료 코드 : 실패하면 exit 1 (리눅스 셸에서 $? 로 확인)
#    exit 1

# 참고 : Tcl 8.6 에는 try / on error / finally 구문도 있습니다.

# [실습 과제]
#  1) 리스트 {3 0 5 x 2} 의 각 원소로 100 을 나누되, 에러가 나는 경우는 메시지만 출력하세요.
