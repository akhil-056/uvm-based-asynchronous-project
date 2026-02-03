class rd_cov extends uvm_subscriber#(rd_tranx);
`uvm_component_utils(rd_cov)

rd_tranx tx,tx_q[$],temp;


covergroup cg();

	READ:	coverpoint tx.rd_en{
				bins READS={1'b1};
			}

	EMPTY : coverpoint tx.empty;

	UNDERFLOW : coverpoint tx.underflow iff(tx.empty);
endgroup


function new(string name="",uvm_component parent);
super.new(name,parent);
cg=new();
endfunction



function void write(rd_tranx t);
$cast(tx,t);
tx_q.push_back(tx);
endfunction


task run_phase(uvm_phase phase);
forever begin
wait(!tx_q.size==0);
temp=tx_q.pop_front();
cg.sample();
//temp.print();
end
endtask

endclass
