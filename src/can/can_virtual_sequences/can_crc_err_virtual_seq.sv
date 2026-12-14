 class can_crc_err_virtual_seq extends uvm_sequence #(uvm_sequence_item);

  `uvm_object_utils(can_crc_err_virtual_seq)
  `uvm_declare_p_sequencer(can_virtual_sequencer)

  can_crc_err_ral_seq crc_err_ral_seq;
  can_crc_err_seq crc_err_seq;

  function new(string name = "can_crc_err_virtual_seq");
    super.new(name);
  endfunction
/*
  task body();

    crc_err_ral_seq = can_crc_err_ral_seq::type_id::create("crc_err_ral_seq");
    crc_err_seq = can_crc_err_seq::type_id::create("crc_err_seq");

    crc_err_ral_seq.can_regmodel = p_sequencer.can_regmodel;

    `uvm_info("VSEQ", "Configuring and enabling DUT receiver", UVM_LOW)

    crc_err_ral_seq.configure_only = 1;
    crc_err_ral_seq.start(p_sequencer.seqr_apb);

    `uvm_info("VSEQ", "DUT receiver is enabled. Starting external CAN transmission", UVM_LOW)

    crc_err_ral_seq.configure_only = 0;

    fork
      begin
        crc_err_seq.start(p_sequencer.seqr_can);
        `uvm_info("VSEQ", "External CAN frame transmission completed", UVM_LOW)
      end

      begin
        crc_err_ral_seq.start(p_sequencer.seqr_apb);
        `uvm_info("VSEQ", "DUT frame reception and register reading completed", UVM_LOW)
      end
    join

    `uvm_info("VSEQ", "Virtual sequence completed", UVM_LOW)

  endtask
*/


task body();

  crc_err_ral_seq = can_crc_err_ral_seq::type_id::create("crc_err_ral_seq");
  crc_err_seq = can_crc_err_seq::type_id::create("crc_err_seq");

  crc_err_ral_seq.can_regmodel = p_sequencer.can_regmodel;

  `uvm_info("VSEQ", "Configuring and enabling DUT receiver", UVM_LOW)

  crc_err_ral_seq.configure_only = 1;
  crc_err_ral_seq.start(p_sequencer.seqr_apb);

  `uvm_info("VSEQ", "DUT receiver is enabled. Starting external CAN transmission", UVM_LOW)

  crc_err_seq.start(p_sequencer.seqr_can);

  `uvm_info("VSEQ", "External CAN frame transmission completed", UVM_LOW)

  crc_err_ral_seq.configure_only = 0;
  crc_err_ral_seq.start(p_sequencer.seqr_apb);

  `uvm_info("VSEQ", "DUT error registers readback completed", UVM_LOW)

  `uvm_info("VSEQ", "Virtual sequence completed", UVM_LOW)

endtask

endclass
