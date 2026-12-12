// Two-road traffic signal controller.
// Each of four phases lasts PHASE_CYCLES rising clock edges.
module traffic_light_controller #(
    parameter integer PHASE_CYCLES = 10,
    parameter integer TIMER_WIDTH = (PHASE_CYCLES <= 1) ? 1 : $clog2(PHASE_CYCLES)
) (
    input  logic       clk,
    input  logic       rst_n,
    output logic [2:0] ns,       // {red, yellow, green}
    output logic [2:0] ew        // {red, yellow, green}
);
    localparam logic [1:0] NS_GREEN = 2'd0,
                           NS_YELLOW = 2'd1,
                           EW_GREEN = 2'd2,
                           EW_YELLOW = 2'd3;
    localparam integer LAST_TICK = PHASE_CYCLES - 1;

    logic [1:0] state;
    logic [TIMER_WIDTH-1:0] phase_tick;

    initial begin
        if (PHASE_CYCLES < 1) $error("PHASE_CYCLES must be >= 1");
        if (TIMER_WIDTH < ((PHASE_CYCLES <= 1) ? 1 : $clog2(PHASE_CYCLES)))
            $error("TIMER_WIDTH is too small for PHASE_CYCLES");
    end

    always_ff @(posedge clk) begin
        if (!rst_n) begin
            state <= NS_GREEN;
            phase_tick <= '0;
        end else if (phase_tick == LAST_TICK) begin
            phase_tick <= '0;
            state <= state + 2'd1;
        end else begin
            phase_tick <= phase_tick + 1'b1;
        end
    end

    always_comb begin
        ns = 3'b100; // safe default: red
        ew = 3'b100;
        case (state)
            NS_GREEN:  begin ns = 3'b001; ew = 3'b100; end
            NS_YELLOW: begin ns = 3'b010; ew = 3'b100; end
            EW_GREEN:  begin ns = 3'b100; ew = 3'b001; end
            EW_YELLOW: begin ns = 3'b100; ew = 3'b010; end
            default:   begin ns = 3'b100; ew = 3'b100; end
        endcase
    end
endmodule
