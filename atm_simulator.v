`timescale 1ns/1ps

module atm_simulator (
    input  wire        clk,
    input  wire        reset,

    // Card and PIN
    input  wire        card_inserted,
    input  wire [3:0]  pin,
    input  wire        pin_enter,

    // Transaction controls
    input  wire        balance_request,
    input  wire        withdraw_request,
    input  wire        deposit_request,
    input  wire [15:0] transaction_amount,

    // Outputs
    output reg         pin_valid,
    output reg         transaction_done,
    output reg         insufficient_funds,
    output reg [15:0]  balance,

    // ATM status
    output reg [2:0]   state
);

    // -----------------------------------------
    // State definitions
    // -----------------------------------------
    localparam IDLE      = 3'd0;
    localparam PIN_CHECK = 3'd1;
    localparam MENU      = 3'd2;
    localparam BALANCE   = 3'd3;
    localparam WITHDRAW  = 3'd4;
    localparam DEPOSIT   = 3'd5;

    // Correct PIN
    localparam [3:0] CORRECT_PIN = 4'b1010;

    // Initial account balance
    localparam [15:0] INITIAL_BALANCE = 16'd1000;

    // -----------------------------------------
    // FSM
    // -----------------------------------------
    always @(posedge clk or posedge reset) begin

        if (reset) begin

            state              <= IDLE;
            balance            <= INITIAL_BALANCE;
            pin_valid          <= 1'b0;
            transaction_done   <= 1'b0;
            insufficient_funds <= 1'b0;

        end

        else begin

            // Default status outputs
            transaction_done   <= 1'b0;
            insufficient_funds <= 1'b0;

            case (state)

                // ---------------------------------
                // IDLE
                // ---------------------------------
                IDLE: begin

                    pin_valid <= 1'b0;

                    if (card_inserted)
                        state <= PIN_CHECK;

                end

                // ---------------------------------
                // PIN CHECK
                // ---------------------------------
                PIN_CHECK: begin

                    if (pin_enter) begin

                        if (pin == CORRECT_PIN) begin
                            pin_valid <= 1'b1;
                            state     <= MENU;
                        end

                        else begin
                            pin_valid <= 1'b0;
                            state     <= IDLE;
                        end

                    end

                end

                // ---------------------------------
                // MAIN MENU
                // ---------------------------------
                MENU: begin

                    if (balance_request)
                        state <= BALANCE;

                    else if (withdraw_request)
                        state <= WITHDRAW;

                    else if (deposit_request)
                        state <= DEPOSIT;

                end

                // ---------------------------------
                // BALANCE INQUIRY
                // ---------------------------------
                BALANCE: begin

                    transaction_done <= 1'b1;
                    state            <= MENU;

                end

                // ---------------------------------
                // WITHDRAW
                // ---------------------------------
                WITHDRAW: begin

                    if (transaction_amount <= balance) begin

                        balance          <= balance - transaction_amount;
                        transaction_done <= 1'b1;

                    end

                    else begin

                        insufficient_funds <= 1'b1;

                    end

                    state <= MENU;

                end

                // ---------------------------------
                // DEPOSIT
                // ---------------------------------
                DEPOSIT: begin

                    balance          <= balance + transaction_amount;
                    transaction_done <= 1'b1;

                    state <= MENU;

                end

                default: begin
                    state <= IDLE;
                end

            endcase

        end

    end

endmodule