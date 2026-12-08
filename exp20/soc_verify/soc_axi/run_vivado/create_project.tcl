set run_dir [file dirname [file normalize [info script]]]
set rtl_dir [file normalize [file join $run_dir ../rtl]]
create_project -force loongson [file join $run_dir project] -part xc7a200tfbg676-1

# Add conventional sources
add_files -scan_for_includes [file join $rtl_dir cache_top.v]

# Add IPs
set ip_dir [file join $rtl_dir xilinx_ip]
add_files [list [file join $ip_dir clk_pll.xci] \
                [file join $ip_dir cache_tag_ram cache_tag_ram.xci] \
                [file join $ip_dir cache_data_bank cache_data_bank.xci]]

# Add simulation files
add_files -fileset sim_1 [file join $run_dir ../testbench/testbench.v]

# Add cache.v
add_files -scan_for_includes [file join $run_dir ../../../myCPU/cache.v]

# Add constraints
add_files -fileset constrs_1 [file join $run_dir constraints/cache_top.xdc]

set_property -name "top" -value "tb_top" -objects  [get_filesets sim_1]
set_property -name "xsim.simulate.log_all_signals" -value "1" -objects [get_filesets sim_1]
