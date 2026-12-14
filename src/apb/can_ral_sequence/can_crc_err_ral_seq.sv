
class can_crc_err_ral_seq extends can_base_reg_seq;

  `uvm_object_utils(can_crc_err_ral_seq)

  bit configure_only;

  function new(string name = "can_crc_err_ral_seq");
    super.new(name);
  endfunction

  task body();

    uvm_status_e status;
    uvm_reg_data_t rdata;
    uvm_reg_data_t esr_data;
    uvm_reg_data_t isr_data;
    uvm_reg_data_t ecr_data;

    if (can_regmodel == null)
      `uvm_fatal("CRC_ERR_RAL", "Register model handle is null")

    // Configure and enable DUT receiver
    if (configure_only) begin

      `uvm_info("CRC_ERR_RAL", "Disabling CAN controller", UVM_LOW)
      can_regmodel.srr_reg_inst.write(status, 32'h00000000);

      `uvm_info("CRC_ERR_RAL", "Configuring BRPR", UVM_LOW)
      can_regmodel.brpr_reg_inst.write(status, 32'h00000003);

      `uvm_info("CRC_ERR_RAL", "Configuring BTR", UVM_LOW)
      can_regmodel.btr_reg_inst.write(status, 32'h000000A5);

      `uvm_info("CRC_ERR_RAL", "Accepting all incoming frames", UVM_LOW)
      can_regmodel.afr_reg_inst.write(status, 32'h00000000);

      `uvm_info("CRC_ERR_RAL", "Enabling CAN controller", UVM_LOW)
      can_regmodel.srr_reg_inst.write(status, 32'h00000002);

      can_regmodel.sr_reg_inst.read(status, rdata);

      `uvm_info("CRC_ERR_RAL",
        $sformatf("CAN Status after enable = %08h", rdata), UVM_LOW)

      return;
    end

    // Read ESR
    `uvm_info("CRC_ERR_RAL", "Reading ESR register", UVM_LOW)
    can_regmodel.esr_reg_inst.read(status, esr_data);

    `uvm_info("CRC_ERR_RAL",
      $sformatf("ESR = %08h", esr_data), UVM_LOW)

    if (status != UVM_IS_OK)
      `uvm_fatal("CRC_ERR_RAL", "ESR read failed")

    if (esr_data[27] !== 1'b1)
      `uvm_error("CRC_ERR_RAL", "CRCER bit [27] was not set")


    // Read ISR
    `uvm_info("CRC_ERR_RAL", "Reading ISR register", UVM_LOW)
    can_regmodel.isr_reg_inst.read(status, isr_data);

    `uvm_info("CRC_ERR_RAL",
      $sformatf("ISR = %08h", isr_data), UVM_LOW)

    // Read ECR
    `uvm_info("CRC_ERR_RAL", "Reading ECR register", UVM_LOW)
    can_regmodel.ecr_reg_inst.read(status, ecr_data);

    `uvm_info("CRC_ERR_RAL",
      $sformatf("ECR = %08h", ecr_data), UVM_LOW)

    `uvm_info("CRC_ERR_RAL",
      $sformatf("REC = %0d", ecr_data[15:8]), UVM_LOW)

    if (isr_data[24] !== 1'b0)
      `uvm_error("CRC_ERR_RAL",
        "RX FIFO is not empty after CRC error")

  endtask

endclass

