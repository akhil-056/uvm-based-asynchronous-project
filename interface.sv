interface intr_f(input bit wr_clk,rd_clk,res);
 bit wr_en,rd_en;
 bit [`WIDTH-1:0]wdata;
 bit [`WIDTH-1:0]rdata;
 bit empty,underflow;
 bit full,overflow;


 clocking wr_dri_cb@(posedge wr_clk);
	 default input #0 output #1;
	 input full;
	 input overflow;
	 output wr_en;
	 output wdata;
 endclocking

 clocking rd_dri_cb@(posedge rd_clk);
 	default input #0 output #1;
 	input empty,underflow,rdata;
 	output rd_en;
 endclocking

 clocking wr_mon_cb@(posedge wr_clk);
 	default input #1;
 	input wr_en,wdata,full,overflow;
 endclocking
 
 clocking rd_mon_cb@(posedge rd_clk);
 	default input #1;
 	input rd_en,rdata,empty,underflow;
 endclocking

endinterface
