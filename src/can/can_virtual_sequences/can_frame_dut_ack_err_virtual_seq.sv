class can_frame_dut_ack_err_virtual_seq extends uvm_sequence #(uvm_sequence_item);

  `uvm_object_utils(can_frame_dut_ack_err_virtual_seq)
  `uvm_declare_p_sequencer(can_virtual_sequencer)

  can_ack_err_seq can_ack_seq_err;
  can_tx_basic_seq ral_seq;

  function new(string name = "can_frame_dut_ack_err_virtual_seq");
    super.new(name);
  endfunction

  task body();

    can_ack_seq_err = can_ack_err_seq::type_id::create("can_ack_seq_err");
    ral_seq = can_tx_basic_seq::type_id::create("ral_seq");

    ral_seq.can_regmodel = p_sequencer.can_regmodel;

`uvm_info("VSEQ", "Starting CAN ACK sequence", UVM_LOW)

fork
    begin
      can_ack_seq_err.start(p_sequencer.seqr_can);
      `uvm_info("VSEQ", "CAN ACK sequence completed", UVM_LOW)
    end

    begin
      `uvm_info("VSEQ", "Starting APB RAL sequence", UVM_LOW)
      ral_seq.start(p_sequencer.seqr_apb);
      `uvm_info("VSEQ", "APB RAL sequence completed", UVM_LOW)
    end
  join

  `uvm_info("VSEQ", "Virtual sequence completed", UVM_LOW)
  endtask

endclass
