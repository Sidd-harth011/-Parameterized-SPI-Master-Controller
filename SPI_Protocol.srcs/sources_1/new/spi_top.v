`timescale 1ns / 1ps

module spi_top #(
    parameter CLK_FREQ   = 100_000_000,
    parameter SPI_FREQ   = 1_000_000,
    parameter DATA_WIDTH = 8
)(
    input  wire                  clk,
    input  wire                  rst,
    
    input  wire                  cpol,
    input  wire                  cpha,
    input  wire                  tx_start,
    input  wire [DATA_WIDTH-1:0] tx_data,
    output wire [DATA_WIDTH-1:0] rx_data,
    output wire                  rx_done,
    output wire                  tx_busy,
    output wire                  sclk,
    output wire                  mosi,
    input  wire                  miso,
    output wire                  cs_n
);

    wire spi_tick_internal;

    spi_clk_gen #(
        .CLK_FREQ(CLK_FREQ),
        .SPI_FREQ(SPI_FREQ)
    ) clk_gen_inst (
        .clk     (clk),
        .rst     (rst),
        .spi_tick(spi_tick_internal)
    );

    spi_master #(
        .DATA_WIDTH(DATA_WIDTH)
    ) master_inst (
        .clk     (clk),
        .rst     (rst),
        .spi_tick(spi_tick_internal),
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

endmodule