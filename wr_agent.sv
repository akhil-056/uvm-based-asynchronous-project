class wr_agent extends uvm_agent;
`uvm_component_utils(wr_agent)

w_sequencer w_sqr;
w_driver w_drv;
w_monitor w_mon;
w_coverage w_cov;

 function new(string name=" ",uvm_component parent);
  super.new(name,parent);
 endfunction

 function void build_phase(uvm_phase phase);
 super.build_phase(phase);
 w_sqr=w_sequencer::type_id::create("w_sqr",this);
 w_drv=w_driver::type_id::create("w_drv",this);
 w_mon=w_monitor::type_id::create("w_mon",this);
 w_cov=w_coverage::type_id::create("w_cov",this);
 endfunction

 function void connect_phase(uvm_phase phase);
 w_drv.seq_item_port.connect(w_sqr.seq_item_export);
 //here analysis port will be establish here
 w_mon.ap_port.connect(w_cov.analysis_export);
 endfunction

 endclass
 

