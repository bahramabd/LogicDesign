`timescale 1ns / 1ps

module lab4_2(// INPUTS
              input wire      mode,
              input wire[2:0] opCode,
              input wire[3:0] value,
              input clk,
              input reset,
              // OUTPUTS
              output reg[9:0] result,
              output reg cacheFull,
              output reg invalidOp,
              output reg overflow);

    //================//
    // INITIAL BLOCK  //
    //================//
    //Modify the lines below to implement your design
	 reg [9:0] r [0:31];
	 integer j;
	 reg [3:0] v;
	 reg [5:0] z;
	 reg [5:0] i;
	 reg [9:0] res;
    initial begin
	 i=0;
	 z=0;
	 v=0;
	for(j=0;j<32;j=j+1) r[j]=0;
	res=0;
	cacheFull=0;
	invalidOp=0;
	overflow=0;
	result=0; 

    end

    //================//
    //      LOGIC     //
    //================//
    //Modify the lines below to implement your design
    always @(posedge clk or posedge reset)
    begin
		if (reset)
		begin
	for(j=0;j<32;j=j+1) r[j]<=0;
	cacheFull<=0;
	invalidOp<=0;
	overflow<=0;
	result<=0; 
	i<=0;
	end
	else
	begin
	if (mode==1'd0)
	begin
	if (opCode==3'b011 | opCode==3'b111) invalidOp<=1'b1;
	else 
	begin
	invalidOp<=1'b0;
	if (i==32) cacheFull<=1'b1;
	else i<=i+1;
	r[i][3:0]<=value;
	r[i][6:4]<=opCode;
	r[i][7]<=1'b1;
	
	end 
	end
	if  (mode==1'b1)
	begin
	if (r[0][7]==0) result<=0;
	
	else if (r[z][6:4]==3'b000)
	begin
	res<=result;
	if (result+r[z][3:0]<=1023) result<=result+r[z][3:0];
	else 
	begin
	result<=result+r[z][3:0]-1024;
	overflow<=1;
	end
	z<=z+1;
	end
	if (r[z][6:4]==3'b001)
	begin
	res<=result;
	if (res+result+r[z][3:0]<=1023) result<=res+result+r[z][3:0];
	else 
	begin
	result<=res+result+r[z][3:0]-1024;
	overflow<=1;
	end
	z<=z+1;
	end
	if (r[z][6:4]==3'b010)
	begin
	res<=result;
	if (res*result+r[z][3:0]<=1023) result<=res*result+r[z][3:0];
	else 
	begin
	result<=res*result+r[z][3:0]-1024;
	overflow<=1;
	end
	z<=z+1;
	end
	if (r[z][6:4]==3'b100)
	begin
	res<=result;
	result<=result[0]+result[1]+result[2]+result[3]+result[4]+result[5]+result[6]+result[7]+result[8]+result[9];
	z<=z+1;
	end
	if (r[z][6:4]==3'b101)
	begin
	res<=result;
	result<=1023-result;
	z<=z+1;
	end
	if (r[z][6:4]==3'b110)
	begin
	res<=result;
	v<=r[z][3:0];
	if (r[z+1][7]==1'b0) z<=r[z][3:0];
	else z<=z+1;
	end
	end
	if (r[z+1][7]==1'b0 && r[z][6:4]!=3'b110) 
	begin
	if(v==5'b0) z<=5'b0;
	else z<=v;
	end
	end
	end
	endmodule
	

			
			 
		
		
			