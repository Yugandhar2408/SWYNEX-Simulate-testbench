module tb_digital_controller;

    reg reset, enable, input_a, input_b;
    wire out;
    reg expected;
    integer i;
    integer pass_count;

    digital_controller dut (
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .out(out)
    );

    initial begin
        pass_count = 0;
        $display("case_id reset enable a b | expected observed | status");
        $display("-------------------------------------------------------");

        for (i = 0; i < 16; i = i + 1) begin
            {reset, enable, input_a, input_b} = i[3:0];
            expected = (~reset) & enable & input_a & input_b;
            #5;
            if (out === expected) begin
                pass_count = pass_count + 1;
                $display("T%02d       %b      %b    %b %b |    %b        %b     | PASS",
                         i + 1, reset, enable, input_a, input_b, expected, out);
            end else begin
                $display("T%02d       %b      %b    %b %b |    %b        %b     | FAIL",
                         i + 1, reset, enable, input_a, input_b, expected, out);
            end
        end

        $display("-------------------------------------------------------");
        $display("Truth Table Summary: %0d / 16 PASS", pass_count);

        reset = 0; enable = 1; input_a = 1'bx; input_b = 1;
        #5;
        $display("MISS      %b      %b    %b %b |    x        %b     | %s",
                 reset, enable, input_a, input_b, out, (out === 1'bx) ? "PASS" : "FAIL");

        $finish;
    end

endmodule