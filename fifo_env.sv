class fifo_env extends uvm_env;
 `uvm_component_utils(fifo_env)
wr_agent w_agent;
rd_agent r_agent;
fifo_s_board s_board;

function new(string name=" ",uvm_component parent);
 super.new(name,parent);
endfunction

function void build_phase(uvm_phase phase);
super.build_phase(phase);
w_agent=wr_agent::type_id::create("w_agent",this);
r_agent=rd_agent::type_id::create("r_agent",this);
s_board=fifo_s_board::type_id::create("s_board",this);
endfunction

function void connect_phase(uvm_phase phase);
w_agent.w_mon.ap_port.connect(s_board.wr_export);
//analysis port connection
r_agent.r_mon.ac_port.connect(s_board.rd_export);
endfunction

endclass

