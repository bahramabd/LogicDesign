
module testbench_lab4_2;

    reg mode;
    reg[2:0] opCode;
    reg[3:0] value;
    reg CLK;
    reg reset;
    wire[9:0] result;
    wire cacheFull;
    wire invalidOp;
    wire overflow;

    initial begin
        CLK = 0;
    end
    lab4_2 nesne(mode,opCode,value,CLK,reset,result,cacheFull,invalidOp,overflow);

    always #3 CLK = ~CLK;

    initial begin
            $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
            if(cacheFull == 0 && invalidOp == 0 && overflow == 0) $display("Line No 1 - Correct!");
            else $display("WRONG Line No 1");
            $display("-------------------------------------------");
            mode = 1'b0;
            opCode = 3'b000;
            value = 4'b0001;
        #4;
            $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
            if(cacheFull == 0 && invalidOp == 0 && overflow == 0) $display("Line No 2 - Correct!");
            else begin
                $display("WRONG Line No 2");
                $finish;
            end
            $display("-------------------------------------------");
            mode = 1'b0;
            opCode = 3'b011;
            value = 4'b0001;
        #6; 
            $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
            if(cacheFull == 0 && invalidOp == 1 && overflow == 0) $display("Line No 3 - Correct!");
            else begin
                $display("WRONG Line No 3");
                $finish;
            end
            $display("-------------------------------------------");
            mode = 1'b0;
            opCode = 3'b001;
            value = 4'b0000;
        #6;
            $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
            if(cacheFull == 0 && invalidOp == 0 && overflow == 0) $display("Line No 4 - Correct!");
            else begin
                $display("WRONG Line No 4");
                $finish;
            end
            $display("-------------------------------------------");
            mode = 1'b0;
            opCode = 3'b111;
            value = 4'b0011;
        #6;
            $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
            if(cacheFull == 0 && invalidOp == 1 && overflow == 0) $display("Line No (Xtra case opCode111) - Correct!");
            else begin
                $display("WRONG Line No (Xtra case opCode111)");
                $finish;
            end
            $display("-------------------------------------------");
            mode = 1'b0;
            opCode = 3'b110;
            value = 4'b0011;
        #6;
            $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
            if(cacheFull == 0 && invalidOp == 0 && overflow == 0) $display("Line No 4 - Correct!");
            else begin
                $display("WRONG Line No 4");
                $finish;
            end
            $display("-------------------------------------------");
        mode = 1'b0;
        opCode = 3'b001;
        value = 4'b0000;
        #6;
            $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
            if(cacheFull == 0 && invalidOp == 0 && overflow == 0) $display("Line No 5 - Correct!");
            else begin
                $display("WRONG Line No 5");
                $finish;
            end
            $display("-------------------------------------------");
        mode = 1'b1;
        opCode = 3'b011;
        value = 4'b0001;
        #6;
            $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
            if(cacheFull == 0 && invalidOp == 0 && overflow == 0 && result == 1) $display("Line No 6 - Correct!");
            else begin
                $display("WRONG Line No 6");
                $finish;
            end
            $display("-------------------------------------------");
        mode = 1'b1;
        opCode = 3'b000;
        value = 4'b0001;
        #6;
            $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
            if(cacheFull == 0 && invalidOp == 0 && overflow == 0 && result == 1) $display("Line No 7 - Correct!");
            else begin
                $display("WRONG Line No 7");
                $finish;
            end
            $display("-------------------------------------------");
        mode = 1'b1;
        opCode = 3'b000;
        value = 4'b0001;
        #6;
            $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
            if(cacheFull == 0 && invalidOp == 0 && overflow == 0 && result == 1) $display("Line No 8 - Correct!");
            else begin
                $display("WRONG Line No 8");
                $finish;
            end
            $display("-------------------------------------------");
        mode = 1'b1;
        opCode = 3'b000;
        value = 4'b0001;
        #6;
            $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
            if(cacheFull == 0 && invalidOp == 0 && overflow == 0 && result == 2) $display("Line No 9 - Correct!");
            else begin
                $display("WRONG Line No 9");
                $finish;
            end
            $display("-------------------------------------------");
        mode = 1'b1;
        opCode = 3'b011;
        value = 4'b0001;
        #6;
            $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
            if(cacheFull == 0 && invalidOp == 0 && overflow == 0 && result == 3) $display("Line No 10 - Correct!");
            else begin
                $display("WRONG Line No 10");
                $finish;
            end
            $display("-------------------------------------------");
        mode = 1'b1;
        opCode = 3'b011;
        value = 4'b0001;
        #6;
            $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
            if(cacheFull == 0 && invalidOp == 0 && overflow == 0 && result == 5) $display("Line No 11 - Correct!");
            else begin
                $display("WRONG Line No 11");
                $finish;
            end
            $display("-------------------------------------------");
        mode = 1'b1;
        opCode = 3'b011;
        value = 4'b0001;
        #6;
            $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
            if(cacheFull == 0 && invalidOp == 0 && overflow == 0 && result == 8) $display("Line No 12-0 - Correct!");
            else begin
                $display("WRONG Line No 12-0");
                $finish;
            end
            $display("-------------------------------------------");
        mode = 1'b1;
        opCode = 3'b010;
        value = 4'b0001;
        #6;
            $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
            if(cacheFull == 0 && invalidOp == 0 && overflow == 0 && result == 13) $display("Line No 12-1 - Correct!");
            else begin
                $display("WRONG Line No 12-1");
                $finish;
            end
            $display("-------------------------------------------");
        mode = 1'b1;
        opCode = 3'b010;
        value = 4'b0001;
        #6;
            $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
            if(cacheFull == 0 && invalidOp == 0 && overflow == 0 && result == 21) $display("Line No 12-2 - Correct!");
            else begin
                $display("WRONG Line No 12-2");
                $finish;
            end
            $display("-------------------------------------------");
        mode = 1'b1;
        opCode = 3'b010;
        value = 4'b0001;
        #6;
            $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
            if(cacheFull == 0 && invalidOp == 0 && overflow == 0 && result == 34) $display("Line No 12-3 - Correct!");
            else begin
                $display("WRONG Line No 12-3");
                $finish;
            end
            $display("-------------------------------------------");
        mode = 1'b1;
        opCode = 3'b010;
        value = 4'b0001;
        #6;
            $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
            if(cacheFull == 0 && invalidOp == 0 && overflow == 0 && result == 55) $display("Line No 12-4 - Correct!");
            else begin
                $display("WRONG Line No 12-4");
                $finish;
            end
            $display("-------------------------------------------");
        mode = 1'b1;
        opCode = 3'b010;
        value = 4'b0001;
        #6;
            $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
            if(cacheFull == 0 && invalidOp == 0 && overflow == 0 && result == 89) $display("Line No 12-5 - Correct!");
            else begin
                $display("WRONG Line No 12-5");
                $finish;
            end
            $display("-------------------------------------------");
        mode = 1'b1;
        opCode = 3'b010;
        value = 4'b0001;
        #6;
            $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
            if(cacheFull == 0 && invalidOp == 0 && overflow == 0 && result == 144) $display("Line No 12-6 - Correct!");
            else begin
                $display("WRONG Line No 12-6");
                $finish;
            end
            $display("-------------------------------------------");
        mode = 1'b1;
        opCode = 3'b010;
        value = 4'b0001;
        #6;
            $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
            if(cacheFull == 0 && invalidOp == 0 && overflow == 0 && result == 233) $display("Line No 12-7 - Correct!");
            else begin
                $display("WRONG Line No 12-7");
                $finish;
            end
            $display("-------------------------------------------");
        mode = 1'b1;
        opCode = 3'b010;
        value = 4'b0001;
        #6;
            $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
            if(cacheFull == 0 && invalidOp == 0 && overflow == 0 && result == 377) $display("Line No 12-8 - Correct!");
            else begin
                $display("WRONG Line No 12-8");
                $finish;
            end
            $display("-------------------------------------------");
        mode = 1'b1;
        opCode = 3'b010;
        value = 4'b0001;
        #6;
            $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
            if(cacheFull == 0 && invalidOp == 0 && overflow == 0 && result == 610) $display("Line No 12-9 - Correct!");
            else begin
                $display("WRONG Line No 12-9");
                $finish;
            end
            $display("-------------------------------------------");
        mode = 1'b1;
        opCode = 3'b010;
        value = 4'b0001;
        #6;
            $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
            if(cacheFull == 0 && invalidOp == 0 && overflow == 0 && result == 987) $display("Line No 12-10 - Correct!");
            else begin
                $display("WRONG Line No 12-10");
                $finish;
            end
            $display("-------------------------------------------");
        mode = 1'b1;
        opCode = 3'b010;
        value = 4'b0001;#6;
            $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
            if(cacheFull == 0 && invalidOp == 0 && overflow == 1 && result == 573) $display("Line No 14 - Correct!");
            else begin
                $display("WRONG Line No 14");
                $finish;
            end
            $display("-------------------------------------------");
        mode = 1'b0;
        opCode = 3'b100;
        value = 4'b0001;
        #6;
            $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
            if(cacheFull == 0 && invalidOp == 0 && overflow == 1) $display("Line No 15 - Correct!");
            else begin
                $display("WRONG Line No 15");
                $finish;
            end
            $display("-------------------------------------------");
        mode = 1'b1;
        opCode = 3'b110;
        value = 4'b0001;
        #6;
            $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
            if(cacheFull == 0 && invalidOp == 0 && overflow == 1 && result == 536) $display("Line No 16 - Correct!");
            else begin
                $display("WRONG Line No 16");
                $finish;
            end
            $display("-------------------------------------------");
        mode = 1'b1;
        opCode = 3'b0;
        value = 4'b0001;
        #6;
            $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
            if(cacheFull == 0 && invalidOp == 0 && overflow == 0 && result == 3) $display("Line No 17 - Correct!");
            else begin
                $display("WRONG Line No 17");
                $finish;
            end
            $display("-------------------------------------------");
        mode = 1'b0;
        opCode = 3'b101;
        value = 4'b0001;
        #6;
            $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
            if(cacheFull == 0 && invalidOp == 0 && overflow == 0) $display("Line No 18 - Correct!");
            else begin
                $display("WRONG Line No 18");
                $finish;
            end
            $display("-------------------------------------------");
        mode = 1'b0;
        opCode = 3'b101;
        value = 4'b0001;
            #6;
                $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
                if(cacheFull == 0 && invalidOp == 0 && overflow == 0) $display("Line No 19-0 - Correct!");
                else begin
                    $display("WRONG Line No 19-0");
                    $finish;
                end
                $display("-------------------------------------------");
            mode = 1'b0;
            opCode = 3'b101;
            value = 4'b0001;
            #6;
                $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
                if(cacheFull == 0 && invalidOp == 0 && overflow == 0) $display("Line No 19-1 - Correct!");
                else begin
                    $display("WRONG Line No 19-1");
                    $finish;
                end
                $display("-------------------------------------------");
            mode = 1'b0;
            opCode = 3'b101;
            value = 4'b0001;
            #6;
                $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
                if(cacheFull == 0 && invalidOp == 0 && overflow == 0) $display("Line No 19-2 - Correct!");
                else begin
                    $display("WRONG Line No 19-2");
                    $finish;
                end
                $display("-------------------------------------------");
            mode = 1'b0;
            opCode = 3'b101;
            value = 4'b0001;
            #6;
                $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
                if(cacheFull == 0 && invalidOp == 0 && overflow == 0) $display("Line No 19-3 - Correct!");
                else begin
                    $display("WRONG Line No 19-3");
                    $finish;
                end
                $display("-------------------------------------------");
            mode = 1'b0;
            opCode = 3'b101;
            value = 4'b0001;
            #6;
                $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
                if(cacheFull == 0 && invalidOp == 0 && overflow == 0) $display("Line No 19-4 - Correct!");
                else begin
                    $display("WRONG Line No 19-4");
                    $finish;
                end
                $display("-------------------------------------------");
            mode = 1'b0;
            opCode = 3'b101;
            value = 4'b0001;
            #6;
                $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
                if(cacheFull == 0 && invalidOp == 0 && overflow == 0) $display("Line No 19-5 - Correct!");
                else begin
                    $display("WRONG Line No 19-5");
                    $finish;
                end
                $display("-------------------------------------------");
            mode = 1'b0;
            opCode = 3'b101;
            value = 4'b0001;
            #6;
                $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
                if(cacheFull == 0 && invalidOp == 0 && overflow == 0) $display("Line No 19-6 - Correct!");
                else begin
                    $display("WRONG Line No 19-6");
                    $finish;
                end
                $display("-------------------------------------------");
            mode = 1'b0;
            opCode = 3'b101;
            value = 4'b0001;
            #6;
                $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
                if(cacheFull == 0 && invalidOp == 0 && overflow == 0) $display("Line No 19-7 - Correct!");
                else begin
                    $display("WRONG Line No 19-7");
                    $finish;
                end
                $display("-------------------------------------------");
            mode = 1'b0;
            opCode = 3'b101;
            value = 4'b0001;
            #6;
                $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
                if(cacheFull == 0 && invalidOp == 0 && overflow == 0) $display("Line No 19-8 - Correct!");
                else begin
                    $display("WRONG Line No 19-8");
                    $finish;
                end
                $display("-------------------------------------------");
            mode = 1'b0;
            opCode = 3'b101;
            value = 4'b0001;
            #6;
                $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
                if(cacheFull == 0 && invalidOp == 0 && overflow == 0) $display("Line No 19-9 - Correct!");
                else begin
                    $display("WRONG Line No 19-9");
                    $finish;
                end
                $display("-------------------------------------------");
            mode = 1'b0;
            opCode = 3'b101;
            value = 4'b0001;
            #6;
                $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
                if(cacheFull == 0 && invalidOp == 0 && overflow == 0) $display("Line No 19-10 - Correct!");
                else begin
                    $display("WRONG Line No 19-10");
                    $finish;
                end
                $display("-------------------------------------------");
            mode = 1'b0;
            opCode = 3'b101;
            value = 4'b0001;
            #6;
                $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
                if(cacheFull == 0 && invalidOp == 0 && overflow == 0) $display("Line No 19-11 - Correct!");
                else begin
                    $display("WRONG Line No 19-11");
                    $finish;
                end
                $display("-------------------------------------------");
            mode = 1'b0;
            opCode = 3'b101;
            value = 4'b0001;
            #6;
                $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
                if(cacheFull == 0 && invalidOp == 0 && overflow == 0) $display("Line No 19-12 - Correct!");
                else begin
                    $display("WRONG Line No 19-12");
                    $finish;
                end
                $display("-------------------------------------------");
            mode = 1'b0;
            opCode = 3'b101;
            value = 4'b0001;
            #6;
                $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
                if(cacheFull == 0 && invalidOp == 0 && overflow == 0) $display("Line No 19-13 - Correct!");
                else begin
                    $display("WRONG Line No 19-13");
                    $finish;
                end
                $display("-------------------------------------------");
            mode = 1'b0;
            opCode = 3'b101;
            value = 4'b0001;
            #6;
                $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
                if(cacheFull == 0 && invalidOp == 0 && overflow == 0) $display("Line No 19-14 - Correct!");
                else begin
                    $display("WRONG Line No 19-14");
                    $finish;
                end
                $display("-------------------------------------------");
            mode = 1'b0;
            opCode = 3'b101;
            value = 4'b0001;
            #6;
                $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
                if(cacheFull == 0 && invalidOp == 0 && overflow == 0) $display("Line No 19-15 - Correct!");
                else begin
                    $display("WRONG Line No 19-15");
                    $finish;
                end
                $display("-------------------------------------------");
            mode = 1'b0;
            opCode = 3'b101;
            value = 4'b0001;
            #6;
                $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
                if(cacheFull == 0 && invalidOp == 0 && overflow == 0) $display("Line No 19-16 - Correct!");
                else begin
                    $display("WRONG Line No 19-16");
                    $finish;
                end
                $display("-------------------------------------------");
            mode = 1'b0;
            opCode = 3'b101;
            value = 4'b0001;
            #6;
                $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
                if(cacheFull == 0 && invalidOp == 0 && overflow == 0) $display("Line No 19-17 - Correct!");
                else begin
                    $display("WRONG Line No 19-17");
                    $finish;
                end
                $display("-------------------------------------------");
            mode = 1'b0;
            opCode = 3'b101;
            value = 4'b0001;
            #6;
                $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
                if(cacheFull == 0 && invalidOp == 0 && overflow == 0) $display("Line No 19-18 - Correct!");
                else begin
                    $display("WRONG Line No 19-18");
                    $finish;
                end
                $display("-------------------------------------------");
            mode = 1'b0;
            opCode = 3'b101;
            value = 4'b0001;
            #6;
                $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
                if(cacheFull == 0 && invalidOp == 0 && overflow == 0) $display("Line No 19-19 - Correct!");
                else begin
                    $display("WRONG Line No 19-19");
                    $finish;
                end
                $display("-------------------------------------------");
            mode = 1'b0;
            opCode = 3'b101;
            value = 4'b0001;
            #6;
                $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
                if(cacheFull == 0 && invalidOp == 0 && overflow == 0) $display("Line No 19-20 - Correct!");
                else begin
                    $display("WRONG Line No 19-20");
                    $finish;
                end
                $display("-------------------------------------------");
            mode = 1'b0;
            opCode = 3'b101;
            value = 4'b0001;
            #6;
                $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
                if(cacheFull == 0 && invalidOp == 0 && overflow == 0) $display("Line No 19-21 - Correct!");
                else begin
                    $display("WRONG Line No 19-21");
                    $finish;
                end
                $display("-------------------------------------------");
            mode = 1'b0;
            opCode = 3'b101;
            value = 4'b0001;
            #6;
                $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
                if(cacheFull == 0 && invalidOp == 0 && overflow == 0) $display("Line No 19-22 - Correct!");
                else begin
                    $display("WRONG Line No 19-22");
                    $finish;
                end
                $display("-------------------------------------------");
            mode = 1'b0;
            opCode = 3'b101;
            value = 4'b0001;
            #6;
                $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
                if(cacheFull == 0 && invalidOp == 0 && overflow == 0) $display("Line No 19-23 - Correct!");
                else begin
                    $display("WRONG Line No 19-23");
                    $finish;
                end
                $display("-------------------------------------------");
            mode = 1'b0;
            opCode = 3'b101;
            value = 4'b0001;
            #6;
                $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
                if(cacheFull == 0 && invalidOp == 0 && overflow == 0) $display("Line No 20 - Correct!");
                else begin
                    $display("WRONG Line No 20");
                    $finish;
                end
                $display("-------------------------------------------");
            mode = 1'b0;
            opCode = 3'b101;
            value = 4'b0001;
            #6;
                $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
                if(cacheFull == 0 && invalidOp == 0 && overflow == 0) $display("Line No 21 - Correct!");
                else begin
                    $display("WRONG Line No 21");
                    $finish;
                end
                $display("-------------------------------------------");
            mode = 1'b0;
            opCode = 3'b101;
            value = 4'b0001;
            #6;
                $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
                if(cacheFull == 1 && invalidOp == 0 && overflow == 0) $display("Line No 22 - Correct!");
                else begin
                    $display("WRONG Line No 22");
                    $finish;
                end
                $display("-------------------------------------------");
            mode = 1'b1;
            opCode = 3'b111;
            value = 4'b0001;
            #6;
                $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
                if(cacheFull == 1 && invalidOp == 0 && overflow == 0 && result == 539) $display("Line No (Xtra for Brev) - Correct!");
                else begin
                    $display("WRONG Line No (Xtra for Brev)");
                    $finish;
                end
                $display("-------------------------------------------");
            mode = 1'b1;
            opCode = 3'b101;
            value = 4'b0001;
            #6;
                $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
                if(cacheFull == 1 && invalidOp == 0 && overflow == 0 && result == 5) $display("Line No (Xtra for Brev) - Correct!");
                else begin
                    $display("WRONG Line No (Xtra for Brev)");
                    $finish;
                end
                $display("-------------------------------------------");
            mode = 1'b1;
            opCode = 3'b101;
            value = 4'b0001;
            #6;
                $display("result: %b / %d, cacheFull: %b, invalidOp: %b, overflow %b",result,result,cacheFull,invalidOp,overflow);
                if(cacheFull == 1 && invalidOp == 0 && overflow == 0 && result == 640) $display("Line No (Xtra for Brev) - Correct!");
                else begin
                    $display("WRONG Line No (Xtra for Brev)");
                    $finish;
                end
                $display("-------------------------------------------");
            mode = 1'b1;
            opCode = 3'b101;
            value = 4'b0001;
    $finish;
    end
endmodule