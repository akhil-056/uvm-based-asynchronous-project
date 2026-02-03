class w_coverage extends uvm_subscriber#(wr_tranx);
`uvm_component_utils(w_coverage)

wr_tranx tx,tx_q[$],temp;

covergroup cg();

WRITE:coverpoint tx.wr_en{
		bins write ={1};
}
FULL : coverpoint tx.full;

OVERFLOW: coverpoint tx.overflow iff(tx.full==1);

endgroup



function new(string name="",uvm_component parent);
super.new(name,parent);
cg=new();
endfunction


virtual function void write(wr_tranx t);
$cast(tx,t);
tx_q.push_back(tx);
endfunction


task run_phase(uvm_phase phase);
forever begin
wait(!tx_q.size==0);
temp=tx_q.pop_front();
cg.sample();
temp.print();
end
endtask

endclass
