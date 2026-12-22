`timescale 1ns/1ps

module uart_loopback_tb;

    reg clk, rst, tx_start;
    reg [7:0] tx_data;

    wire serial_line, tx_busy;
    wire [7:0] rx_data;
    wire data_valid;

    integer pass_count = 0;
    integer fail_count = 0;

    uart_tx #(.CLKS_PER_BIT(10)) transmitter (
        .clk(clk),
        .rst(rst),
        .tx_start(tx_start),
        .data_in(tx_data),
        .tx(serial_line),
        .tx_busy(tx_busy)
    );

    uart_rx #(.CLKS_PER_BIT(10)) receiver (
        .clk(clk),
        .rst(rst),
        .rx(serial_line),
        .data_out(rx_data),
        .data_valid(data_valid)
    );

    always #5 clk = ~clk;

    task send_byte(input [7:0] value);
    begin
        @(negedge clk);
        tx_data = value;
        tx_start = 1;

        @(negedge clk);
        tx_start = 0;

        wait(data_valid);
        #1;

        if (rx_data == value) begin
            $display("PASS: Sent=%h Received=%h", value, rx_data);
            pass_count = pass_count + 1;
        end
        else begin
            $display("FAIL: Sent=%h Received=%h", value, rx_data);
            fail_count = fail_count + 1;
        end

        wait(!tx_busy);
        repeat(3) @(negedge clk);
    end
    endtask

    initial begin
        $dumpfile("uart_loopback.vcd");
        $dumpvars(0, uart_loopback_tb);

        clk = 0;
        rst = 1;
        tx_start = 0;
        tx_data = 0;

        repeat(3) @(negedge clk);
        rst = 0;

        send_byte(8'h41);
        send_byte(8'h55);
        send_byte(8'hA3);
        send_byte(8'hFF);
        send_byte(8'h00);

        $display("-------------------------");
        $display("TOTAL PASSED: %0d", pass_count);
        $display("TOTAL FAILED: %0d", fail_count);
        $display("-------------------------");

        $finish;
    end

endmodule
