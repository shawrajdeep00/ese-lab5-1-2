set proj_dir {C:/Users/RAJDEEP SHAW/Downloads/ESE summer 2026/subjects/Applied Embedded Systems lab/lab5_1_2}

create_project lab5_1_2 $proj_dir -part xc7a35tcpg236-1 -force
set_property target_language VHDL [current_project]

add_files -fileset sources_1 [list [file join $proj_dir lab5_1_2.vhd]]
add_files -fileset constrs_1 [list [file join $proj_dir lab5_1_2.xdc]]
add_files -fileset sim_1 [list [file join $proj_dir lab5_1_2_tb.vhd]]

set_property top lab5_1_2 [get_filesets sources_1]
set_property top lab5_1_2_tb [get_filesets sim_1]
set_property STEPS.WRITE_BITSTREAM.TCL.PRE [file join $proj_dir lab5_prehook.tcl] [get_runs impl_1]

update_compile_order -fileset sources_1
update_compile_order -fileset sim_1
launch_runs synth_1 -jobs 7
wait_on_run synth_1
launch_runs impl_1 -to_step write_bitstream -jobs 7
wait_on_run impl_1

puts "synth_1 status: [get_property STATUS [get_runs synth_1]]"
puts "impl_1 status: [get_property STATUS [get_runs impl_1]]"
close_project
