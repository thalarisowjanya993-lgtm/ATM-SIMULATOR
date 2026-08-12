`timescale 1ns/1ps

module atm_simulator_tb;

    reg        clk;
    reg        reset;

    reg        card_inserted;
    reg [3:0]  pin;
    reg        pin_enter;

    reg        balance_request;
    reg        withdraw_request;
    reg        deposit_request;

    reg [15:0] transaction_amount;

    wire       pin_valid;
    wire       transaction_done;
    wire       insufficient_funds;

    wire [15:0] balance;
    wire [2:0]  state;

    // -----------------------------------------
    // Instantiate DUT
    // -----------------------------------------
    atm_simulator uut (

        .clk                 (clk),
        .reset               (reset),

        .card_inserted       (card_inserted),
        .pin                 (pin),
        .pin_enter           (pin_enter),

        .balance_request     (balance_request),
        .withdraw_request    (withdraw_request),
        .deposit_request     (deposit_request),

        .transaction_amount  (transaction_amount),

        .pin_valid           (pin_valid),
        .transaction_done    (transaction_done),
        .insufficient_funds  (insufficient_funds),

        .balance             (balance),
        .state               (state)
    );

    // -----------------------------------------
    // Clock generation
    // -----------------------------------------
    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end

    // -----------------------------------------
    // VCD waveform
    // -----------------------------------------
    initial begin
        $dumpfile("atm_simulator.vcd");
        $dumpvars(0, atm_simulator_tb);
    end

    // -----------------------------------------
    // Test sequence
    // -----------------------------------------
    initial begin

        $display("==========================================");
        $display("          ATM SIMULATOR TESTBENCH         ");
        $display("==========================================");

        // Initial conditions
        reset              = 1'b1;
        card_inserted      = 1'b0;
        pin                = 4'd0;
        pin_enter          = 1'b0;

        balance_request    = 1'b0;
        withdraw_request   = 1'b0;
        deposit_request    = 1'b0;
        transaction_amount = 16'd0;

        // Reset
        #20;
        reset = 1'b0;

        // -----------------------------------------
        // Test 1: Insert card
        // -----------------------------------------
        $display("TEST 1: Card insertion");

        card_inserted = 1'b1;
        #10;
        card_inserted = 1'b0;

        // -----------------------------------------
        // Test 2: Enter incorrect PIN
        // -----------------------------------------
        $display("TEST 2: Incorrect PIN");

        pin = 4'b0011;
        pin_enter = 1'b1;
        #10;
        pin_enter = 1'b0;

        #20;

        // -----------------------------------------
        // Test 3: Insert card again
        // -----------------------------------------
        $display("TEST 3: Insert card again");

        card_inserted = 1'b1;
        #10;
        card_inserted = 1'b0;

        // -----------------------------------------
        // Test 4: Correct PIN
        // -----------------------------------------
        $display("TEST 4: Correct PIN");

        pin = 4'b1010;
        pin_enter = 1'b1;
        #10;
        pin_enter = 1'b0;

        #20;

        // -----------------------------------------
        // Test 5: Balance inquiry
        // -----------------------------------------
        $display("TEST 5: Balance inquiry");

        balance_request = 1'b1;
        #10;
        balance_request = 1'b0;

        #20;

        $display("Current Balance = %d", balance);

        // -----------------------------------------
        // Test 6: Withdraw 200
        // -----------------------------------------
        $display("TEST 6: Withdraw 200");

        transaction_amount = 16'd200;
        withdraw_request   = 1'b1;

        #10;

        withdraw_request = 1'b0;

        #20;

        $display("Balance after withdrawal = %d", balance);

        // -----------------------------------------
        // Test 7: Withdraw too much
        // -----------------------------------------
        $display("TEST 7: Insufficient funds");

        transaction_amount = 16'd2000;
        withdraw_request   = 1'b1;

        #10;

        withdraw_request = 1'b0;

        #20;

        if (insufficient_funds)
            $display("Insufficient funds detected");

        // -----------------------------------------
        // Test 8: Deposit 500
        // -----------------------------------------
        $display("TEST 8: Deposit 500");

        transaction_amount = 16'd500;
        deposit_request    = 1'b1;

        #10;

        deposit_request = 1'b0;

        #20;

        $display("Balance after deposit = %d", balance);

        // -----------------------------------------
        // Final balance
        // -----------------------------------------
        $display("------------------------------------------");
        $display("Final Account Balance = %d", balance);
        $display("------------------------------------------");

        #20;

        $display("==========================================");
        $display("          SIMULATION COMPLETED            ");
        $display("==========================================");

        $finish;

    end

    // -----------------------------------------
    // Monitor
    // -----------------------------------------
    initial begin

        $monitor(
            "Time=%0t | State=%d | Card=%b | PIN=%b | Balance=%d | Amount=%d | PIN_OK=%b | Done=%b | Insufficient=%b",
            $time,
            state,
            card_inserted,
            pin,
            balance,
            transaction_amount,
            pin_valid,
            transaction_done,
            insufficient_funds
        );

    end

endmodule