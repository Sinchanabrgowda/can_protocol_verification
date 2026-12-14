class can_ext_dut_arb_seq extends uvm_sequence #(can_sequence_item);

  `uvm_object_utils(can_ext_dut_arb_seq)

  function new(string name = "can_ext_dut_arb_seq");
    super.new(name);
  endfunction

  task body();
    can_sequence_item req;

    req = can_sequence_item::type_id::create("req");

    start_item(req);
    req.operation = DRIVE_FRAME;
    req.ide = 1;
    req.rtr = 0;
    req.id_base = 11'h080;
    req.id_ext = 18'h00080;
    req.dlc = 2;
    req.data = new[2];

    req.data[0] = 8'h11;
    req.data[1] = 8'h22;

    req.crc_error = 0;
    req.ack_error = 0;

    finish_item(req);
  endtask

endclass

