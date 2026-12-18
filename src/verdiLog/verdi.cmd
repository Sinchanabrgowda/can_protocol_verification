simSetSimulator "-vcssv" -exec \
           "/fetools/work_area/frontend/Batch_10/sinchanabr/can_protocol_verification/src/simv" \
           -args "-ucli +UVM_TESTNAME=can_frame_arb_tb_virtual_seq_test"
debImport "-dbdir" \
          "/fetools/work_area/frontend/Batch_10/sinchanabr/can_protocol_verification/src/simv.daidir"
debLoadSimResult \
           /fetools/work_area/frontend/Batch_10/sinchanabr/can_protocol_verification/src/waveform.fsdb
wvCreateWindow
wvGetSignalOpen -win $_nWave2
wvGetSignalSetScope -win $_nWave2 "/top"
wvGetSignalSetScope -win $_nWave2 "/top/DUT/u_can_ch0/u_tx_path_core/u_bsp"
wvSetPosition -win $_nWave2 {("G1" 1)}
wvSetPosition -win $_nWave2 {("G1" 1)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/rx_state\[4:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G2" \
}
wvSelectSignal -win $_nWave2 {( "G1" 1 )} 
wvSetPosition -win $_nWave2 {("G1" 1)}
wvSetPosition -win $_nWave2 {("G1" 2)}
wvSetPosition -win $_nWave2 {("G1" 2)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/rx_state\[4:0\]} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/rx_bit_cnt\[5:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G2" \
}
wvSelectSignal -win $_nWave2 {( "G1" 2 )} 
wvSetPosition -win $_nWave2 {("G1" 2)}
wvSetPosition -win $_nWave2 {("G1" 3)}
wvSetPosition -win $_nWave2 {("G1" 3)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/rx_state\[4:0\]} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/rx_bit_cnt\[5:0\]} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/rx_ifs_cnt\[1:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G2" \
}
wvSelectSignal -win $_nWave2 {( "G1" 3 )} 
wvSetPosition -win $_nWave2 {("G1" 3)}
wvSetPosition -win $_nWave2 {("G1" 4)}
wvSetPosition -win $_nWave2 {("G1" 4)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/rx_state\[4:0\]} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/rx_bit_cnt\[5:0\]} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/rx_ifs_cnt\[1:0\]} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/sample_point} \
}
wvAddSignal -win $_nWave2 -group {"G2" \
}
wvSelectSignal -win $_nWave2 {( "G1" 4 )} 
wvSetPosition -win $_nWave2 {("G1" 4)}
wvSetPosition -win $_nWave2 {("G1" 5)}
wvSetPosition -win $_nWave2 {("G1" 5)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/rx_state\[4:0\]} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/rx_bit_cnt\[5:0\]} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/rx_ifs_cnt\[1:0\]} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/sample_point} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/sampled_bit} \
}
wvAddSignal -win $_nWave2 -group {"G2" \
}
wvSelectSignal -win $_nWave2 {( "G1" 5 )} 
wvSetPosition -win $_nWave2 {("G1" 5)}
wvSetPosition -win $_nWave2 {("G1" 6)}
wvSetPosition -win $_nWave2 {("G1" 6)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/rx_state\[4:0\]} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/rx_bit_cnt\[5:0\]} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/rx_ifs_cnt\[1:0\]} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/sample_point} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/sampled_bit} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/state\[4:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G2" \
}
wvSelectSignal -win $_nWave2 {( "G1" 6 )} 
wvSetPosition -win $_nWave2 {("G1" 6)}
wvSetPosition -win $_nWave2 {("G1" 7)}
wvSetPosition -win $_nWave2 {("G1" 7)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/rx_state\[4:0\]} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/rx_bit_cnt\[5:0\]} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/rx_ifs_cnt\[1:0\]} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/sample_point} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/sampled_bit} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/state\[4:0\]} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/bit_tick} \
}
wvAddSignal -win $_nWave2 -group {"G2" \
}
wvSelectSignal -win $_nWave2 {( "G1" 7 )} 
wvSetPosition -win $_nWave2 {("G1" 7)}
wvSetPosition -win $_nWave2 {("G1" 8)}
wvSetPosition -win $_nWave2 {("G1" 8)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/rx_state\[4:0\]} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/rx_bit_cnt\[5:0\]} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/rx_ifs_cnt\[1:0\]} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/sample_point} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/sampled_bit} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/state\[4:0\]} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/bit_tick} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/tx_frame_start_eligible} \
}
wvAddSignal -win $_nWave2 -group {"G2" \
}
wvSelectSignal -win $_nWave2 {( "G1" 8 )} 
wvSetPosition -win $_nWave2 {("G1" 8)}
wvSetPosition -win $_nWave2 {("G1" 9)}
wvSetPosition -win $_nWave2 {("G1" 9)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/rx_state\[4:0\]} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/rx_bit_cnt\[5:0\]} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/rx_ifs_cnt\[1:0\]} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/sample_point} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/sampled_bit} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/state\[4:0\]} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/bit_tick} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/tx_frame_start_eligible} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/can_tx_bit} \
}
wvAddSignal -win $_nWave2 -group {"G2" \
}
wvSelectSignal -win $_nWave2 {( "G1" 9 )} 
wvSetPosition -win $_nWave2 {("G1" 9)}
wvGetSignalSetScope -win $_nWave2 "/top/can_vif"
wvSetPosition -win $_nWave2 {("G1" 11)}
wvSetPosition -win $_nWave2 {("G1" 11)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/rx_state\[4:0\]} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/rx_bit_cnt\[5:0\]} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/rx_ifs_cnt\[1:0\]} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/sample_point} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/sampled_bit} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/state\[4:0\]} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/bit_tick} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/tx_frame_start_eligible} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/can_tx_bit} \
{/top/can_vif/can_bus} \
{/top/can_vif/can_clk} \
}
wvAddSignal -win $_nWave2 -group {"G2" \
}
wvSelectSignal -win $_nWave2 {( "G1" 10 11 )} 
wvSetPosition -win $_nWave2 {("G1" 11)}
wvSetPosition -win $_nWave2 {("G1" 11)}
wvSetPosition -win $_nWave2 {("G1" 11)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/rx_state\[4:0\]} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/rx_bit_cnt\[5:0\]} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/rx_ifs_cnt\[1:0\]} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/sample_point} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/sampled_bit} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/state\[4:0\]} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/bit_tick} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/tx_frame_start_eligible} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/can_tx_bit} \
{/top/can_vif/can_bus} \
{/top/can_vif/can_clk} \
}
wvAddSignal -win $_nWave2 -group {"G2" \
}
wvSelectSignal -win $_nWave2 {( "G1" 10 11 )} 
wvSetPosition -win $_nWave2 {("G1" 11)}
wvGetSignalClose -win $_nWave2
wvSetCursor -win $_nWave2 174963.058032
wvSetCursor -win $_nWave2 178977.206842
wvSetCursor -win $_nWave2 179439.442159
wvSetCursor -win $_nWave2 179512.426683
wvSetCursor -win $_nWave2 179634.067556
wvSetCursor -win $_nWave2 179512.426683
wvSetCursor -win $_nWave2 179512.426683
wvSetCursor -win $_nWave2 179536.754858
wvSetCursor -win $_nWave2 180436.897318
wvSetCursor -win $_nWave2 180534.210016
wvSetCursor -win $_nWave2 180680.179064
wvSetCursor -win $_nWave2 180947.788985
wvSetCursor -win $_nWave2 180947.788985
wvSetCursor -win $_nWave2 180972.117159
wvZoomIn -win $_nWave2
wvSetCursor -win $_nWave2 180953.871028
wvSetCursor -win $_nWave2 180990.363290
wvSetCursor -win $_nWave2 180953.871028
wvGoToTime -win $_nWave2 180975.871
wvGoToTime -win $_nWave2 182975.871
wvGoToTime -win $_nWave2 185025.871
wvZoomIn -win $_nWave2
wvSetCursor -win $_nWave2 180959.115901 -snap {("G1" 3)}
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvSetCursor -win $_nWave2 184959.390180 -snap {("G1" 8)}
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvSetCursor -win $_nWave2 178970.051127 -snap {("G1" 4)}
wvSetCursor -win $_nWave2 179572.173448 -snap {("G1" 1)}
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvSetCursor -win $_nWave2 180019.963912
wvSetCursor -win $_nWave2 180084.585626
wvSetCursor -win $_nWave2 180089.147159
wvSetCursor -win $_nWave2 180414.536494
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvSetCursor -win $_nWave2 180414.536494
wvSetCursor -win $_nWave2 180898.439092
wvSetCursor -win $_nWave2 180953.177485
wvZoomIn -win $_nWave2
wvSetCursor -win $_nWave2 180960.780039
wvSetCursor -win $_nWave2 180963.821061
wvGoToTime -win $_nWave2 180975.821
wvZoomIn -win $_nWave2
wvGetSignalOpen -win $_nWave2
wvGetSignalSetScope -win $_nWave2 "/top"
wvGetSignalSetScope -win $_nWave2 "/top/DUT"
wvGetSignalSetScope -win $_nWave2 "/top/DUT/u_can_ch0"
wvGetSignalSetScope -win $_nWave2 "/top/DUT/u_can_ch0/u_tx_path_core"
wvGetSignalSetScope -win $_nWave2 "/top/can_vif"
wvSetPosition -win $_nWave2 {("G1" 14)}
wvSetPosition -win $_nWave2 {("G1" 14)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/rx_state\[4:0\]} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/rx_bit_cnt\[5:0\]} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/rx_ifs_cnt\[1:0\]} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/sample_point} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/sampled_bit} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/state\[4:0\]} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/bit_tick} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/tx_frame_start_eligible} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/can_tx_bit} \
{/top/can_vif/can_bus} \
{/top/can_vif/can_clk} \
{/top/can_vif/can_rx} \
{/top/can_vif/can_tx} \
{/top/can_vif/ext_tx} \
}
wvAddSignal -win $_nWave2 -group {"G2" \
}
wvSelectSignal -win $_nWave2 {( "G1" 12 13 14 )} 
wvSetPosition -win $_nWave2 {("G1" 14)}
wvSetPosition -win $_nWave2 {("G1" 14)}
wvSetPosition -win $_nWave2 {("G1" 14)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/rx_state\[4:0\]} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/rx_bit_cnt\[5:0\]} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/rx_ifs_cnt\[1:0\]} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/sample_point} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/sampled_bit} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/state\[4:0\]} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/bit_tick} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/tx_frame_start_eligible} \
{/top/DUT/u_can_ch0/u_tx_path_core/u_bsp/can_tx_bit} \
{/top/can_vif/can_bus} \
{/top/can_vif/can_clk} \
{/top/can_vif/can_rx} \
{/top/can_vif/can_tx} \
{/top/can_vif/ext_tx} \
}
wvAddSignal -win $_nWave2 -group {"G2" \
}
wvSelectSignal -win $_nWave2 {( "G1" 12 13 14 )} 
wvSetPosition -win $_nWave2 {("G1" 14)}
wvGetSignalClose -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
debExit
