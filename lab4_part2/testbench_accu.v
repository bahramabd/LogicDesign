`timescale 1ns / 1ps
module testbench_Accumulator(
    );

	reg      mode;
    reg[2:0] opCode;
    reg[3:0] value;
    reg CLK;
    reg reset;
    // OUTPUTS
    wire [9:0] result;
    wire cacheFull;
    wire invalidOp;
    wire overflow;
    wire [223:0] cache;
    wire integer cachecount;
    wire integer ins_num;
	 
	//instance
	lab4_2 Accumulator(mode, opCode, value, CLK, reset, result, cacheFull, invalidOp, overflow);
	//Set initial values
	initial CLK = 0;	
	always #5 CLK = ~CLK;	 

	initial begin
		$display("Testbench - Just Outputs");
		#1;
		opCode = 3'b000;
		value = 4'b0001;
		mode=1'b0;
		$display("ADD1 op with value 1 loaded. Expected: 0-0-0-X");
		#5;
      	      	//$display("cF:%b iO:%b oF:%b result:%d ",cacheFull,invalidOp,overflow,result);
      	      	$display("cF:%b iO:%b oF:%b result:%d ",cacheFull,invalidOp,overflow,result);

		opCode = 3'b011;
		value = 4'bXXXX;
		mode=1'b0;
		$display("Invalid instruction is tried to be loaded. Expected: 0-1-0-X");
		#10;
      	      	$display("cF:%b iO:%b oF:%b result:%d ",cacheFull,invalidOp,overflow,result);

      	opCode = 3'b001;
		value = 4'b0000;
		mode=1'b0;
		$display("ADD2 op with value 0 loaded. Expected: 0-0-0-X");
		#10;
      	      	$display("cF:%b iO:%b oF:%b result:%d ",cacheFull,invalidOp,overflow,result);

      	opCode = 3'b110;
		value = 4'b0011;
		mode=1'b0;
		$display("SETR op with value 3 loaded. Expected: 0-0-0-X");
		#10;
      	      	$display("cF:%b iO:%b oF:%b result:%d ",cacheFull,invalidOp,overflow,result);

      	opCode = 3'b001;
		value = 4'b0000;
		mode=1'b0;
		$display("ADD2 op with value 0 loaded. Expected: 0-0-0-X");
		#10;
      	      	$display("cF:%b iO:%b oF:%b result:%d ",cacheFull,invalidOp,overflow,result);

      	opCode = 3'bXXX;
		value = 4'bXXXX;
		mode=1'b1;
		$display("Execution mode: ADD1, Expected: 0-0-0-1");
		#10;
      	      	$display("cF:%b iO:%b oF:%b result:%d ",cacheFull,invalidOp,overflow,result);

      	opCode = 3'bXXX;
		value = 4'bXXXX;
		mode=1'b1;
		$display("Execution mode: ADD2, Expected: 0-0-0-1");
		#10;
      	      	$display("cF:%b iO:%b oF:%b result:%d ",cacheFull,invalidOp,overflow,result);

      	opCode = 3'bXXX;
		value = 4'bXXXX;
		mode=1'b1;
		$display("Execution mode: SETR, Expected: 0-0-0-1, offset is set to 3");
		#10;
      	      	$display("cF:%b iO:%b oF:%b result:%d ",cacheFull,invalidOp,overflow,result);

      	opCode = 3'bXXX;
		value = 4'bXXXX;
		mode=1'b1;
		$display("Execution mode: ADD2, Expected: 0-0-0-2");
		#10;
      	      	$display("cF:%b iO:%b oF:%b result:%d ",cacheFull,invalidOp,overflow,result);

      	opCode = 3'bXXX;
		value = 4'bXXXX;
		mode=1'b1;
		$display("Execution mode: ADD2, Expected: 0-0-0-3");
		#10;
      	      	$display("cF:%b iO:%b oF:%b result:%d ",cacheFull,invalidOp,overflow,result);

      	opCode = 3'bXXX;
		value = 4'bXXXX;
		mode=1'b1;
		$display("Execution mode: ADD2, Expected: 0-0-0-5");
		#10;
      	      	$display("cF:%b iO:%b oF:%b result:%d ",cacheFull,invalidOp,overflow,result);

      	opCode = 3'bXXX;
		value = 4'bXXXX;
		mode=1'b1;
		$display("Execution mode: ADD2, Expected: 0-0-0-8");
		#10;
      	      	$display("cF:%b iO:%b oF:%b result:%d ",cacheFull,invalidOp,overflow,result);

      	opCode = 3'bXXX;
		value = 4'bXXXX;
		mode=1'b1;
		$display("Execution mode: ADD2, Expected: 0-0-0-13");
		#10;
      	      	$display("cF:%b iO:%b oF:%b result:%d ",cacheFull,invalidOp,overflow,result);

      	opCode = 3'bXXX;
		value = 4'bXXXX;
		mode=1'b1;
		$display("Execution mode: ADD2, Expected: 0-0-0-21");
		#10;
      	      	$display("cF:%b iO:%b oF:%b result:%d ",cacheFull,invalidOp,overflow,result);

      	opCode = 3'bXXX;
		value = 4'bXXXX;
		mode=1'b1;
		$display("Execution mode: ADD2, Expected: 0-0-0-34");
		#10;
      	      	$display("cF:%b iO:%b oF:%b result:%d ",cacheFull,invalidOp,overflow,result);

      	opCode = 3'bXXX;
		value = 4'bXXXX;
		mode=1'b1;
		$display("Execution mode: ADD2, Expected: 0-0-0-55");
		#10;
      	      	$display("cF:%b iO:%b oF:%b result:%d ",cacheFull,invalidOp,overflow,result);

      	opCode = 3'bXXX;
		value = 4'bXXXX;
		mode=1'b1;
		$display("Execution mode: ADD2, Expected: 0-0-0-89");
		#10;
      	      	$display("cF:%b iO:%b oF:%b result:%d ",cacheFull,invalidOp,overflow,result);

      	opCode = 3'bXXX;
		value = 4'bXXXX;
		mode=1'b1;
		$display("Execution mode: ADD2, Expected: 0-0-0-144");
		#10;
      	      	$display("cF:%b iO:%b oF:%b result:%d ",cacheFull,invalidOp,overflow,result);

      	opCode = 3'bXXX;
		value = 4'bXXXX;
		mode=1'b1;
		$display("Execution mode: ADD2, Expected: 0-0-0-233");
		#10;
      	      	$display("cF:%b iO:%b oF:%b result:%d ",cacheFull,invalidOp,overflow,result);

      	opCode = 3'bXXX;
		value = 4'bXXXX;
		mode=1'b1;
		$display("Execution mode: ADD2, Expected: 0-0-0-377");
		#10;
      			$display("cF:%b iO:%b oF:%b result:%d ",cacheFull,invalidOp,overflow,result);

      	opCode = 3'bXXX;
		value = 4'bXXXX;
		mode=1'b1;
		$display("Execution mode: ADD2, Expected: 0-0-0-610");
		#10;
      	      	$display("cF:%b iO:%b oF:%b result:%d ",cacheFull,invalidOp,overflow,result);

      	opCode = 3'bXXX;
		value = 4'bXXXX;
		mode=1'b1;
		$display("Execution mode: ADD2, Expected: 0-0-0-987");
		#10;
      	      	$display("cF:%b iO:%b oF:%b result:%d ",cacheFull,invalidOp,overflow,result);

      	opCode = 3'bXXX;
		value = 4'bXXXX;
		mode=1'b1;
		$display("Execution mode: ADD2, Expected: 0-0-1-573, overflow occurs.");
		#10;
      	      	$display("cF:%b iO:%b oF:%b result:%d ",cacheFull,invalidOp,overflow,result);

      	opCode = 3'b100;
		value = 4'bXXXX;
		mode=1'b0;
		$display("POPC is loaded, Expected: 0-0-1-X");
		#10;
      	      	$display("cF:%b iO:%b oF:%b result:%d ",cacheFull,invalidOp,overflow,result);

      	opCode = 3'bXXX;
		value = 4'bXXXX;
		mode=1'b1;
		$display("Execution mode: ADD2, Expected: 0-0-1-536");
		#10;
      	      	$display("cF:%b iO:%b oF:%b result:%d ",cacheFull,invalidOp,overflow,result);


      	opCode = 3'bXXX;
		value = 4'bXXXX;
		mode=1'b1;
		$display("Execution mode: POPC, Expected: 0-0-0-3");
		#10;
      	      	$display("cF:%b iO:%b oF:%b result:%d ",cacheFull,invalidOp,overflow,result);

      	opCode = 3'b101;
		value = 4'bXXXX;
		mode=1'b0;
		$display("---------------");
		$display("---------------");
		$display("Repeated Brev operation loads, Expected 0-0-0-X");
		$display("---------------");
		$display("---------------");
		#10;
      	      	$display("cF:%b iO:%b oF:%b result:%d ",cacheFull,invalidOp,overflow,result);

  		opCode = 3'b101;
		value = 4'bXXXX;
		mode=1'b0;
		#10;
      	      	$display("cF:%b iO:%b oF:%b result:%d ",cacheFull,invalidOp,overflow,result);

      	opCode = 3'b101;
		value = 4'bXXXX;
		mode=1'b0;
		#10;
      	      	$display("cF:%b iO:%b oF:%b result:%d ",cacheFull,invalidOp,overflow,result);

      	opCode = 3'b101;
		value = 4'bXXXX;
		mode=1'b0;
		#10;
      	      	$display("cF:%b iO:%b oF:%b result:%d ",cacheFull,invalidOp,overflow,result);

      	opCode = 3'b101;
		value = 4'bXXXX;
		mode=1'b0;
		#10;
      	      	$display("cF:%b iO:%b oF:%b result:%d ",cacheFull,invalidOp,overflow,result);

      	opCode = 3'b101;
		value = 4'bXXXX;
		mode=1'b0;
		#10;
      	      	$display("cF:%b iO:%b oF:%b result:%d ",cacheFull,invalidOp,overflow,result);

      	opCode = 3'b101;
		value = 4'bXXXX;
		mode=1'b0;
		#10;
      	      	$display("cF:%b iO:%b oF:%b result:%d ",cacheFull,invalidOp,overflow,result);

      	opCode = 3'b101;
		value = 4'bXXXX;
		mode=1'b0;
		#10;
      	      	$display("cF:%b iO:%b oF:%b result:%d ",cacheFull,invalidOp,overflow,result);

      	opCode = 3'b101;
		value = 4'bXXXX;
		mode=1'b0;
		#10;
      	      	$display("cF:%b iO:%b oF:%b result:%d ",cacheFull,invalidOp,overflow,result);

      	opCode = 3'b101;
		value = 4'bXXXX;
		mode=1'b0;
		#10;
      	      	$display("cF:%b iO:%b oF:%b result:%d ",cacheFull,invalidOp,overflow,result);

      	opCode = 3'b101;
		value = 4'bXXXX;
		mode=1'b0;
		#10;
      	      	$display("cF:%b iO:%b oF:%b result:%d ",cacheFull,invalidOp,overflow,result);

      	opCode = 3'b101;
		value = 4'bXXXX;
		mode=1'b0;
		#10;
      	      	$display("cF:%b iO:%b oF:%b result:%d ",cacheFull,invalidOp,overflow,result);

      	opCode = 3'b101;
		value = 4'bXXXX;
		mode=1'b0;
		#10;
      	      	$display("cF:%b iO:%b oF:%b result:%d ",cacheFull,invalidOp,overflow,result);

      	opCode = 3'b101;
		value = 4'bXXXX;
		mode=1'b0;
		#10;
      	      	$display("cF:%b iO:%b oF:%b result:%d ",cacheFull,invalidOp,overflow,result);

      	opCode = 3'b101;
		value = 4'bXXXX;
		mode=1'b0;
		#10;
      	      	$display("cF:%b iO:%b oF:%b result:%d ",cacheFull,invalidOp,overflow,result);

      	opCode = 3'b101;
		value = 4'bXXXX;
		mode=1'b0;
		#10;
      	      	$display("cF:%b iO:%b oF:%b result:%d ",cacheFull,invalidOp,overflow,result);

      	opCode = 3'b101;
		value = 4'bXXXX;
		mode=1'b0;
		#10;
      	      	$display("cF:%b iO:%b oF:%b result:%d ",cacheFull,invalidOp,overflow,result);

      	opCode = 3'b101;
		value = 4'bXXXX;
		mode=1'b0;
		#10;
      	      	$display("cF:%b iO:%b oF:%b result:%d ",cacheFull,invalidOp,overflow,result);

      	opCode = 3'b101;
		value = 4'bXXXX;
		mode=1'b0;
		#10;
      	      	$display("cF:%b iO:%b oF:%b result:%d ",cacheFull,invalidOp,overflow,result);

      	opCode = 3'b101;
		value = 4'bXXXX;
		mode=1'b0;
		#10;
      	      	$display("cF:%b iO:%b oF:%b result:%d ",cacheFull,invalidOp,overflow,result);

      	opCode = 3'b101;
		value = 4'bXXXX;
		mode=1'b0;
		#10;
      	      	$display("cF:%b iO:%b oF:%b result:%d ",cacheFull,invalidOp,overflow,result);

      	opCode = 3'b101;
		value = 4'bXXXX;
		mode=1'b0;
		#10;
      	      	$display("cF:%b iO:%b oF:%b result:%d ",cacheFull,invalidOp,overflow,result);

      	opCode = 3'b101;
		value = 4'bXXXX;
		mode=1'b0;
		#10;
      	      	$display("cF:%b iO:%b oF:%b result:%d ",cacheFull,invalidOp,overflow,result);

      	opCode = 3'b101;
		value = 4'bXXXX;
		mode=1'b0;
		#10;
      	      	$display("cF:%b iO:%b oF:%b result:%d ",cacheFull,invalidOp,overflow,result);

      	opCode = 3'b101;
		value = 4'bXXXX;
		mode=1'b0;
		#10;
      	      	$display("cF:%b iO:%b oF:%b result:%d ",cacheFull,invalidOp,overflow,result);

      	opCode = 3'b101;
		value = 4'bXXXX;
		mode=1'b0;
		#10;
      	      	$display("cF:%b iO:%b oF:%b result:%d ",cacheFull,invalidOp,overflow,result);

      	opCode = 3'b101;
		value = 4'bXXXX;
		mode=1'b0;
		$display("Brev is tried to be loaded and indeed it is loaded, 32 instructions in cache, no warning yet, Expected: 0-0-0-X");
		#10;
      	      	$display("cF:%b iO:%b oF:%b result:%d ",cacheFull,invalidOp,overflow,result);

      	opCode = 3'b101;
		value = 4'bXXXX;
		mode=1'b0;
		$display("Brev is tried to be loaded, but cache is FULL, Expected: 1-0-0-X");
		#10;
      	      	$display("cF:%b iO:%b oF:%b result:%d ",cacheFull,invalidOp,overflow,result);
	
/*


ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b00000;
ramArg = 2'b00;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b00000;
ramArg = 2'b01;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b00000;
ramArg = 2'b01;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b00000;
ramArg = 2'b10;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b00000;
ramArg = 2'b10;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b00000;
ramArg = 2'b11;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b00000;
ramArg = 2'b11;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b00001;
ramArg = 2'b00;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b00001;
ramArg = 2'b00;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b00001;
ramArg = 2'b01;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b00001;
ramArg = 2'b01;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b00001;
ramArg = 2'b10;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b00001;
ramArg = 2'b10;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b00001;
ramArg = 2'b11;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b00001;
ramArg = 2'b11;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b00110;
ramArg = 2'b00;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b00110;
ramArg = 2'b00;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b00110;
ramArg = 2'b01;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b00110;
ramArg = 2'b01;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b00110;
ramArg = 2'b10;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b00110;
ramArg = 2'b10;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b00110;
ramArg = 2'b11;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b00110;
ramArg = 2'b11;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b00111;
ramArg = 2'b00;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b00111;
ramArg = 2'b00;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b00111;
ramArg = 2'b01;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b00111;
ramArg = 2'b01;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b00111;
ramArg = 2'b10;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b00111;
ramArg = 2'b10;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b00111;
ramArg = 2'b11;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b00111;
ramArg = 2'b11;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b01011;
ramArg = 2'b00;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b01011;
ramArg = 2'b00;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b01011;
ramArg = 2'b01;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b01011;
ramArg = 2'b01;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b01011;
ramArg = 2'b10;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b01011;
ramArg = 2'b10;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b01011;
ramArg = 2'b11;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b01011;
ramArg = 2'b11;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b01100;
ramArg = 2'b00;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b01100;
ramArg = 2'b00;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b01100;
ramArg = 2'b01;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b01100;
ramArg = 2'b01;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b01100;
ramArg = 2'b10;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b01100;
ramArg = 2'b10;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b01100;
ramArg = 2'b11;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b01100;
ramArg = 2'b11;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b01101;
ramArg = 2'b00;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b01101;
ramArg = 2'b00;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b01101;
ramArg = 2'b01;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b01101;
ramArg = 2'b01;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b01101;
ramArg = 2'b10;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b01101;
ramArg = 2'b10;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b01101;
ramArg = 2'b11;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b01101;
ramArg = 2'b11;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b01110;
ramArg = 2'b00;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b01110;
ramArg = 2'b00;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b01110;
ramArg = 2'b01;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b01110;
ramArg = 2'b01;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b01110;
ramArg = 2'b10;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b01110;
ramArg = 2'b10;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b01110;
ramArg = 2'b11;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b01110;
ramArg = 2'b11;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b11101;
ramArg = 2'b00;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b11101;
ramArg = 2'b00;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b11101;
ramArg = 2'b01;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b11101;
ramArg = 2'b01;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b11101;
ramArg = 2'b10;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b11101;
ramArg = 2'b10;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b11101;
ramArg = 2'b11;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b11101;
ramArg = 2'b11;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b11110;
ramArg = 2'b00;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b11110;
ramArg = 2'b00;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b11110;
ramArg = 2'b01;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b11110;
ramArg = 2'b01;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b11110;
ramArg = 2'b10;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b11110;
ramArg = 2'b10;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b11110;
ramArg = 2'b11;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b11110;
ramArg = 2'b11;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b11111;
ramArg = 2'b00;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b11111;
ramArg = 2'b00;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b11111;
ramArg = 2'b01;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b11111;
ramArg = 2'b01;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b11111;
ramArg = 2'b10;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b11111;
ramArg = 2'b10;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b11111;
ramArg = 2'b11;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b11111;
ramArg = 2'b11;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b10000;
ramArg = 2'b00;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b10000;
ramArg = 2'b00;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b10000;
ramArg = 2'b01;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b10000;
ramArg = 2'b01;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b10000;
ramArg = 2'b10;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b10000;
ramArg = 2'b10;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b10000;
ramArg = 2'b11;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b10000;
ramArg = 2'b11;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b10111;
ramArg = 2'b00;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b10111;
ramArg = 2'b00;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b10111;
ramArg = 2'b01;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b10111;
ramArg = 2'b01;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b10111;
ramArg = 2'b10;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b10111;
ramArg = 2'b10;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b10111;
ramArg = 2'b11;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b10111;
ramArg = 2'b11;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b11000;
ramArg = 2'b00;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b11000;
ramArg = 2'b00;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b11000;
ramArg = 2'b01;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b11000;
ramArg = 2'b01;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b11000;
ramArg = 2'b10;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b11000;
ramArg = 2'b10;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b11000;
ramArg = 2'b11;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b11000;
ramArg = 2'b11;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b11001;
ramArg = 2'b00;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b11001;
ramArg = 2'b00;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b11001;
ramArg = 2'b01;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b11001;
ramArg = 2'b01;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b11001;
ramArg = 2'b10;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b11001;
ramArg = 2'b10;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b11001;
ramArg = 2'b11;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b11001;
ramArg = 2'b11;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b11010;
ramArg = 2'b00;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b11010;
ramArg = 2'b00;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b11010;
ramArg = 2'b01;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b11010;
ramArg = 2'b01;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b11010;
ramArg = 2'b10;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b11010;
ramArg = 2'b10;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b0;
ramInput = 5'b11010;
ramArg = 2'b11;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);

ramMode = 1'b1;
ramOp = 1'b1;
ramInput = 5'b11010;
ramArg = 2'b11;
#10;

ramMode = 1'b0;
#1;
$display("\%b \%b \%b \%b",ramInput,ramOp,ramArg,ramOutput);



*/		
		$display("Testbench was finished");	
		$display("--------------------");
		$display("--------------------");
		$display("--------------------");
		$display("--------------------");
		$display("--------------------");
		$finish;
	end

endmodule
