class wr_seq extends uvm_sequence#(wr_tranx);
  `uvm_object_utils(wr_seq)

  function new(string name="wr_seq");
    super.new(name);
  endfunction

  task body();
    repeat(16) begin
    	`uvm_do_with(req,{req.wr_en==1;})
	end
  endtask
endclass

//class full_seq extends wr_seq#(wr_tranx);
//  `uvm_object_utils(full_seq)
//
//  function new(string name="full_seq");
//    super.new(name);
//  endfunction
//
//  task body();
//    repeat(16) begin
//    	`uvm_do_with(req,{req.wr_en==1;})
//	end
//  endtask
//endclass
