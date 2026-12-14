#!/usr/bin/env tclsh
# =============================================================
# 21_parse_area.tcl : [EDA 응용 4] Area Report 파싱
#   1) "항목: 값" 형태의 요약 정보를 dict 로 저장
#   2) 계층별 면적 표를 읽어 트리 + 막대 그래프로 출력
#   실행 : tclsh 21_parse_area.tcl ?report_file?
# =============================================================

set SCRIPT_DIR [file dirname [file normalize [info script]]]
set RPT [file join $SCRIPT_DIR data area_report.rpt]
if {$argc >= 1} { set RPT [lindex $argv 0] }

set fh [open $RPT r]
set lines [split [read $fh] \n]
close $fh

# ---- 1. 요약 항목 ( key: value ) ------------------------------------
set info [dict create]
foreach line $lines {
    if {[regexp {^([^:]+):\s+([\d.]+)\s*$} $line -> key val]} {
        dict set info [string trim $key] $val
    }
}
puts "--- summary ---"
dict for {k v} $info {
    puts [format "  %-32s %12s" $k $v]
}

set comb  [dict get $info "Combinational area"]
set seq   [dict get $info "Noncombinational area"]
set total [dict get $info "Total cell area"]
puts [format "\n  comb : seq ratio = %.1f%% : %.1f%%" \
          [expr {100.0*$comb/$total}] [expr {100.0*$seq/$total}]]

# ---- 2. 계층별 면적 표 --------------------------------------------
set in_table 0
set hier {}
foreach line $lines {
    if {[string match "Hierarchical cell*" $line]} { set in_table 1 ; continue }
    if {!$in_table} { continue }
    if {[regexp {^(\S+)\s+([\d.]+)\s+([\d.]+)\s*$} $line -> name abs pct]} {
        if {$name eq "Total"} { continue }
        lappend hier [list $name $abs $pct]
    }
}

puts "\n--- hierarchy area ---"
foreach h $hier {
    lassign $h name abs pct
    set parts [split $name /]
    set depth [expr {[llength $parts] - 1}]
    set label "[string repeat {  } $depth][lindex $parts end]"
    set bar   [string repeat # [expr {int(round($pct / 5.0))}]]
    puts [format "  %-14s %11.2f %6.1f%%  %s" $label $abs $pct $bar]
}

# ---- 3. 가장 큰 하위 블록 (top 제외) ---------------------------------
set blocks [lrange [lsort -real -decreasing -index 1 $hier] 1 end]
puts "\nlargest sub-block : [lindex $blocks 0 0] ([lindex $blocks 0 1] um2)"

# [실습 과제]
#  1) Percent 가 10% 이상인 블록만 출력하도록 바꿔 보세요.
#  2) 결과를 out/area_summary.csv 로 저장하세요.
