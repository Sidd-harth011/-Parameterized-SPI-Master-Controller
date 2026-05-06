`timescale 1ns / 1ps
`include "spi_pkg.vh"

module spi_master #(
    parameter DATA_WIDTH = 8
)(
    input  wire                  clk,
    input  wire                  rst,
    input  wire                  spi_tick, 
    
    input  wire                  cpol,
    input  wire                  cpha,
    
    input  wire                  tx_start,
    input  wire [DATA_WIDTH-1:0] tx_data,
    output reg  [DATA_WIDTH-1:0] rx_data,
    output reg                   rx_done,
    output reg                   tx_busy,
    
    output reg                   sclk,
    output reg                   mosi,
    input  wire                  miso,
    output reg                   cs_n
);

    reg [2:0] state;
    reg [DATA_WIDTH-1:0] tx_shift_reg;
    reg [DATA_WIDTH-1:0] rx_shift_reg;
    reg edge_toggle; 
    
    // NEW: Replaced bit_count with a 16-tick counter
    reg [4:0] tick_count; 

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state        <= `SPI_IDLE;
            sclk         <= 0; 
            mosi         <= 0;
            cs_n         <= 1'b1;
            rx_data      <= 0;
            rx_done      <= 0;
            tx_busy      <= 0;
            tick_count   <= 0;
            tx_shift_reg <= 0;
            rx_shift_reg <= 0;
            edge_toggle  <= 0;
        end else begin
            rx_done <= 1'b0;

            case (state)
                `SPI_IDLE: begin
                    sclk    <= cpol; 
                    cs_n    <= 1'b1; 
                    tx_busy <= 1'b0;
                    
                    if (tx_start) begin
                        tx_shift_reg <= tx_data;
                        tx_busy      <= 1'b1;
                        cs_n         <= 1'b0; 
                        tick_count   <= DATA_WIDTH * 2;
                        edge_toggle  <= 1'b0;
                        state        <= `SPI_WORK;
                        
                        if (cpha == 1'b0) begin
                            mosi         <= tx_data[DATA_WIDTH-1];
                            tx_shift_reg <= {tx_data[DATA_WIDTH-2:0], 1'b0};
                        end
                    end
                end
                
                `SPI_WORK: begin
                    if (spi_tick) begin
                        tick_count  <= tick_count - 1;
                        edge_toggle <= ~edge_toggle;
                        sclk        <= ~sclk; 
                        
                        if (edge_toggle == cpha) begin
                            rx_shift_reg <= {rx_shift_reg[DATA_WIDTH-2:0], miso};
                        end else begin
                            mosi         <= tx_shift_reg[DATA_WIDTH-1];
                            tx_shift_reg <= {tx_shift_reg[DATA_WIDTH-2:0], 1'b0};
                        end
                        
                        if (tick_count == 1) begin
                            state <= `SPI_STOP;
                        end
                    end
                end
                
                `SPI_STOP: begin
                    if (spi_tick) begin
                        cs_n    <= 1'b1; 
                        rx_data <= rx_shift_reg;
                        rx_done <= 1'b1;
                        tx_busy <= 1'b0;
                        sclk    <= cpol; 
                        state   <= `SPI_IDLE;
                    end
                end
                
                default: state <= `SPI_IDLE;
            endcase
        end
    end

endmodule