`timescale 1ns / 1ps 
module lab3_2(
			input[4:0] smartCode,
			input CLK, 
			input lab, //0:Digital, 1:Mera
			input [1:0] mode, //00:exit, 01:enter, 1x: idle 
			output reg [5:0] numOfStuInMera,
			output reg [5:0] numOfStuInDigital,
			output reg restrictionWarnMera,//1:show warning, 0:do not show warning
			output reg isFullMera, //1:full, 0:not full
			output reg isEmptyMera, //1: empty, 0:not empty
			output reg unlockMera,	//1:door is open, 0:closed
			output reg restrictionWarnDigital,//1:show warning, 0:do not show warning
			output reg isFullDigital, //1:full, 0:not full
			output reg isEmptyDigital, //1: empty, 0:not empty
			output reg unlockDigital //1:door is open, 0:closed
	);
	 
	// You may declare your variables below	
	
	initial begin
			
			numOfStuInMera=0;
			numOfStuInDigital=0;
			restrictionWarnMera=0;
			isFullMera=0;
			isEmptyMera=1'b1;
			unlockMera=0;		
			restrictionWarnDigital=0;
			isFullDigital=0;
			isEmptyDigital=1'b1;
			unlockDigital=0;
	end
	//Modify the lines below to implement your design
	always @(posedge CLK) 
		begin
		
		if (lab == 1'b0)
			begin
			unlockMera <= 1'b0;
			restrictionWarnDigital <= 1'b0;
			restrictionWarnMera <= 1'b0;
			if (mode == 2'b00) 
			begin
			unlockDigital <= 1'b1;
			numOfStuInDigital <= numOfStuInDigital-1;
			if (numOfStuInDigital==1) isEmptyDigital <= 1'b1;
			if (numOfStuInDigital==30) isEmptyDigital <= 1'b0;
			end
			if (mode == 2'b01)
			begin
				
				if (numOfStuInDigital < 6'd15)
				begin
				unlockDigital <= 1'b1;
				numOfStuInDigital <= numOfStuInDigital+1;
				if (numOfStuInDigital == 0) isEmptyDigital <= 1'b0;
				end
				else if (numOfStuInDigital >= 6'd15)
				begin 
				if (smartCode[0]+smartCode[1]+smartCode[2]+smartCode[3]+smartCode[4] == 2 || 
				smartCode[0]+smartCode[1]+smartCode[2]+smartCode[3]+smartCode[4] == 4 ||
				smartCode[0]+smartCode[1]+smartCode[2]+smartCode[3]+smartCode[4] == 6)
				begin
					restrictionWarnDigital<=1'b1;
					unlockDigital <=1'b0;
				end
				else 
				begin
				unlockDigital <= 1'b1;
				numOfStuInDigital <= numOfStuInDigital + 1;
				if (numOfStuInDigital == 29) isFullDigital <= 1'b1;
				end
				end
				end
			if (mode == 2'b11 || mode == 2'b10)
			begin
			unlockDigital <= 1'b0;
			restrictionWarnDigital<=1'b0;
			end
			end
			
			 
		
		if (lab == 1'b1)
			begin
			unlockDigital <=1'b0;
			restrictionWarnDigital <= 1'b0;
			restrictionWarnMera <= 1'b0;
			if (mode == 2'b00) 
			begin
			unlockMera <= 1'b1;
			numOfStuInMera<=numOfStuInMera-1;
			if (numOfStuInMera==1) isEmptyMera <= 1'b1;
			if (numOfStuInMera==30) isEmptyMera <= 1'b0;
			end
			if (mode == 2'b01)
			begin
				if (numOfStuInMera < 6'd15)
				begin
				unlockMera <= 1'b1;
				numOfStuInMera<= numOfStuInMera+1;
				if (numOfStuInMera == 0) isEmptyMera <= 1'b0;
				end
				else if (numOfStuInMera >= 6'd15)
				begin 
				if (smartCode[0]+smartCode[1]+smartCode[2]+smartCode[3]+smartCode[4] == 1 || 
				smartCode[0]+smartCode[1]+smartCode[2]+smartCode[3]+smartCode[4] == 3 ||
				smartCode[0]+smartCode[1]+smartCode[2]+smartCode[3]+smartCode[4] == 5)
				begin
					restrictionWarnMera<=1'b1;
					unlockMera <= 1'b0;
				end
				else if (isFullMera != 1'b1)
				begin
				unlockMera <= 1'b1;
				numOfStuInMera <= numOfStuInMera + 1;
				if (numOfStuInMera == 29) isFullMera <= 1'b1;
				end
				end
				end
			if (mode == 2'b11 || mode == 2'b10)
			begin
			unlockMera <= 1'b0;
			restrictionWarnMera<=1'b0;
			end
			end
			end
			
			
endmodule 