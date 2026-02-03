class rd_drv extends uvm_driver#(rd_tranx);
  `uvm_component_utils(rd_drv)

  function new(string name=" ",uvm_component parent);
    super.new(name,parent);
  endfunction

  rd_tranx req; // Use 'req' which is standard in UVM driver (declared in base)
  virtual intr_f vif;

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if(!uvm_config_db#(virtual intr_f)::get(this,"","vif",vif)) begin
      `uvm_fatal("RD_DRV", "Virtual Interface not found! Check top.sv")
    end
  endfunction

  task run_phase(uvm_phase phase);
    // Optional: Wait for reset to release before starting
    wait(vif.res == 0);
    
    forever begin
      seq_item_port.get_next_item(req);
      drive_rd_tx(req);
      seq_item_port.item_done();
    end 
  endtask

  task drive_rd_tx(rd_tranx tx);
    // 1. Wait for Clock Edge
    @(vif.rd_dri_cb);
    
      vif.rd_dri_cb.rd_en <= tx.rd_en;
    
    @(vif.rd_dri_cb);
    
    vif.rd_dri_cb.rd_en <= 0;

     if(tx.rd_en == 1) begin
       tx.rdata = vif.rd_dri_cb.rdata;
    end
    tx.empty = vif.rd_dri_cb.empty;
    tx.underflow = vif.rd_dri_cb.underflow;
  endtask

endclass
