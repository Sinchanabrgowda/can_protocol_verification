class can_ext_frame_arb_tb_virtual_seq extends uvm_sequence #(uvm_sequence_item);

  `uvm_object_utils(can_ext_frame_arb_tb_virtual_seq)
  `uvm_declare_p_sequencer(can_virtual_sequencer)

  can_ext_arb_tb_seq_drv can_tb_ext;
  can_ext_arb_tb_seq dut_seq1_ext;
  can_std_rx_basic_seq rx_seq_ext;
  can_ack_dut_seq ack_seq;

  function new(string name = "can_ext_frame_arb_tb_virtual_seq");
    super.new(name);
  endfunction

task body();

  can_tb_ext = can_ext_arb_tb_seq_drv::type_id::create("can_tb_ext");
  dut_seq1_ext = can_ext_arb_tb_seq::type_id::create("dut_seq1_ext");
  rx_seq_ext = can_std_rx_basic_seq::type_id::create("rx_seq_ext");
  
  ack_seq = can_ack_dut_seq::type_id::create("ack_seq");

  dut_seq1_ext.can_regmodel = p_sequencer.can_regmodel;
  rx_seq_ext.can_regmodel = p_sequencer.can_regmodel;

  // RX sequence should only read, not configure the controller
  rx_seq_ext.configure_only = 0;

  `uvm_info("ARB_VSEQ", "Starting DUT and TB transmissions", UVM_LOW)

  fork
    begin
      can_tb_ext.start(p_sequencer.seqr_can);
    end

    begin
      dut_seq1_ext.start(p_sequencer.seqr_apb);
    end
  join

  `uvm_info("ARB_VSEQ", "DUT and TB sequences completed", UVM_LOW)

  // Read the frame received by DUT
  `uvm_info("ARB_VSEQ", "Starting RX readback sequence", UVM_LOW)
 begin
  rx_seq_ext.start(p_sequencer.seqr_apb);

  `uvm_info("ARB_VSEQ", "RX readback completed", UVM_LOW)
 end
  begin
    ack_seq.start(p_sequencer.seqr_can);
    `uvm_info("ARB_VSEQ", "ack driven for the frame remained during arbitration compledtd", UVM_LOW)
  end
  
endtask
endclass
