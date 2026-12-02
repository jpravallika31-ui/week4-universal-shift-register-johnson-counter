<CodeBlock language="verilog" editable>
`timescale 1ns/1ps

module tb_week4;

reg clk;
    reg rst_n;

reg [1:0] sel;
    reg [3:0] parallel_in;

wire [3:0] usr_q;
    wire [3:0] johnson_q;

    integer errors;

universal_shift_register USR (
        .clk(clk),
        .rst_n(rst_n),
        .sel(sel),
        .parallel_in(parallel_in),
        .q(usr_q)
    );

johnson_counter JC (
        .clk(clk),
        .rst_n(rst_n),
        .q(johnson_q)
    );

    always #5 clk = ~clk;

initial begin
        clk = 0;
        rst_n = 1;
        sel = 2'b00;
        parallel_in = 4'b0000;
        errors = 0;

$dumpfile("week4.vcd");
        $dumpvars(0, tb_week4);

// Reset
        #2 rst_n = 0;
        #2;

if (usr_q !== 4'b0000 || johnson_q !== 4'b0000)
            errors = errors + 1;

        #2 rst_n = 1;

// Parallel Load
        @(negedge clk);
        sel = 2'b11;
        parallel_in = 4'b1010;

@(posedge clk);
        #1;
        if (usr_q !== 4'b1010)
            errors = errors + 1;

// Hold
        @(negedge clk);
        sel = 2'b00;

@(posedge clk);
        #1;
        if (usr_q !== 4'b1010)
            errors = errors + 1;

// Shift Right
        @(negedge clk);
        sel = 2'b01;

@(posedge clk);
        #1;
        if (usr_q !== 4'b0101)
            errors = errors + 1;

// Shift Left
        @(negedge clk);
        sel = 2'b10;

@(posedge clk);
        #1;
        if (usr_q !== 4'b1010)
            errors = errors + 1;

// Reset Johnson counter
        @(negedge clk);
        rst_n = 0;
        #1;
        rst_n = 1;

// Johnson sequence verification
        @(posedge clk);
        #1;
        if (johnson_q !== 4'b0001)
            errors = errors + 1;

@(posedge clk);
        #1;
        if (johnson_q !== 4'b0011)
            errors = errors + 1;

@(posedge clk);
        #1;
        if (johnson_q !== 4'b0111)
            errors = errors + 1;

@(posedge clk);
        #1;
        if (johnson_q !== 4'b1111)
            errors = errors + 1;

@(posedge clk);
        #1;
        if (johnson_q !== 4'b1110)
            errors = errors + 1;

@(posedge clk);
        #1;
        if (johnson_q !== 4'b1100)
            errors = errors + 1;

@(posedge clk);
        #1;
        if (johnson_q !== 4'b1000)
            errors = errors + 1;

@(posedge clk);
        #1;
        if (johnson_q !== 4'b0000)
            errors = errors + 1;

if (errors == 0)
            $display("ALL TESTS PASSED!");
        else
            $display("TESTS FAILED: %0d errors", errors);
#10;
        $finish;
    end

endmodule
