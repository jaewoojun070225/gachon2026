#!/usr/bin/env tclsh
# =============================================================
# 16_cmdline_args.tcl : 명령행 인자 argv / argc / argv0
#   실행 예)
#     tclsh 16_cmdline_args.tcl
#     tclsh 16_cmdline_args.tcl -top soc_top -freq 400 -corner ss
#     tclsh 16_cmdline_args.tcl -h
# =============================================================

puts "argv0 : $argv0"
puts "argc  : $argc"
puts "argv  : $argv"

proc usage {} {
    puts "Usage: tclsh 16_cmdline_args.tcl ?-top name? ?-freq MHz? ?-corner ss|tt|ff? ?-v?"
    exit 0
}

# 기본값
set opt(top)     soc_top
set opt(freq)    250
set opt(corner)  tt
set opt(verbose) 0

# 인자 파싱 : 하나씩 꺼내면서 처리
set i 0
while {$i < $argc} {
    set a [lindex $argv $i]
    switch -- $a {
        -top    { incr i ; set opt(top)    [lindex $argv $i] }
        -freq   { incr i ; set opt(freq)   [lindex $argv $i] }
        -corner { incr i ; set opt(corner) [lindex $argv $i] }
        -v      { set opt(verbose) 1 }
        -h      -
        -help   { usage }
        default {
            puts "Unknown option : $a"
            usage
        }
    }
    incr i
}

# 값 검사
if {[lsearch {ss tt ff} $opt(corner)] < 0} {
    puts "ERROR : corner must be ss / tt / ff"
    exit 1
}

puts [string repeat = 40]
puts "TOP    : $opt(top)"
puts "FREQ   : $opt(freq) MHz  (period [format %.3f [expr {1000.0/$opt(freq)}]] ns)"
puts "CORNER : $opt(corner)"
if {$opt(verbose)} { parray opt }

# 환경 변수로 설정 받기 : 없으면 기본값
if {[info exists env(SOC_PROJ)]} {
    set proj $env(SOC_PROJ)
} else {
    set proj [pwd]
}
puts "PROJ   : $proj   (export SOC_PROJ=... 로 변경 가능)"

# [실습 과제]
#  1) -out 옵션을 추가해 출력 파일 이름을 받도록 수정하세요.
