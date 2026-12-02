
`timescale 1ns/1ps

module universal_shift_register (
    input wire clk,
    input wire rst_n,
    input wire [1:0] sel,
    input wire [3:0] parallel_in,
    output reg [3:0] q
);

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            q <= 4'b0000;
        else begin
            case (sel)
                2'b00: q <= q;
                2'b01: q <= {1'b0, q[3:1]};
                2'b10: q <= {q[2:0], 1'b0};
                2'b11: q <= parallel_in;
                default: q <= q;
            endcase
        end
    end

endmodule


module johnson_counter (
    input wire clk,
    input wire rst_n,
    output reg [3:0] q
);

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            q <= 4'b0000;
        else
            q <= {q[2:0], ~q[3]};
    end

endmodule
