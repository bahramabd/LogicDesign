`timescale 1ns / 1ps
module lab4ROM (input [3:0] romAddr, output reg[4:0] romOutput);

/*Write your code here*/
	always@(*)
	begin
	romOutput[4] = romAddr[3];
	romOutput[3] = (~romAddr[3]&romAddr[2])|(romAddr[2]&romAddr[0])|(romAddr[3]&romAddr[1]&~romAddr[0])|(romAddr[3]&~romAddr[2]&~romAddr[1]);
	romOutput[2] = (~romAddr[3]&romAddr[1])|(~romAddr[3]&romAddr[0]&romAddr[2])|(romAddr[3]&~romAddr[1]&~romAddr[0])|(romAddr[3]&~romAddr[2]&~romAddr[1])|(romAddr[3]&~romAddr[0]&~romAddr[2]);
	romOutput[1] = (romAddr[2]&~romAddr[1]&~romAddr[0])|(~romAddr[3]&romAddr[0]&romAddr[1])|(~romAddr[2]&romAddr[1]&~romAddr[0])|(romAddr[3]&~romAddr[2]&~romAddr[1]&romAddr[0])|(romAddr[2]&romAddr[1]&romAddr[0]);
	romOutput[0] = (~romAddr[3]&~romAddr[2]&romAddr[0])|(romAddr[2]&~romAddr[0])|(romAddr[3]&~romAddr[2]&~romAddr[0]);
	end
endmodule
																							
module lab4RAM (
	input ramMode, //0:read, 1:write
	input [3:0] ramAddr, 
	input [4:0] ramInput,
	input  ramOp, //0:polynomial, 1:derivative
	input [1:0] ramArg,  //00:+1, 01:+2, 10:-1, 11:-2
	input CLK, 
	output reg [8:0] ramOutput);
	reg [7:0] inp;
	reg [8:0] r [0:15];
	reg q;
	integer j;
/*Write your code here*/
initial begin
	inp=0;
	j=0;
	ramOutput=0;
	for(j=0;j<16;j=j+1)
	begin
	r[j]=0;
	end
	end
	always@(ramMode or ramOp or ramInput or ramArg or r[ramAddr])
	begin
	if (ramMode == 0) ramOutput = r[ramAddr];
	else
	begin
	ramOutput=ramOutput;
		inp = 0;
		if (ramOp==1'b0)
		begin
			if (ramInput[4]==1'b0)
			begin
			case (ramArg)
				2'b00 : inp = inp + 1;
				2'b01 : inp = inp + 16;
				2'b10 : inp = inp + 1;
				2'b11 : inp = inp + 16;
				endcase
				end
			else if (ramInput[4]==1'b1)
			begin
			case (ramArg)
				2'b00 : inp = inp - 1;
				2'b01 : inp = inp - 16;
				2'b10 : inp = inp - 1;
				2'b11 : inp = inp - 16;
				endcase
				end
			
			if (ramInput[3]==1'b0)
			begin
			case (ramArg)
				2'b00 : inp = inp + 1;
				2'b01 : inp = inp + 8;
				2'b10 : inp = inp - 1;
				2'b11 : inp = inp - 8;
				endcase
				end
			else if (ramInput[3]==1'b1)
			begin
			case (ramArg)
				2'b00 : inp = inp - 1;
				2'b01 : inp = inp - 8;
				2'b10 : inp = inp + 1;
				2'b11 : inp = inp + 8;
				endcase
				end
			if (ramInput[2]==1'b0)
			begin
			case (ramArg)
				2'b00 : inp = inp + 1;
				2'b01 : inp = inp + 4;
				2'b10 : inp = inp + 1;
				2'b11 : inp = inp + 4;
				endcase
				end
			else if (ramInput[2]==1'b1)
			begin
			case (ramArg)
				2'b00 : inp = inp - 1;
				2'b01 : inp = inp - 4;
				2'b10 : inp = inp - 1;
				2'b11 : inp = inp - 4;
				endcase
				end
			if (ramInput[1]==1'b0)
			begin
			case (ramArg)
				2'b00 : inp = inp + 1;
				2'b01 : inp = inp + 2;
				2'b10 : inp = inp - 1;
				2'b11 : inp = inp - 2;
				endcase
				end
			else if (ramInput[1]==1'b1)
			begin
			case (ramArg)
				2'b00 : inp = inp - 1;
				2'b01 : inp = inp - 2;
				2'b10 : inp = inp + 1;
				2'b11 : inp = inp + 2;
				endcase
				end
			if (ramInput[0]==1'b0) inp = inp + 1;
			else if (ramInput[0]==1'b1) inp = inp - 1;
			end
		if (ramOp==1'b1)
		begin
			if (ramInput[4]==1'b0)
			begin
			case (ramArg)
				2'b00 : inp = inp + 4;
				2'b01 : inp = inp + 32;
				2'b10 : inp = inp - 4;
				2'b11 : inp = inp - 32;
				endcase
				end
			else if (ramInput[4]==1'b1)
			begin
			case (ramArg)
				2'b00 : inp = inp - 4;
				2'b01 : inp = inp - 32;
				2'b10 : inp = inp + 4;
				2'b11 : inp = inp + 32;
				endcase
				end
			
			if (ramInput[3]==1'b0)
			begin
			case (ramArg)
				2'b00 : inp = inp + 3;
				2'b01 : inp = inp + 12;
				2'b10 : inp = inp + 3;
				2'b11 : inp = inp + 12;
				endcase
				end
			else if (ramInput[3]==1'b1)
			begin
			case (ramArg)
				2'b00 : inp = inp - 3;
				2'b01 : inp = inp - 12;
				2'b10 : inp = inp - 3;
				2'b11 : inp = inp - 12;
				endcase
				end
			if (ramInput[2]==1'b0)
			begin
			case (ramArg)
				2'b00 : inp = inp + 2;
				2'b01 : inp = inp + 4;
				2'b10 : inp = inp - 2;
				2'b11 : inp = inp - 4;
				endcase
				end
			else if (ramInput[2]==1'b1)
			begin
			case (ramArg)
				2'b00 : inp = inp - 2;
				2'b01 : inp = inp - 4;
				2'b10 : inp = inp + 2;
				2'b11 : inp = inp + 4;
				endcase
				end
			
			if (ramInput[1]==1'b0) inp = inp + 1;
			else if (ramInput[1]==1'b1) inp = inp - 1;

			end
			if (inp[7]==1'b0) q=1'd0;
			else 
			begin
			q = 1'd1;
			inp = -inp;
			end
			end
			end
		always@(posedge CLK)
		begin
		if (ramMode == 1'b1)
		begin
		r[ramAddr][8]<=q;
		r[ramAddr][7:0]<=inp;
		end
		end
endmodule


module polMEM(input mode, input [3:0] memAddr, input op, input [1:0] arg, input CLK, output wire [8:0] memOutput);

	/*Don't edit this module*/
	wire [4:0]  romOutput;

	lab4ROM RO(memAddr, romOutput);
	lab4RAM RA(mode, memAddr, romOutput, op, arg, CLK, memOutput);



endmodule
