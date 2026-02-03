class rd_tranx extends uvm_sequence_item;
//rand bit wr_en;
rand bit rd_en;
//rand bit[`FIFO_SIZE-1:0]wdata;
bit[`WIDTH-1:0]rdata;
//bit full;
bit empty;
//bit overflow;
bit underflow;
`uvm_object_utils_begin(rd_tranx)
 `uvm_field_int(rd_en,UVM_ALL_ON)
 `uvm_field_int(rdata,UVM_ALL_ON)
 `uvm_field_int(empty,UVM_ALL_ON)
 `uvm_field_int(underflow,UVM_ALL_ON)
`uvm_object_utils_end

function new(string name=" ");
	super.new(name);
endfunction
endclass
