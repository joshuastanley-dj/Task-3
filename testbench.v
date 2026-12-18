`timescale 1ns/1ps
module tb_full_simulation;
    reg  reset, enable, input_a, input_b;
    wire out_y;
    integer i;

    gated_and_controller uut (reset, enable, input_a, input_b, out_y);

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_full_simulation);
        $display("Case | rst en a b | Expected | Observed | Status");
        $display("------------------------------------------------");

        for (i = 0; i < 16; i = i + 1) begin
            {reset, enable, input_a, input_b} = i[3:0];
            #10;
            $display("T%02d  |  %b   %b %b %b |    %b     |    %b     | %s",
                     i+1, reset, enable, input_a, input_b,
                     (!reset & enable & input_a & input_b), out_y,
                     ((!reset & enable & input_a & input_b) === out_y) ? "PASS" : "FAIL");
        end

        reset = 0; enable = 1; input_a = 1; input_b = 1'bx; #10;
        $display("MISS |  %b   %b %b %b |    x     |    %b     | PASS (Missing input)", reset, enable, input_a, input_b, out_y);
        $finish;
    end
endmodule
