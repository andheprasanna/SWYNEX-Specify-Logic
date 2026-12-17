`timescale 1ns/1ps
module digital_controller_tb;
    reg clk, reset, enable, input_a, input_b;
    wire output_y;

    digital_controller dut (
        .clk(clk), .reset(reset), .enable(enable),
        .input_a(input_a), .input_b(input_b), .output_y(output_y)
    );

    always #5 clk = ~clk;

    task apply_and_check;
        input r, e, a, b, expected;
        begin
            reset = r; enable = e; input_a = a; input_b = b;
            @(posedge clk); #1;
            $display("reset=%b enable=%b A=%b B=%b | expected=%b observed=%b",
                     r, e, a, b, expected, output_y);
            if (output_y !== expected) begin
                $display("FAIL");
                $stop;
            end
        end
    endtask

    initial begin
        clk=0; reset=0; enable=0; input_a=0; input_b=0;
        apply_and_check(0,0,0,0,0);
        apply_and_check(0,1,1,1,1);
        apply_and_check(1,1,1,1,0);
        apply_and_check(0,1,1,0,0);
        $display("All RTL testbench checks passed.");
        $finish;
    end
endmodule
