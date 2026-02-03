class rd_mon extends uvm_monitor;
`uvm_component_utils(rd_mon)

function new(string name=" ",uvm_component parent);
super.new(name,parent);
endfunction

rd_tranx tx;
virtual intr_f vif;
uvm_analysis_port#(rd_tranx)ac_port;

function void build_phase(uvm_phase phase);
super.build_phase(phase);
if(!uvm_config_db#(virtual intr_f)::get(this,"","vif",vif))
`uvm_fatal("mon_rd","it not happen")
ac_port =new("ac_port",this);
endfunction

task run_phase(uvm_phase phase);
forever begin
		@(vif.rd_mon_cb);
		if(vif.rd_mon_cb.rd_en == 1)begin 
		tx=rd_tranx::type_id::create("rd_tx_mon");
		tx.rd_en = vif.rd_mon_cb.rd_en;
//		wait(vif.rd_mon_cb.rdata!=0);//basically the wait statement provide the delay it affect to design output
		@(vif.rd_mon_cb);
		if(tx.rd_en==1)begin
		tx.rdata=vif.rd_mon_cb.rdata;	
		end
		tx.empty =vif.rd_mon_cb.empty;
		tx.underflow =vif.rd_mon_cb.underflow;
	
//		tx.print();
		
		ac_port.write(tx);
		end
		end
endtask

endclass


