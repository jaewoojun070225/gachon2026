#!/usr/bin/env tclsh
# =============================================================
# 22_mock_eda_flow.tcl : [EDA 응용 5] 합성 툴 스크립트 구조 체험 (Mock)
#   실제 EDA 툴(Design Compiler, Genus, Vivado ...)은 Tcl 인터프리터에
#   자체 명령(read_verilog, create_clock, compile ...)을 추가한 프로그램입니다.
#   여기서는 그 명령들을 proc 으로 "흉내" 내어 일반 tclsh 에서
#   실제 툴 스크립트와 같은 구조로 실행해 봅니다.
#
#   ※ 실제 툴에서 get_ports 등은 리스트가 아닌 "collection" 을 반환하므로
#     foreach 대신 foreach_in_collection + get_object_name 을 사용합니다.
# =============================================================

set SCRIPT_DIR [file dirname [file normalize [info script]]]
set OUT_DIR [file join $SCRIPT_DIR out]
file mkdir $OUT_DIR
set LOG [open [file join $OUT_DIR mock_flow.log] w]

# ---------------------------------------------------------------
# (A) Mock 명령 정의 : 실제 툴에서는 이미 내장되어 있는 부분
# ---------------------------------------------------------------
namespace eval mock {
    variable ports {clk_core clk_bus clk_uart rst_n gpio_in gpio_out uart_txd}
    variable inputs {clk_core clk_bus clk_uart rst_n gpio_in}
}
proc mock_msg {args} {
    puts "   \[tool\] [join $args]"
    puts $::LOG "[join $args]"
}
proc read_verilog {files} { foreach f $files { mock_msg "Reading [file tail $f]" } }
proc current_design {name} { mock_msg "Current design is '$name'" ; return $name }
proc link {} { mock_msg "Linking design ... done" ; return 1 }
proc get_ports {pattern} {
    set r {}
    foreach p $::mock::ports { if {[string match $pattern $p]} { lappend r $p } }
    return $r
}
proc all_inputs {}  { return $::mock::inputs }
proc all_outputs {} {
    set r {}
    foreach p $::mock::ports { if {[lsearch $::mock::inputs $p] < 0} { lappend r $p } }
    return $r
}
proc get_clocks {name} { return $name }
proc remove_from_collection {coll remove} {
    set r {}
    foreach c $coll { if {[lsearch -exact $remove $c] < 0} { lappend r $c } }
    return $r
}
proc get_object_name {obj} { return $obj }
proc sizeof_collection {coll} { return [llength $coll] }
proc foreach_in_collection {var coll body} {
    upvar 1 $var v
    foreach v $coll {
        set rc [catch {uplevel 1 $body} msg]
        if {$rc == 3} { break }
        if {$rc == 4} { continue }
        if {$rc == 1} { return -code error $msg }
    }
}
proc create_clock {args}          { mock_msg "create_clock $args" }
proc set_clock_uncertainty {args} { mock_msg "set_clock_uncertainty $args" }
proc set_input_delay {args}       { mock_msg "set_input_delay $args" }
proc set_output_delay {args}      { mock_msg "set_output_delay $args" }
proc compile_ultra {args} {
    mock_msg "Beginning compile ..." ; after 300 ; mock_msg "Compile complete"
}
proc report_qor {} { mock_msg "WNS -0.1640  TNS -0.3176  NVP 3   (sample)" }

# ---------------------------------------------------------------
# (B) 사용자 플로우 스크립트 : 실제 업무에서 작성하는 부분
# ---------------------------------------------------------------
proc step {name script} {
    # 각 단계 시간 측정 + 에러가 나도 기록 후 계속
    puts ">> STEP : $name"
    set t0 [clock milliseconds]
    if {[catch {uplevel 1 $script} msg]} {
        puts "   !! FAILED : $msg"
        lappend ::FAILED $name
    }
    puts [format "   (%d ms)" [expr {[clock milliseconds] - $t0}]]
}
set FAILED {}

source [file join $SCRIPT_DIR data design_config.tcl]

step "read design" {
    read_verilog [lsort [glob -directory $RTL_DIR *.v]]
    current_design $DESIGN_NAME
    link
}

step "constraints" {
    dict for {cname info} $CLOCKS {
        lassign $info port period unc
        create_clock -name $cname -period $period [get_ports $port]
        set_clock_uncertainty $unc [get_clocks $cname]
    }
    # 클럭 / 리셋을 제외한 입력 포트
    set clk_ports {}
    dict for {cname info} $CLOCKS { lappend clk_ports [lindex $info 0] }
    set data_in [remove_from_collection [all_inputs] [concat $clk_ports $RESET_PORTS]]
    puts "   data inputs : [sizeof_collection $data_in]"
    foreach_in_collection p $data_in {
        set_input_delay 0.6 -clock clk_core [get_object_name $p]
    }
    foreach_in_collection p [all_outputs] {
        set_output_delay 0.6 -clock clk_core [get_object_name $p]
    }
}

step "compile" {
    compile_ultra -no_autoungroup
}

step "intentional error demo" {
    undefined_command_xyz           ;# 없는 명령 -> 에러 -> 기록 후 계속
}

step "report" {
    report_qor
}

close $LOG
puts "\nflow finished. failed steps : [expr {[llength $FAILED] ? $FAILED : "none"}]"
puts "log : [file join $OUT_DIR mock_flow.log]"

# [실습 과제]
#  1) step "write output" 을 추가해 out/${DESIGN_NAME}_netlist.v 파일을 (빈 내용이라도) 만들어 보세요.
#  2) 실패한 step 이 있으면 exit 1 로 종료하도록 수정해 보세요.
