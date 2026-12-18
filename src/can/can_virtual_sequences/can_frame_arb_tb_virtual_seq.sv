
/*
class can_frame_arb_tb_virtual_seq extends uvm_sequence #(uvm_sequence_item);

  `uvm_object_utils(can_frame_arb_tb_virtual_seq)
  `uvm_declare_p_sequencer(can_virtual_sequencer)

  can_tx_to_dut_arb_tb_seq can_tb_seq1;
  can_tx_arb_tb_seq dut_seq1;
can_std_rx_basic_seq rx_seq;
//   can_engine_start_arb_seq engine_start_seq;
  can_ack_dut_seq ack_seq;

  function new(string name = "can_frame_arb_tb_virtual_seq");
    super.new(name);
  endfunction

task body();

  can_tb_seq1 = can_tx_to_dut_arb_tb_seq::type_id::create("can_tb_seq1");
  dut_seq1 = can_tx_arb_tb_seq::type_id::create("dut_seq1");
  rx_seq = can_std_rx_basic_seq::type_id::create("rx_seq");
//   engine_start_seq = can_engine_start_arb_seq::type_id::create("engine_start_seq");
  ack_seq = can_ack_dut_seq::type_id::create("ack_seq");

  dut_seq1.can_regmodel = p_sequencer.can_regmodel;
  rx_seq.can_regmodel = p_sequencer.can_regmodel;
//   engine_start_seq.can_regmodel = p_sequencer.can_regmodel;

  // RX sequence should only read, not configure the controller
  rx_seq.configure_only = 0;

  `uvm_info("ARB_VSEQ", "Starting DUT and TB transmissions", UVM_LOW)

  fork
    begin
      can_tb_seq1.start(p_sequencer.seqr_can);
    end

    begin
      dut_seq1.start(p_sequencer.seqr_apb);
    end
  join

  `uvm_info("ARB_VSEQ", "DUT and TB sequences completed", UVM_LOW)

  // Read the frame received by DUT
  `uvm_info("ARB_VSEQ", "Starting RX readback sequence", UVM_LOW)

  rx_seq.start(p_sequencer.seqr_apb);

  `uvm_info("ARB_VSEQ", "RX readback completed", UVM_LOW)
  
//   fork
//     begin
//   engine_start_seq.start(p_sequencer.seqr_apb);
//   `uvm_info("ARB_VSEQ", "controller started again for the remaining frame", UVM_LOW)
//     end
    
//   begin
    ack_seq.start(p_sequencer.seqr_can);
    `uvm_info("ARB_VSEQ", "ack driven for the frame remained during arbitration compledtd", UVM_LOW)
//   end
    
//   join

endtask
endclass
*/

class can_frame_arb_tb_virtual_seq extends uvm_sequence #(uvm_sequence_item);

  `uvm_object_utils(can_frame_arb_tb_virtual_seq)
  `uvm_declare_p_sequencer(can_virtual_sequencer)

  can_tx_to_dut_arb_tb_seq can_tb_seq1;
  can_tx_arb_tb_seq dut_seq1;
can_std_rx_basic_seq rx_seq;
  can_ack_dut_seq ack_seq;

  function new(string name = "can_frame_arb_tb_virtual_seq");
    super.new(name);
  endfunction

task body();

  can_tb_seq1 = can_tx_to_dut_arb_tb_seq::type_id::create("can_tb_seq1");
  dut_seq1 = can_tx_arb_tb_seq::type_id::create("dut_seq1");
  rx_seq = can_std_rx_basic_seq::type_id::create("rx_seq");

  ack_seq = can_ack_dut_seq::type_id::create("ack_seq");

  dut_seq1.can_regmodel = p_sequencer.can_regmodel;
  rx_seq.can_regmodel = p_sequencer.can_regmodel;

  rx_seq.configure_only = 0;

  `uvm_info("ARB_VSEQ", "Starting DUT and TB transmissions", UVM_LOW)

  fork
    begin
      can_tb_seq1.start(p_sequencer.seqr_can);
    end

    begin
      dut_seq1.start(p_sequencer.seqr_apb);
    end
  join

  `uvm_info("ARB_VSEQ", "DUT and TB sequences completed", UVM_LOW)

  // Read the frame received by DUT
  `uvm_info("ARB_VSEQ", "Starting RX readback sequence", UVM_LOW)

//  fork
    begin
  rx_seq.start(p_sequencer.seqr_apb);

  `uvm_info("ARB_VSEQ", "RX readback completed", UVM_LOW)
    end
    
  begin
    ack_seq.start(p_sequencer.seqr_can);
    `uvm_info("ARB_VSEQ", "ack driven for the frame remained during arbitration compledtd", UVM_LOW)
  end
    
 // join

endtask
endclass
