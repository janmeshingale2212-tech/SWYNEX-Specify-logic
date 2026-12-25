`timescale 1ns/1ns
module tb_controller;
    reg clk = 0, reset, enable, a, b, expected;
    wire out;
    reg [8*100:1] line;
    reg [8*3:1] id;
    integer fd, n, r, e, x, y, z, total = 0, errors = 0;

    controller dut (.clk(clk), .reset(reset), .enable(enable),
                    .input_a(a), .input_b(b), .out(out));
    always #5 clk = ~clk;

    initial begin
        $dumpfile("waves.vcd");
        $dumpvars(0, tb_controller);
        fd = $fopen("data/practice-data.csv", "r");
        if (fd == 0) begin $display("Cannot open data file"); $finish; end
        n = $fgets(line, fd);   // skip header
        while ($fgets(line, fd)) begin
            n = $sscanf(line, "%3s,%d,%d,%d,%d,%d", id, r, e, x, y, z);
            if (n == 6) begin
                @(negedge clk);
                reset = r; enable = e; a = x; b = y; expected = z;
                @(posedge clk); #1;
                total = total + 1;
                if (out !== expected) errors = errors + 1;
                $display("%0s reset=%b enable=%b a=%b b=%b expected=%b observed=%b %0s",
                    id, reset, enable, a, b, expected, out, out === expected ? "PASS" : "FAIL");
            end
        end
        $display("Total=%0d Errors=%0d", total, errors);
        $finish;
    end
endmodule
