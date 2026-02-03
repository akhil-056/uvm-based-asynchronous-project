module async_fifo(wr_clk,rd_clk,res,wr_en,rd_en,wdata,rdata,full,overflow,empty,underflow);
input wr_clk,rd_clk,res,wr_en,rd_en;
input [`WIDTH-1:0]wdata;
output reg [`WIDTH-1:0]rdata;
output reg full,overflow,empty,underflow;
reg [`PTR_WIDTH-1:0]ptr_wr,ptr_rd,wr_ptr_rd_clk,rd_ptr_wr_clk;
reg wr_toggle_f,rd_toggle_f,wr_tog_f_rd_clk,rd_tog_f_wr_clk;
reg [`WIDTH-1:0]fifo[`FIFO_SIZE-1:0];  
integer i;
always @(posedge wr_clk) begin
  if (res==1) begin
   rdata = 0;
   full = 0;
   overflow =0;
   empty = 0;
   underflow = 0;
   ptr_wr = 0;
   ptr_rd = 0;
   wr_ptr_rd_clk=0;
   rd_ptr_wr_clk=0;
   wr_toggle_f = 0;
   rd_toggle_f = 0;
   wr_tog_f_rd_clk=0;
   rd_tog_f_wr_clk=0;
 for (i = 0;i<`FIFO_SIZE; i = i + 1)
       fifo[i] = 0;  
end

else begin
   if (wr_en == 1) begin
      if(full == 1)
         overflow = 1;
      else begin
         fifo[ptr_wr] = wdata;
         if (ptr_wr == `FIFO_SIZE-1) begin
             ptr_wr = 0;
             wr_toggle_f = ~wr_toggle_f;
		 end
         else begin
            ptr_wr = ptr_wr + 1;
         end
      end
   end
end
end

always @(posedge rd_clk)begin
 if (res==0) begin
      if (rd_en == 1) begin
        if (empty == 1) underflow = 1;
        else begin
        rdata = fifo[ptr_rd];          
		 if (ptr_rd == `FIFO_SIZE-1) begin
            ptr_rd = 0;
            rd_toggle_f = ~rd_toggle_f;
         end
         else begin
            ptr_rd = ptr_rd + 1;
         end
       end
	end
 end
end
always @(posedge wr_clk) begin
rd_ptr_wr_clk <=ptr_rd;
rd_tog_f_wr_clk <=rd_toggle_f;
end
always @(posedge rd_clk) begin
 wr_ptr_rd_clk <=ptr_wr;
 wr_tog_f_rd_clk <=wr_toggle_f;
 end
always @(*) begin
   if (rd_ptr_wr_clk == ptr_wr && wr_toggle_f != rd_tog_f_wr_clk)
       full = 1;
   else
       full = 0;
   if (ptr_rd == wr_ptr_rd_clk && wr_tog_f_rd_clk == rd_toggle_f) empty = 1;
   else
       empty = 0;
end
endmodule
