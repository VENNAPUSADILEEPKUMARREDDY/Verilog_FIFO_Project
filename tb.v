`include "fifo.v"
module tb;
parameter WIDTH=8;
parameter FIFO_SIZE=16;
parameter PTR_WIDTH=$clog2(FIFO_SIZE);
reg clk,rst,wr_en,rd_en;
reg [WIDTH-1:0]wdata;
wire [WIDTH-1:0]rdata;
wire full,empty,overflow,underflow;
reg[PTR_WIDTH-1:0]wr_ptr,rd_ptr;
reg wr_toggle,rd_toggle;
reg[20*8-1:0]test_name;
fifo dut(clk,rst,wr_en,rd_en,wdata,rdata,full,empty,underflow,overflow);
integer i,j,k,l,wr_delay,rd_delay;
always #5 clk=~clk;
initial begin
clk=0;
rst=1;
wr_en=0;
rd_en=0;
wdata=0;
#20;
rst=0;
//initial begin
$value$plusargs("test_name=%0s",test_name);
//end
//writes(FIFO_SIZE);
//reads(FIFO_SIZE);
case(test_name)
"FULL":begin
writes(FIFO_SIZE);
end
"EMPTY":begin
writes(FIFO_SIZE);
reads(FIFO_SIZE);
end
"OVER_FLOW":begin
writes(FIFO_SIZE+1);
end
"UNDER_FLOW":begin
writes(FIFO_SIZE);
reads(FIFO_SIZE+1);
end
"CONCURRENT":begin
fork
begin
for(k=0;k<10;k=k+1)begin
writes(1);
wr_delay=$urandom_range(10,15);
#(wr_delay);
end
end
begin
wait(empty==0);
for(l=0;l<20;l=l+1)begin
reads(1);
rd_delay=$urandom_range(10,20);
#(rd_delay);
end
end
join
end
endcase
end
task writes(input integer n);begin
for(i=0;i<n;i=i+1)begin
@(posedge clk);
wr_en=1;
wdata=$random;
end
@(posedge clk);
wr_en=0;
wdata=0;
end
endtask
task reads(input integer n);begin
for(j=0;j<n;j=j+1)begin
@(posedge clk);
rd_en=1;
end
@(posedge clk);
rd_en=0;
end
endtask

initial begin
#500;
$finish;
end
endmodule

