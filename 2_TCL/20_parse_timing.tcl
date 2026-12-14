#!/usr/bin/env tclsh
# =============================================================
# 20_parse_timing.tcl : [EDA 응용 3] Timing Report 파싱
#   report_timing 결과에서 path 별 Startpoint / Endpoint / Group / Slack 을 뽑아
#   Group 별 WNS / TNS / 위반 개수를 요약하고 CSV 로 저장
#   실행 : tclsh 20_parse_timing.tcl ?report_file?
#
#   WNS : Worst Negative Slack  (가장 나쁜 slack)
#   TNS : Total Negative Slack  (음수 slack 의 합)
#   NVP : Number of Violating Paths
# =============================================================

set SCRIPT_DIR [file dirname [file normalize [info script]]]
set RPT [file join $SCRIPT_DIR data timing_report.rpt]
if {$argc >= 1} { set RPT [lindex $argv 0] }
set OUT_DIR [file join $SCRIPT_DIR out]
file mkdir $OUT_DIR

if {[catch {open $RPT r} fh]} {
    puts "ERROR : $fh"
    exit 1
}

# ---- 1. 파싱 : 상태(state)를 기억하며 한 줄씩 읽기 --------------------
set paths {}                      ;# 각 원소 = dict {sp ep group slack status}
set sp "" ; set ep "" ; set grp ""
while {[gets $fh line] >= 0} {
    if {[regexp {^\s*Startpoint:\s+(\S+)} $line -> sp]} { continue }
    if {[regexp {^\s*Endpoint:\s+(\S+)}   $line -> ep]} { continue }
    if {[regexp {^\s*Path Group:\s+(\S+)} $line -> grp]} { continue }
    if {[regexp {^\s*slack\s+\((\w+)\)\s+(-?[\d.]+)} $line -> status slack]} {
        lappend paths [dict create sp $sp ep $ep group $grp slack $slack status $status]
        set sp "" ; set ep "" ; set grp ""
    }
}
close $fh
puts "parsed paths : [llength $paths]  from [file tail $RPT]\n"

# ---- 2. slack 기준 정렬 후 표 출력 ----------------------------------
proc by_slack {a b} {
    set sa [dict get $a slack] ; set sb [dict get $b slack]
    if {$sa < $sb} { return -1 } elseif {$sa > $sb} { return 1 } else { return 0 }
}
set sorted [lsort -command by_slack $paths]

set fmt "%-9s %-22s %-28s %9s  %s"
puts [format $fmt Group Startpoint Endpoint Slack Status]
puts [string repeat - 82]
foreach p $sorted {
    puts [format $fmt [dict get $p group] [dict get $p sp] [dict get $p ep] \
              [format %.4f [dict get $p slack]] [dict get $p status]]
}

# ---- 3. Group 별 요약 (WNS / TNS / NVP) ----------------------------
set summary [dict create]
foreach p $paths {
    set g [dict get $p group]
    set s [dict get $p slack]
    if {![dict exists $summary $g]} {
        dict set summary $g [dict create wns $s tns 0.0 nvp 0 total 0]
    }
    set info [dict get $summary $g]
    dict incr info total
    if {$s < [dict get $info wns]} { dict set info wns $s }
    if {$s < 0} {
        dict set info tns [expr {[dict get $info tns] + $s}]
        dict incr info nvp
    }
    dict set summary $g $info
}

puts "\n[format {%-9s %9s %9s %5s %6s} Group WNS TNS NVP Paths]"
puts [string repeat - 42]
set all_tns 0.0 ; set all_nvp 0 ; set all_wns ""
dict for {g info} $summary {
    dict with info {
        puts [format "%-9s %9.4f %9.4f %5d %6d" $g $wns $tns $nvp $total]
        set all_tns [expr {$all_tns + $tns}]
        incr all_nvp $nvp
        if {$all_wns eq "" || $wns < $all_wns} { set all_wns $wns }
    }
}
puts [string repeat - 42]
puts [format "%-9s %9.4f %9.4f %5d" ALL $all_wns $all_tns $all_nvp]
puts "\nTiming [expr {$all_nvp ? "FAILED" : "PASSED"}]"

# ---- 4. CSV 저장 (엑셀에서 열기) -----------------------------------
set csv [file join $OUT_DIR timing_summary.csv]
set fh [open $csv w]
puts $fh "group,startpoint,endpoint,slack,status"
foreach p $sorted {
    puts $fh [join [list [dict get $p group] [dict get $p sp] [dict get $p ep] \
                         [dict get $p slack] [dict get $p status]] ,]
}
close $fh
puts "csv written : $csv"

# [실습 과제]
#  1) slack 이 -0.1 보다 나쁜 path 만 따로 out/critical_paths.txt 에 저장하세요.
#  2) Endpoint 의 최상위 블록(u_cpu, u_dma ...) 별로 위반 개수를 세어 보세요.
