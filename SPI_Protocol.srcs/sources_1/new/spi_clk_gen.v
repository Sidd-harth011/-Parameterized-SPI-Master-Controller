`timescale 1ns / 1ps

module spi_clk_gen #(
    parameter CLK_FREQ  = 100_000_000,
    parameter SPI_FREQ  = 1_000_000    
)(
    input  wire clk,
    input  wire rst,
    output reg  spi_tick               
);

    localparam integer DIVISOR = CLK_FREQ / (SPI_FREQ * 2);
    
    reg [31:0] counter;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            counter  <= 0;
            spi_tick <= 1'b0;
        end else begin
            if (counter == DIVISOR - 1) begin
                counter  <= 0;
                spi_tick <= 1'b1;  
            end else begin
                counter  <= counter + 1;
                spi_tick <= 1'b0;
            end
        end
    end

endmodule