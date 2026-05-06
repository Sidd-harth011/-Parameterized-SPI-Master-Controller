`timescale 1ns / 1ps

module spi_tb;

    parameter CLK_FREQ   = 100_000_000; 
    parameter SPI_FREQ   = 1_000_000;   
    parameter DATA_WIDTH = 8;

    reg  clk;
    reg  rst;
    reg  cpol;
    reg  cpha;
    reg  tx_start;
    reg  [DATA_WIDTH-1:0] tx_data;
    
    wire sclk;
    wire mosi;
    wire cs_n;
    reg  miso; 

    wire [DATA_WIDTH-1:0] rx_data;
    wire rx_done;
    wire tx_busy;

    spi_top #(
        .CLK_FREQ(CLK_FREQ),
        .SPI_FREQ(SPI_FREQ),
        .DATA_WIDTH(DATA_WIDTH)
    ) dut (
        .clk     (clk),
        .rst     (rst),
        .cpol    (cpol),
        .cpha    (cpha),
        .tx_start(tx_start),
        .tx_data (tx_data),
        .rx_data (rx_data),
        .rx_done (rx_done),
        .tx_busy (tx_busy),
        .sclk    (sclk),
        .mosi    (mosi),
        .miso    (miso),
        .cs_n    (cs_n)
    );

    always #5 clk = ~clk;

    always @(*) begin
        miso = mosi; 
    end

    initial begin
        clk      = 0;
        rst      = 1;
        tx_start = 0;
        tx_data  = 0;
        
        cpol     = 0;
        cpha     = 0;

        #100;
        rst = 0;
        #100;

        $display("--- Starting Test 1: SPI Mode 0 ---");
        tx_data  = 8'hA5;
        tx_start = 1;
        #10;
        tx_start = 0;

        wait(rx_done == 1'b1);
        #100;
        
        if (rx_data == 8'hA5) 
            $display("SUCCESS: Test 1 Passed! Received %h", rx_data);
        else 
            $display("ERROR: Test 1 Failed! Expected A5, got %h", rx_data);

        #1000; 

        $display("--- Starting Test 2: SPI Mode 3 ---");
        
        cpol = 1; 
        cpha = 1;
        
        #100;
        
        tx_data  = 8'h3C;
        tx_start = 1;
        #10;
        tx_start = 0;

        wait(rx_done == 1'b1);
        #100;
        
        if (rx_data == 8'h3C) 
            $display("SUCCESS: Test 2 Passed! Received %h", rx_data);
        else 
            $display("ERROR: Test 2 Failed! Expected 3C, got %h", rx_data);

        #1000;
        $display("Simulation Complete.");
        $stop;
    end

endmodule