// Reusable unsigned modulo-N counter.
// Synchronous active-low reset; count wraps at MODULUS - 1.
module mod_n_counter #(
    parameter integer MODULUS = 10,
    parameter integer WIDTH = (MODULUS <= 1) ? 1 : $clog2(MODULUS)
) (
    input  logic                 clk,
    input  logic                 rst_n,
    input  logic                 enable,
    output logic [WIDTH-1:0]     count,
    output logic                 carry
);
    initial begin
        if (MODULUS < 1) $error("MODULUS must be >= 1");
        if (WIDTH < ((MODULUS <= 1) ? 1 : $clog2(MODULUS)))
            $error("WIDTH is too small for MODULUS");
    end

    always_ff @(posedge clk) begin
        if (!rst_n) begin
            count <= '0;
            carry <= 1'b0;
        end else begin
            carry <= 1'b0;
            if (enable) begin
                if (count == MODULUS - 1) begin
                    count <= '0;
                    carry <= 1'b1;
                end else begin
                    count <= count + 1'b1;
                end
            end
        end
    end
endmodule
