`timescale 1ns/1ps
module tb_smoke;
  reg clk = 0;
  reg rst = 1;
  reg [7:0] s_axis_tdata = 8'hA5;
  reg s_axis_tvalid = 0;
  wire s_axis_tready;
  wire [7:0] m_axis_tdata;
  wire m_axis_tvalid;
  reg m_axis_tready = 1;
  reg rxd = 1;
  wire txd;
  wire tx_busy, rx_busy, rx_overrun_error, rx_frame_error;
  reg [15:0] prescale = 16'd2;

  always #5 clk = ~clk;

  uart dut (
    .clk(clk),
    .rst(rst),
    .s_axis_tdata(s_axis_tdata),
    .s_axis_tvalid(s_axis_tvalid),
    .s_axis_tready(s_axis_tready),
    .m_axis_tdata(m_axis_tdata),
    .m_axis_tvalid(m_axis_tvalid),
    .m_axis_tready(m_axis_tready),
    .rxd(rxd),
    .txd(txd),
    .tx_busy(tx_busy),
    .rx_busy(rx_busy),
    .rx_overrun_error(rx_overrun_error),
    .rx_frame_error(rx_frame_error),
    .prescale(prescale)
  );

  initial begin
    $dumpfile("/tmp/uart_smoke.vcd");
    $dumpvars(0, tb_smoke);
    #40 rst = 0;
    @(posedge clk);
    s_axis_tvalid = 1;
    @(posedge clk);
    while (!s_axis_tready) @(posedge clk);
    s_axis_tvalid = 0;
    #400;
    $display("DONE txd=%b tx_busy=%b", txd, tx_busy);
    $finish;
  end
endmodule
