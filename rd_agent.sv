class rd_agent extends uvm_agent;
`uvm_component_utils(rd_agent)

function new(string name=" ",uvm_component parent);
super.new(name,parent);
endfunction

rd_sequencer rd_sqr;
rd_drv r_drv;
rd_mon r_mon;
rd_cov r_cov;

function void build_phase(uvm_phase phase);
super.build_phase(phase);
rd_sqr=rd_sequencer::type_id::create("rd_sqr",this);
r_drv=rd_drv::type_id::create("r_drv",this);
r_mon=rd_mon::type_id::create("rd_mon",this);
r_cov=rd_cov::type_id::create("rd_cov",this);
endfunction

function void connect_phase(uvm_phase phase);
r_drv.seq_item_port.connect(rd_sqr.seq_item_export);
r_mon.ac_port.connect(r_cov.analysis_export);
endfunction

endclass



