class w_monitor extends uvm_monitor;
 `uvm_component_utils(w_monitor);

 function new(string name=" ",uvm_component parent);
 super.new(name,parent);
 endfunction

 wr_tranx tx;

 virtual intr_f vif;
 uvm_analysis_port#(wr_tranx)ap_port;

 function void build_phase(uvm_phase phase);
 super.build_phase(phase);
 if(!uvm_config_db#(virtual intr_f)::get(this,"","vif",vif))
  `uvm_fatal("mon_wr","it is not happen")
ap_port=new("ap_port",this);
endfunction

task run_phase(uvm_phase phase);
forever begin
		@(vif.wr_mon_cb);	
		if(vif.wr_mon_cb.wr_en == 1)begin
		tx=wr_tranx::type_id::create("wr_tx_mon");
		tx.wr_en = vif.wr_mon_cb.wr_en;
		tx.full =vif.wr_mon_cb.full;
		tx.overflow =vif.wr_mon_cb.overflow;
		if(tx.wr_en==1)begin
		tx.wdata =vif.wr_mon_cb.wdata;
		end
		tx.print();
		ap_port.write(tx);
	end
		end

endtask
endclass
