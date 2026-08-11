`timescale 1ns/1ps

module half_adder_tb;

    reg A;
    reg B;

    wire SUM;
    wire CARRY;

    // Instantiate Half Adder
    half_adder DUT (
        .A(A),
        .B(B),
        .SUM(SUM),
        .CARRY(CARRY)
    );

    initial begin

        // Create waveform file
        $dumpfile("half_adder.vcd");
        $dumpvars(0, half_adder_tb);

        // Test 00
        A = 1'b0;
        B = 1'b0;
        #10;

        // Test 01
        A = 1'b0;
        B = 1'b1;
        #10;

        // Test 10
        A = 1'b1;
        B = 1'b0;
        #10;

        // Test 11
        A = 1'b1;
        B = 1'b1;
        #10;

        $finish;
    end

    // Display results
    initial begin
        $monitor(
            "Time=%0t | A=%b | B=%b | SUM=%b | CARRY=%b",
            $time, A, B, SUM, CARRY
        );
    end

endmodule