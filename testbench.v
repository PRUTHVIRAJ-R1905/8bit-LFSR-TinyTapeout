
`timescale 1ns/1ps

module tb_lfsr;

    // ---------------------------------------
    // 1. Testbench signals
    // ---------------------------------------

    reg clk;
    reg rst_n;
    reg ena;

    reg [7:0] ui_in;
    reg [7:0] uio_in;

    wire [7:0] uo_out;
    wire [7:0] uio_out;
    wire [7:0] uio_oe;

    integer i;
    reg [7:0] expected;
    reg [7:0] held_value;

    // ---------------------------------------
    // 2. DUT instantiation
    // ---------------------------------------

    tt_um_seeded_prng dut (
        .ui_in(ui_in),
        .uo_out(uo_out),
        .uio_in(uio_in),
        .uio_out(uio_out),
        .uio_oe(uio_oe),
        .ena(ena),
        .clk(clk),
        .rst_n(rst_n)
    );

    // ---------------------------------------
    // 3. Clock generation
    // ---------------------------------------

    always #5 clk = ~clk;

    // ---------------------------------------
    // 4. Expected LFSR calculation
    // ---------------------------------------

    function [7:0] next_lfsr;
        input [7:0] state;
        reg feedback;
        begin
            feedback = state[0] ^
                       state[2] ^
                       state[3] ^
                       state[4];

            next_lfsr = {feedback, state[7:1]};
        end
    endfunction

    // ---------------------------------------
    // 5. Clock step task
    // ---------------------------------------

    task clock_step;
        begin
            @(posedge clk);
            #1;
        end
    endtask

    // ---------------------------------------
    // 6. Main verification
    // ---------------------------------------

    initial begin

        clk = 0;
        rst_n = 0;
        ena = 1;

        ui_in = 8'h00;
        uio_in = 8'h00;

        $dumpfile("lfsr.vcd");
        $dumpvars(0, tb_lfsr);

        $display("--------------------------------");
        $display("   8-BIT LFSR VERIFICATION");
        $display("--------------------------------");

        // TEST 1: RESET

        #2;

        if (uo_out !== 8'hA7)
            $fatal(1, "FAIL: Reset seed incorrect");

        if (uio_out[7] !== 1'b0)
            $fatal(1, "FAIL: Reset seed source incorrect");

        $display("PASS: Reset and default seed");

        @(negedge clk);
        rst_n = 1;

        // TEST 2: RUN ENABLE

        uio_in = 8'h02;
        expected = 8'hA7;

        for (i = 0; i < 255; i = i + 1) begin

            expected = next_lfsr(expected);

            clock_step();

            if (uo_out !== expected)
                $fatal(1,
                    "FAIL: LFSR mismatch at cycle %0d",
                    i + 1);

        end

        if (uo_out !== 8'hA7)
            $fatal(1, "FAIL: 255-state sequence did not repeat");

        $display("PASS: All 255 LFSR states verified");

        // TEST 3: RUN DISABLED / HOLD

        @(negedge clk);
        uio_in = 8'h00;

        held_value = uo_out;

        repeat (3) begin

            clock_step();

            if (uo_out !== held_value)
                $fatal(1, "FAIL: LFSR changed when RUN=0");

        end

        $display("PASS: RUN disabled / HOLD");

        // TEST 4: UPDATED SEED LOADING

        @(negedge clk);
        ui_in = 8'h3C;
        uio_in = 8'h01;

        clock_step();

        @(negedge clk);
        ui_in = 8'h00;
        uio_in = 8'h08;

        clock_step();

        if (uo_out !== 8'h3C)
            $fatal(1, "FAIL: Manual reseed incorrect");

        if (uio_out[7] !== 1'b1)
            $fatal(1, "FAIL: Seed source flag incorrect");

        $display("PASS: Updated seed loading and manual reseed");

        // TEST 5: ZERO SEED PROTECTION

        @(negedge clk);
        ui_in = 8'h00;
        uio_in = 8'h01;

        clock_step();

        @(negedge clk);
        uio_in = 8'h08;

        clock_step();

        if (uo_out !== 8'hA7)
            $fatal(1, "FAIL: Zero seed protection");

        $display("PASS: Zero seed protection");

        // TEST 6: AUTOMATIC RESEEDING

        // Load updated seed = 5C

        @(negedge clk);
        ui_in = 8'h5C;
        uio_in = 8'h01;

        clock_step();

        // Apply updated seed manually

        @(negedge clk);
        uio_in = 8'h08;

        clock_step();

        if (uo_out !== 8'h5C)
            $fatal(1, "FAIL: Initial automatic reseed setup");

        // RUN = 1, AUTO = 1, N_SEL = 0
        // Expected interval = 16 generations

        @(negedge clk);
        uio_in = 8'h06;

        expected = 8'h5C;

        for (i = 0; i < 16; i = i + 1) begin

            expected = next_lfsr(expected);

            clock_step();

            if (uo_out !== expected)
                $fatal(1,
                    "FAIL: Auto-reseed sequence at cycle %0d",
                    i + 1);

        end

        // Next clock should trigger reseeding

        clock_step();

        if (uo_out !== 8'h5C)
            $fatal(1, "FAIL: Automatic reseeding interval");

        $display("PASS: Automatic reseeding after 16 generations");

        // TEST 7: OUTPUT ENABLE

        if (uio_oe !== 8'h80)
            $fatal(1, "FAIL: Output enable configuration");

        $display("PASS: Tiny Tapeout output enable");

        // ---------------------------------------
        // FINAL RESULT
        // ---------------------------------------

        $display("--------------------------------");
        $display(" ALL TESTS PASSED SUCCESSFULLY");
        $display("--------------------------------");

        $finish;

    end

endmodule
