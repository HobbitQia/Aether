############################################################################
# 1. 基础环境设置
############################################################################
set work_path "/workspace/codes"
set lib_path [file join $work_path libs]
set search_path [list . $work_path $lib_path]
set output_path "${work_path}/code/phdyear0/jiajunswork/hpca_cgra_revised"
set clock_period_ps 1250

file mkdir $output_path

# 并行核数设置 (根据你电脑配置调整)
set_host_options -max_cores 4

############################################################################
# 2. 工艺库设置 (ASAP7 7nm)
############################################################################
# 必须加载这 5 个文件
set asap7_lib_names [list \
    asap7sc7p5t_SIMPLE_RVT_TT_ccs_211120.db \
    asap7sc7p5t_SEQ_RVT_TT_ccs_220123.db \
    asap7sc7p5t_INVBUF_RVT_TT_ccs_220122.db \
    asap7sc7p5t_AO_RVT_TT_ccs_211120.db \
    asap7sc7p5t_OA_RVT_TT_ccs_211120.db \
]

set my_asap7_libs {}
foreach lib_name $asap7_lib_names {
    set lib_file [file join $lib_path $lib_name]
    if {![file exists $lib_file]} {
        set lib_file [file join $work_path $lib_name]
    }
    if {![file exists $lib_file]} {
        error "Missing ASAP7 library: $lib_file"
    }
    lappend my_asap7_libs $lib_file
}

set target_library $my_asap7_libs
set link_library   [concat "*" $target_library]

############################################################################
# 3. 定义要批量处理的设计列表
############################################################################
# 支持两种写法:
# 1) 旧格式: 只写设计名，默认读取 ${work_path}/${design_name}.v，
#    同时假设顶层模块名也等于 design_name
# 2) 新格式: {相对 work_path 的 .v 路径 顶层模块名 输出前缀}
#    适合文件名与顶层模块名不同，或者设计文件放在子目录里的情况
set design_list [list \
    {code/phdyear0/jiajunswork/cgra.v Cgra4x4TemplateRTL cgra} \
]

############################################################################
# 4. 开始循环处理
############################################################################

foreach design_name $design_list {

    set entry_len [llength $design_name]
    if {$entry_len == 1} {
        set design_base   [lindex $design_name 0]
        set design_file   ${work_path}/${design_base}.v
        set top_module    $design_base
        set output_prefix $design_base
    } elseif {$entry_len == 2} {
        set design_file   [file join $work_path [lindex $design_name 0]]
        set top_module    [lindex $design_name 1]
        set output_prefix $top_module
    } elseif {$entry_len == 3} {
        set design_file   [file join $work_path [lindex $design_name 0]]
        set top_module    [lindex $design_name 1]
        set output_prefix [lindex $design_name 2]
    } else {
        echo "Error: Invalid design entry '$design_name'. Skipping..."
        continue
    }

    echo "=========================================================="
    echo "  Starting Synthesis for: $top_module"
    echo "=========================================================="

    # A. 读入设计
    # ------------------------------------------------
    if {![file exists $design_file]} {
        echo "Error: File $design_file not found! Skipping..."
        continue
    }
    
    read_file -format verilog $design_file
    current_design $top_module
    link
    check_design > ${output_path}/${output_prefix}_check_design.rpt

    # B. 设置约束 (自动判断有没有时钟端口)
    # ------------------------------------------------
    # 这里的逻辑是：尝试找名字叫 clk 的端口。
    # 如果找到了，就设约束；如果是纯组合逻辑(如ConstRTL)，就不设。
    
    set clk_ports [get_ports -quiet clk]
    
    if {[sizeof_collection $clk_ports] > 0} {
        echo "Found clock port 'clk', applying constraints..."
        # ASAP7 单位是 ps，这里设置 1250ps = 800MHz
        create_clock -name "sys_clk" -period $clock_period_ps [get_ports clk]
    } else {
        echo "No clock port 'clk' found. Assuming combinational logic."
    }

    set reset_ports [get_ports -quiet reset]
    if {[sizeof_collection $reset_ports] > 0} {
        set_false_path -from $reset_ports
    }

    check_timing > ${output_path}/${output_prefix}_check_timing.rpt

    # C. 综合优化
    # ------------------------------------------------
    # compile_ultra 是最强力度的优化
    compile_ultra

    current_design $top_module
    define_name_rules verilog -remove_internal_net_bus -remove_port_bus
    change_names -rules verilog -hierarchy

    # D. 保存结果 (文件名加上前缀以区分)
    # ------------------------------------------------
    cd $output_path
    
    # 保存网表
    write -format verilog -hierarchy -output ${output_prefix}_netlist.v
    file copy -force ${output_prefix}_netlist.v ${output_prefix}.v
    
    # 保存 Innovus 约束
    write_sdc ${output_prefix}.sdc

    # 保存报告 (面积、时序、功耗)
    report_qor > ${output_prefix}_qor.rpt
    report_area > ${output_prefix}_area.rpt
    report_timing -path full -max_paths 50 -nets -transition_time -capacitance -significant_digits 3 > ${output_prefix}_timing.rpt
    report_power > ${output_prefix}_power.rpt

    echo "Finished $top_module. Reports saved with prefix $output_prefix."

    # E. 清理内存 (重要！)
    # ------------------------------------------------
    # 移除当前设计，防止影响下一个循环
    remove_design -all
}

echo "All listed designs processed successfully!"
