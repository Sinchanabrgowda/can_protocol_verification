class can_frame_dut_ack_err_virtual_seq_test extends uvm_test;

  `uvm_component_utils(can_frame_dut_ack_err_virtual_seq_test)

  can_env can_e;
  can_frame_dut_ack_err_virtual_seq v_seq_ack_err;

  function new(string name = "can_frame_dut_ack_err_virtual_seq_test",uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
 super.build_phase(phase);
  uvm_config_db#(can_operation_e)::set(
  this, "can_e", "operation", ACK_DUT_FRAME
);

 can_e = can_env::type_id::create("can_e", this);
 endfunction


 task run_phase(uvm_phase phase);

    super.run_phase(phase);

    phase.raise_objection(this);

`uvm_info("TEST", "Starting virtual sequence", UVM_LOW)
   v_seq_ack_err = can_frame_dut_ack_err_virtual_seq::type_id::create("v_seq_ack_err");
    v_seq_ack_err.start(can_e.virtual_seqr);

    phase.drop_objection(this);
  endtask


endclass
