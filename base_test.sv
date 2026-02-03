class fifo_wr_rd_test extends uvm_test;
 `uvm_component_utils(fifo_wr_rd_test)
 fifo_env env_h;

 function new(string name=" ",uvm_component parent);
  super.new(name,parent);
 endfunction

 function void build_phase(uvm_phase phase);
  super.build_phase(phase);
  env_h=fifo_env::type_id::create("env_h",this);
endfunction

function void connect_phase(uvm_phase phase);
 `uvm_info(get_type_name(),"connect_phase",UVM_NONE)
endfunction

task run_phase(uvm_phase phase);
    wr_seq w_seq_h;
    rd_seq r_seq_h;
    w_seq_h=wr_seq::type_id::create("w_seq_h");
    r_seq_h=rd_seq::type_id::create("r_seq_h");
    phase.raise_objection(this);
   // fork
    w_seq_h.start(env_h.w_agent.w_sqr);
//	begin
//	#100;
    r_seq_h.start(env_h.r_agent.rd_sqr);
///	end
    //join
     phase.phase_done.set_drain_time(this,1000);
     phase.drop_objection(this);
endtask 
endclass

//class full_test extends fifo_wr_rd_test;
// `uvm_component_utils(full_test)
//
// function new(string name=" ",uvm_component parent);
// super.new(name,parent);
// endfunction
//
//
// task run_phase(uvm_phase phase);
// full_seq f_seq;
// f_seq=full_seq::type_id::create("f_seq");
// phase.raise_objection(this);
// f_seq.start(env_h.w_agent.w_sqr);
// phase.phase_done.set_drain_time(this,125);
// phase.drop_objection(this);
// endtask
// endclass
