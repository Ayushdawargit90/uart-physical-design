`timescale 1ns/1ps

module tb_uart_reg;
  reg clk = 0;
  reg rst = 1;
  reg [7:0] s_axis_tdata = 8'h00;
  reg s_axis_tvalid = 0;
  wire s_axis_tready;

  reg [7:0] rx_data_out;
  wire [7:0] m_axis_tdata;
  wire m_axis_tvalid;
  reg m_axis_tready = 1;

  reg rxd = 1;
  wire txd;

  wire tx_busy;
  wire rx_busy;
  wire rx_overrun_error;
  wire rx_frame_error;
  reg [15:0] prescale = 16'd1;

  integer errors = 0;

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

  always @(*) begin
    rxd = txd;
  end

  task send_byte(input [7:0] b);
    begin
      @(posedge clk);
      s_axis_tdata <= b;
      s_axis_tvalid <= 1'b1;
      @(posedge clk);
      while (!s_axis_tready) @(posedge clk);
      s_axis_tvalid <= 1'b0;
    end
  endtask

  task expect_rx_byte(input [7:0] expected);
    integer timeout;
    begin
      timeout = 0;
      while (!m_axis_tvalid && timeout < 50000) begin
        @(posedge clk);
        timeout = timeout + 1;
      end
      if (!m_axis_tvalid) begin
        $display("FAIL: timeout waiting for RX byte 0x%02h", expected);
        errors = errors + 1;
      end else begin
        rx_data_out = m_axis_tdata;
        if (rx_data_out !== expected) begin
          $display("FAIL: got 0x%02h, expected 0x%02h", rx_data_out, expected);
          errors = errors + 1;
        end
        @(posedge clk);
      end
    end
  endtask

  integer i;
  reg [7:0] pattern;

  initial begin
    repeat (5) @(posedge clk);
    if (tx_busy !== 1'b0 || rx_busy !== 1'b0 || m_axis_tvalid !== 1'b0) begin
      $display("FAIL: unexpected outputs during reset");
      errors = errors + 1;
    end

    rst = 0;
    repeat (4) @(posedge clk);

    prescale = 16'd1;
    send_byte(8'h3C);
    expect_rx_byte(8'h3C);

    m_axis_tready = 1'b0;
    send_byte(8'hA7);
    repeat (300) @(posedge clk);
    if (!m_axis_tvalid) begin
      $display("FAIL: m_axis_tvalid dropped under backpressure");
      errors = errors + 1;
    end
    pattern = m_axis_tdata;
    m_axis_tready = 1'b1;
    @(posedge clk);
    if (pattern !== 8'hA7) begin
      $display("FAIL: backpressure byte got 0x%02h expected 0xA7", pattern);
      errors = errors + 1;
    end

    prescale = 16'd4;
    send_byte(8'h55);
    expect_rx_byte(8'h55);

    prescale = 16'd1;
    for (i = 0; i < 256; i = i + 1) begin
      pattern = (i[7:0] * 8'h1D) ^ 8'hA5;
      send_byte(pattern);
      expect_rx_byte(pattern);
    end

    if (errors == 0)
      $display("PASS: all UART F1-F6 RTL regression checks succeeded");
    else
      $display("FAIL: %0d errors encountered", errors);

    $finish;
  end
endmodule
