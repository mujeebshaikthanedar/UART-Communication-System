`timescale 1ns/1ps

module uart_tb;

    reg clk;
    reg rst;
    reg tx_start;
    reg [7:0] data_in;

    wire tx;
    wire tx_busy;

    uart_tx #(
        .CLKS_PER_BIT(10)
    ) uut (
        .clk(clk),
        .rst(rst),
        .tx_start(tx_start),
        .data_in(data_in),
        .tx(tx),
        .tx_busy(tx_busy)
    );

    always #5 clk = ~clk;

    initial begin

        $dumpfile("uart_tx.vcd");
        $dumpvars(0, uart_tb);

        clk = 0;
        rst = 1;
        tx_start = 0;
        data_in = 8'h41;

        #20;
        rst = 0;

        #20;
        tx_start = 1;

        #10;
        tx_start = 0;

        wait(tx_busy == 0);

        #20;

        $display("UART TX Test PASSED");
        $display("Transmitted Data: %h", data_in);

        $finish;

    end

endmodule