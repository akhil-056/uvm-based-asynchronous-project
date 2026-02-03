class rd_seq extends uvm_sequence #(rd_tranx);
  `uvm_object_utils(rd_seq)

  function new(string name="rd_seq");
    super.new(name);
  endfunction

  task body();
    repeat(17) begin      
      `uvm_do_with(req,{req.rd_en==1;})
    end
  endtask
endclass
