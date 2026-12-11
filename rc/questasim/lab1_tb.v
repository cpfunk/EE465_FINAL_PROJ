`timescale 1ns/1ns

module lab1_tb;

    reg clk;
    reg i_rst_n;
    reg i_sel;
    reg[7:0] i_a0;
    reg[7:0] i_a1;
    reg[7:0] i_b0;
    reg[7:0] i_b1;
    wire[16:0] o_result;
    wire[16:0] result_0;
    wire[16:0] result_1;
    
    ALT_MULTADD dut(
        .clk(clk),
        .i_rst_n(i_rst_n),
        .i_sel(i_sel),
        .i_a0(i_a0),
        .i_a1(i_a1),
        .i_b0(i_b0),
        .i_b1(i_b1),
        .o_result(o_result)
    );
    assign result_0 = i_a0*i_b0+i_a1*i_b1 + i_a0* i_a1* i_b0*i_b1;
    assign result_1 = i_a0*i_b0+i_a1*i_b1;
    
    initial begin
        $timeformat(-9, 2, " ns", 10);
    
        $monitor ("%t: i_sel == %d, then o_result = %d", $time, i_sel, (i_sel) ? result_1 : result_0);

        clk = 0;
        i_rst_n = 0;
        i_sel = 0;
        i_a0 = 0;
        i_a1 = 0;
        i_b0 = 0;
        i_b1 = 0;

        $display("%t: iRST_N = %d, iSEL = %d, i_a0 = %d", $time, i_rst_n, i_sel, i_a0);
        
        #45
        i_rst_n = 1;
        
        $display("%t: iRST_N = %d, iSEL = %d, i_a0 = %d", $time, i_rst_n, i_sel, i_a0);

        #20
        i_a0 = 0;
        i_a1 = 0;
        i_b0 = 0;
        i_b1 = 4;
        $display ("case 1");
        
        #20
        i_a0 = 0;
        i_a1 = 0;
        i_b0 = 1;
        i_b1 = 4;
        $display ("case 2");
        
        #20
        i_a0 = 0;
        i_a1 = 8;
        i_b0 = 1;
        i_b1 = 4;
        $display ("case 3");
        
        #20
        i_a0 = 7;
        i_a1 = 8;
        i_b0 = 1;
        i_b1 = 4;
        $display ("case 4");
        $display("%t: iRST_N = %d, iSEL = %d, i_a0 = %d", $time, i_rst_n, i_sel, i_a0);
        
        #20
        
        i_a0 = 7;
        i_a1 = 8;
        i_b0 = 1;
        i_b1 = 4;

        #20
        i_sel = 1;
        
        i_a0 = 7;
        i_a1 = 8;
        i_b0 = 1;
        i_b1 = 4;
        $display ("case 5");
        $display("%t: iRST_N = %d, iSEL = %d, i_a0 = %d", $time, i_rst_n, i_sel, i_a0);

        #20
        i_a0 = 0;
        i_a1 = 8;
        i_b0 = 1;
        i_b1 = 4;
        $display ("case 6");
        $display("%t: iRST_N = %d, iSEL = %d, i_a0 = %d", $time, i_rst_n, i_sel, i_a0);

        #20
        i_a0 = 0;
        i_a1 = 0;
        i_b0 = 1;
        i_b1 = 4;
        $display ("case 7");
        
        #20
        i_a0 = 0;
        i_a1 = 0;
        i_b0 = 0;
        i_b1 = 4;
        $display ("case 8");

        #20
        i_a0 = 0;
        i_a1 = 0;
        i_b0 = 0;
        i_b1 = 0;
        $display ("case 9");
        
        #20
        $finish;
    end
    
    always #10 clk <= ~clk;
    
endmodule
