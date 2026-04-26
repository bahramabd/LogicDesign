`timescale 1ns / 1ps

module ab(input A, input B, input clk, output reg Q);

	 initial Q = 0;
		
    // You can implement your code here
    // ...
	  always@(posedge clk)
		begin
		  if(A == 0 & B == 0)
			begin
			 Q <= Q;
			 
			end
		  else if(A==0 & B == 1)
			begin
			 Q <= 1;
			 
			end
		  else if(A == 1 & B == 0)
			begin
			 Q <= 0;
			 
			end
		  else if(A == 1 & B == 1)
			begin
			 Q <= ~Q;
			 
			end
		end 
	 endmodule

module ic1337(// Inputs
              input I0,
              input I1,
              input I2,
              input clk,
              // Outputs
              output Q0,
              output Q1,
              output Z);

    // You can implement your code here
    // ...
	 wire k0,k1,k2,k3;
	 reg c0; reg c1;
	 initial c0 = 0; initial c1 = 0;
	 nor(k0,I0,~I1); and(k1,k0,~I2); nor(k2,~I1,I2); xnor(k3,k2,I0);
	 always@(posedge clk)
		begin
		  if(k1 == 1'b0 & I2 == 1'b0)
			begin
			 c0 <= c0;
			 
			end
		  else if(k1 == 1'b0 & I2 == 1'b1)
			begin
			 c0 <= 1;
			 
			end
		  else if(k1 == 1'b1 & I2 == 1'b0)
			begin
			 c0 <= 0;
			 
			end
		  else if(k1 == 1'b1 & I2 == 1'b1)
			begin
			 c0 <= ~c0;
			 
			end
		end 
		
		always@(posedge clk)
		begin
		  if(~I2 == 1'b0 & k3 == 1'b0)
			begin
			 c1 <= c1;
			 
			end
		  else if(~I2==1'b0 & k3 == 1'b1)
			begin
			 c1 <= 1;
			 
			end
		  else if(~I2 == 1'b1 & k3 == 1'b0)
			begin
			 c1 <= 0;
			 
			end
		  else if(~I2 == 1'b1 & k3 == 1'b1)
			begin
			 c1 <= ~c1;
			 
			end
		end 
		assign Q0 = c0; assign Q1 =c1;
		assign Z = Q0^Q1;
		
	 
	 
	 


endmodule
