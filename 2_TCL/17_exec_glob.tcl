#!/usr/bin/env tclsh
# =============================================================
# 17_exec_glob.tcl : 리눅스 명령과 연동 exec / glob / clock / pwd / cd
# =============================================================

set SCRIPT_DIR [file dirname [file normalize [info script]]]

# 1) glob : 파일 이름 패턴 검색 (리눅스 ls 와 유사)
set vfiles [lsort [glob -nocomplain -directory [file join $SCRIPT_DIR data rtl] *.v]]
puts "verilog files ([llength $vfiles]) :"
foreach f $vfiles { puts "  [file tail $f]" }

# -nocomplain : 결과가 없어도 에러 없이 빈 리스트
set none [glob -nocomplain -directory $SCRIPT_DIR *.xyz]
puts "*.xyz count : [llength $none]"

# 여러 확장자
set tcls [glob -nocomplain -directory $SCRIPT_DIR -tails {0[1-3]*.tcl}]
puts "01~03 tcl : [lsort $tcls]"

# 2) exec : 리눅스 명령 실행 후 결과(stdout)를 문자열로 받음
puts "date      : [exec date]"
puts "whoami    : [exec whoami]"
puts "line count: [exec wc -l [file join $SCRIPT_DIR 01_hello.tcl]]"

# 파이프도 가능
set n [exec ls $SCRIPT_DIR | grep -c {\.tcl$}]
puts "tcl files in lab : $n"

# 실패할 수 있는 명령은 catch 로 감싸기 (grep 은 결과가 없으면 에러 코드 1)
if {[catch {exec grep -l "no_such_string_xyz" {*}$vfiles} out]} {
    puts "grep found nothing (rc != 0)"
}

# 3) pwd / cd
set here [pwd]
cd $SCRIPT_DIR
puts "pwd       : [pwd]"
cd $here

# 4) clock : 시간 측정 / 날짜 문자열
set t0 [clock milliseconds]
set s 0
for {set i 0} {$i < 200000} {incr i} { incr s $i }
set t1 [clock milliseconds]
puts "loop time : [expr {$t1 - $t0}] ms"
puts "timestamp : [clock format [clock seconds] -format {%Y%m%d_%H%M%S}]"

# 5) info hostname, 플랫폼 정보
puts "host      : [info hostname]"
puts "os        : $tcl_platform(os) $tcl_platform(osVersion)"

# 6) 결과 폴더 이름에 날짜를 붙이는 예 (EDA run 디렉토리 관리)
set run_dir [file join $SCRIPT_DIR out run_[clock format [clock seconds] -format %Y%m%d]]
file mkdir $run_dir
puts "run dir   : $run_dir"

# [실습 과제]
#  1) data 폴더 아래 모든 .rpt 파일의 이름과 크기를 출력하세요.
#  2) exec 로 'du -sh' 를 실행해 lab 폴더의 크기를 출력하세요.
