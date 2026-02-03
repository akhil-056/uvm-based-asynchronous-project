`uvm_analysis_imp_decl(_wr_export)//wr_agent
`uvm_analysis_imp_decl(_rd_export)//rd_agent

class fifo_s_board extends uvm_component;
`uvm_component_utils(fifo_s_board)

uvm_analysis_imp_wr_export#(wr_tranx,fifo_s_board)wr_export;
uvm_analysis_imp_rd_export#(rd_tranx,fifo_s_board)rd_export;

wr_tranx wr_tx;
rd_tranx rd_tx;

bit [`WIDTH-1:0]sbd_q[$];
bit [`WIDTH-1:0]ex_rdata;

function new(string name=" ",uvm_component parent=null);
 super.new(name,parent);
endfunction

virtual function void build_phase(uvm_phase phase);
  super.build_phase(phase);
  wr_export=new("wr_export",this);
  rd_export=new("rd_export",this);
endfunction

virtual function write_wr_export(wr_tranx t);
$cast(wr_tx,t);
sbd_q.push_front(wr_tx.wdata);
endfunction

virtual function write_rd_export(rd_tranx t);
$cast(rd_tx,t);
ex_rdata=sbd_q.pop_back();
 if(ex_rdata==rd_tx.rdata)begin
     common::match_count++;
`uvm_info(get_type_name(),$sformatf("%h_not matching with_actual data = %h match_count=%0d",ex_rdata,rd_tx.rdata,common::match_count),UVM_NONE)
end
else begin
common::miss_count++;
`uvm_error(get_type_name(),$sformatf("expected data = %h_not matching with_actual data = %h",ex_rdata,rd_tx.rdata))
end
endfunction
endclass
