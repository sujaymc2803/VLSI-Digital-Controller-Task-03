`timescale 1ns/1ps
module tb_digital_controller;
    logic reset, enable, input_a, input_b;
    logic output_y;
    integer pass_count = 0;
    integer fail_count = 0;

    digital_controller dut (
        .reset(reset), .enable(enable),
        .input_a(input_a), .input_b(input_b),
        .output_y(output_y)
    );

    task automatic run_case(
        input string test_id,
        input logic r, input logic en,
        input logic a, input logic b,
        input logic expected
    );
        begin
            reset = r; enable = en; input_a = a; input_b = b;
            #10;
            if (output_y === expected) begin
                $display("%s | expected=%b observed=%b | PASS", test_id, expected, output_y);
                pass_count++;
            end else begin
                $display("%s | expected=%b observed=%b | FAIL", test_id, expected, output_y);
                fail_count++;
            end
        end
    endtask

    initial begin
        $display("SWYNEX TASK 03 - DIGITAL CONTROLLER TESTBENCH");
        $display("ID | expected | observed | result");
        run_case("T01", 1'b0, 1'b0, 1'b0, 1'b0, 1'b0);
        run_case("T02", 1'b0, 1'b0, 1'b0, 1'b1, 1'b0);
        run_case("T03", 1'b0, 1'b0, 1'b1, 1'b0, 1'b0);
        run_case("T04", 1'b0, 1'b0, 1'b1, 1'b1, 1'b0);
        run_case("T05", 1'b0, 1'b1, 1'b0, 1'b0, 1'b0);
        run_case("T06", 1'b0, 1'b1, 1'b0, 1'b1, 1'b0);
        run_case("T07", 1'b0, 1'b1, 1'b1, 1'b0, 1'b0);
        run_case("T08", 1'b0, 1'b1, 1'b1, 1'b1, 1'b1);
        run_case("T09", 1'b1, 1'b0, 1'b0, 1'b0, 1'b0);
        run_case("T10", 1'b1, 1'b0, 1'b0, 1'b1, 1'b0);
        run_case("T11", 1'b1, 1'b0, 1'b1, 1'b0, 1'b0);
        run_case("T12", 1'b1, 1'b0, 1'b1, 1'b1, 1'b0);
        run_case("T13", 1'b1, 1'b1, 1'b0, 1'b0, 1'b0);
        run_case("T14", 1'b1, 1'b1, 1'b0, 1'b1, 1'b0);
        run_case("T15", 1'b1, 1'b1, 1'b1, 1'b0, 1'b0);
        run_case("T16", 1'b1, 1'b1, 1'b1, 1'b1, 1'b0);
        // Additional robustness checks corresponding to validation template:
        // Missing/empty input is represented by an unknown (X) input bit.
        run_case("V02_missing_input", 1'b0, 1'b1, 1'b1, 1'bx, 1'b0);
        // Constraint violation / invalid signal state is represented by Z.
        run_case("V03_invalid_state", 1'b0, 1'bz, 1'b1, 1'b1, 1'b0);

        $display("SUMMARY | passed=%0d failed=%0d", pass_count, fail_count);
        if (fail_count == 0) $display("OVERALL: PASS");
        else $display("OVERALL: FAIL");
        $finish;
    end
endmodule
