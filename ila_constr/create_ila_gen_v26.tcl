# Generalized script to create ila  v2.6
#
# v1.0 - Initial release
# v1.1 - Corrected parameters for ila insertion
# v1.2 - Added constraints for dbg_hub	
# v2.0 - Added nonexistent nets handling - however nets for probe0 must exist 	
# v2.1 - Changed log management. In this version it's not deleted but appened by every new ila
#        Name of every ila must be set in ila_name variable in order to distinct messages in log
# v2.2 - Corrected path for ila_log.txt. ila_log.txt is created in *.runs directory (in Vivado project mode)
# v2.21 - Log file closed before dbg_hub settings in order to simplify multiple core insertion
# v2.3 - Added automatic determination of dbg_hub_clk and dbg_core_clk 
# v2.4 - Added central location for data objects - in pre_synth_hooks subdirectory
# v2.5 - Added ila_name into ila_log.txt report
# v2.6 - Added Device name print into log (DD3 or DD4). Device name is set by adjust script
#	
#
# Notes
# file data_obj.tcl in subdirectory pre_synth_hooks must exist
 
#---------------------Common part for all cores-------------------------------- 
# Open log file in current dir
set TclPath  [file dirname [file normalize [info script]]]
set logLoc [string range ${TclPath} 0 [string last / ${TclPath}]-1]
set TclPath1 [string range ${logLoc} 0 [string last / ${logLoc}]-1]
set TclPath2 [string range ${TclPath1} 0 [string last / ${TclPath1}]-1]
set PreSynthHookPath ${TclPath2}/pre_synth_hooks 
set DataObjFile ${PreSynthHookPath}/data_obj.tcl

# Get list of signals for debug
source ${DataObjFile} -notrace

set ilaPath ${logLoc}/ila_log.txt
set fp [open ${ilaPath} a+]	
set FPGA "Default"		   
# ila_gen_name is taken from data_obj.tcl
puts ${fp} "ila_name : ${ila_gen_name}"
puts ${fp} "Device: ${FPGA}"
puts ${fp} "-------------------------------------------"


set data_lst_idx 0
#-----------------------------------------------------------------------------
#
#----------------------------------Core 0-------------------------------------

while {${data_lst_idx} != ${ila_qty}} {

  set dbg_core_name u_ila_${data_lst_idx} 

  # List all signals must be listed one signal per line,  started and ended by ""
  # At list one name must exist in in data_lst_obj
  set ila_name "ila_${data_lst_idx}"

  # dbg_hub_clk and dbg_core_clk set as native clock for the first item from data_lst_obj
  # first object in the list must be register

  #
  puts ${fp} "----------------------${ila_name}--------------------------"

  # Take dbg_core_clk and dbg_hub_clk from the first list of array data_lst_obj - with index 0. It must be register
  
  if {${data_lst_idx} == 0} {
  set data_obj [lindex ${data_lst_obj0} 0] 
  } elseif {${data_lst_idx} == 1} {
  set data_obj [lindex ${data_lst_obj1} 0] 
  } elseif {${data_lst_idx} == 2} {
  set data_obj [lindex ${data_lst_obj2} 0] 
  } elseif {${data_lst_idx} == 3} {
  set data_obj [lindex ${data_lst_obj3} 0] 
  } elseif {${data_lst_idx} == 4} {
  set data_obj [lindex ${data_lst_obj4} 0] 
  }
  
  set data_obj_len [string last \[ ${data_obj}]

  # Need to make name of the object without braces
  if  {${data_obj_len} != -1} {
   set data_obj_cut [string range ${data_obj} 0 [expr ${data_obj_len} - 1]]
  } else {
  # Don't need to trim if it doesn't have braces
   set data_obj_cut ${data_obj}
  }

  set dbg_core_clk_net [get_nets -of [get_pins  ${data_obj_cut}*/C]]

  if {${data_lst_idx} == 0} {
    # dbg_hub_clk must be for u_ila_0 only !!! For all the rest cores - u_ila_1, etc, following line must be deleted 
    set dbg_hub_clk_net ${dbg_core_clk_net}
  }

  create_debug_core ${dbg_core_name} ila
  set_property ALL_PROBE_SAME_MU true [get_debug_cores ${dbg_core_name}]
  set_property ALL_PROBE_SAME_MU_CNT 4 [get_debug_cores ${dbg_core_name}]
  set_property C_ADV_TRIGGER true [get_debug_cores ${dbg_core_name}]
  set_property C_DATA_DEPTH 4096 [get_debug_cores ${dbg_core_name}]
  set_property C_EN_STRG_QUAL true [get_debug_cores ${dbg_core_name}]
  set_property C_INPUT_PIPE_STAGES 0 [get_debug_cores ${dbg_core_name}]
  set_property C_TRIGIN_EN false [get_debug_cores ${dbg_core_name}]
  set_property C_TRIGOUT_EN false [get_debug_cores ${dbg_core_name}]
  set_property port_width 1 [get_debug_ports ${dbg_core_name}/clk]
  connect_debug_port ${dbg_core_name}/clk ${dbg_core_clk_net}

  if {${data_lst_idx} == 0} {
    set obj_len [llength ${data_lst_obj0}]
    set data_obj [lindex ${data_lst_obj0} 0]
  } elseif {${data_lst_idx} == 1} {
    set obj_len [llength ${data_lst_obj1}]
    set data_obj [lindex ${data_lst_obj1} 0]
  } elseif {${data_lst_idx} == 2} {
    set obj_len [llength ${data_lst_obj2}]
    set data_obj [lindex ${data_lst_obj2} 0]
  } elseif {${data_lst_idx} == 3} {
    set obj_len [llength ${data_lst_obj3}]
    set data_obj [lindex ${data_lst_obj3} 0]
  } elseif {${data_lst_idx} == 4} {
    set obj_len [llength ${data_lst_obj4}]
    set data_obj [lindex ${data_lst_obj4} 0]
  }
  
  
  #probe0 always exists
  set probe_obj "${dbg_core_name}/probe0"
  set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports ${probe_obj}]
  set_property port_width [llength [get_nets [list ${data_obj}]]] [get_debug_ports ${probe_obj}]
  connect_debug_port ${probe_obj} [lsort -dictionary [get_nets [list ${data_obj}]]]
  # First item created, count it 
  set obj_len [expr ${obj_len} - 1]
  set probe_idx 1
  set data_idx 1

  while {${obj_len} > 0} {
  
    if {${data_lst_idx} == 0} {
      set data_obj [lindex $data_lst_obj0 ${data_idx}]
	} elseif {${data_lst_idx} == 1} {
      set data_obj [lindex $data_lst_obj1 ${data_idx}]
	} elseif {${data_lst_idx} == 2} {
      set data_obj [lindex $data_lst_obj2 ${data_idx}]
	} elseif {${data_lst_idx} == 3} {
      set data_obj [lindex $data_lst_obj3 ${data_idx}]
	} elseif {${data_lst_idx} == 4} {
      set data_obj [lindex $data_lst_obj4 ${data_idx}]
	}    
	
	
    if {[llength [get_nets [list ${data_obj}]]] == 0} {
      puts ${fp} "Data object ${data_obj} does not exist"
    } else {
    create_debug_port ${dbg_core_name} probe 
    set probe_obj "${dbg_core_name}/probe${probe_idx}"
    set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports ${probe_obj}]		
    set_property port_width [llength [get_nets [list ${data_obj}]]] [get_debug_ports ${probe_obj}]
    connect_debug_port ${probe_obj} [lsort -dictionary [get_nets [list ${data_obj}]]]
    set probe_idx [expr ${probe_idx} + 1]
    }
    set data_idx [expr ${data_idx} + 1]
    set obj_len [expr ${obj_len} - 1]
  }

  set data_lst_idx [expr ${data_lst_idx} + 1]  
}

# Close log file
close ${fp}

# -------------------------Dbg hub settings---------------------------
set_property C_CLK_INPUT_FREQ_HZ 300000000 [get_debug_cores dbg_hub]
set_property C_ENABLE_CLK_DIVIDER false [get_debug_cores dbg_hub]
set_property C_USER_SCAN_CHAIN 1 [get_debug_cores dbg_hub]
connect_debug_port dbg_hub/clk ${dbg_hub_clk_net} 
# --------------------------------------------------------------------

proc comment {} {

}
