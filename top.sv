module top;
bit wr_clk,rd_clk,res;

intr_f pif(wr_clk,rd_clk,res);

async_fifo dut(.wr_clk(pif.wr_clk),
		.rd_clk(pif.rd_clk),
		.res(pif.res),
		.wr_en(pif.wr_en),
		.rd_en(pif.rd_en),
		.wdata(pif.wdata),
		.rdata(pif.rdata),
		.full(pif.full),
		.overflow(pif.overflow),
		.empty(pif.empty),
		.underflow(pif.underflow));
initial wr_clk=0;
always #5 wr_clk=~wr_clk;

initial rd_clk=0;
always #2.5 rd_clk=~rd_clk;


initial begin
res=1;
repeat(2)@(posedge wr_clk);
res=0;
end

initial begin 
run_test("fifo_wr_rd_test");
 end
 
 initial begin
 uvm_config_db#(virtual intr_f)::set(null,"*","vif",pif);
 end
endmodule

