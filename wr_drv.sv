class w_driver extends uvm_driver#(wr_tranx);
`uvm_component_utils(w_driver)
function new(string name="",uvm_component parent);
super.new(name,parent);
endfunction

virtual intr_f vif;

function void build_phase(uvm_phase phase);
super.build_phase(phase);
//uvm_config_db#(virtual intr_f)::get(this,"*","vif",vif);
if(!uvm_config_db#(virtual intr_f)::get(this,"","vif",vif))
            `uvm_fatal("RD_DRV", "Virtual Interface not found! Check top.sv")
endfunction

task run_phase(uvm_phase phase);
	forever begin
        wait(vif.res == 0);
		seq_item_port.get_next_item(req);
		req.print();
		wr_tx(req);
		seq_item_port.item_done();
	end
endtask

task wr_tx(wr_tranx tx);
		@(vif.wr_dri_cb);    
		//vif.wr_dri_cb.wr_en <=0;
		vif.wr_dri_cb.wr_en <= 1;	
		if(tx.wr_en==1)begin
		vif.wr_dri_cb.wdata <= tx.wdata;
		end
		tx.full =vif.wr_dri_cb.full;
		tx.overflow =vif.wr_dri_cb.overflow;
		@(vif.wr_dri_cb);
		vif.wr_dri_cb.wr_en <=0;
		vif.wr_dri_cb.wdata <=0;
endtask
endclass

			
