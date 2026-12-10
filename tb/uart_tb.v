// Testbench for the ORFS UART - tests F1 to F6 from the project booklet
`timescale 1ns / 1ps

module tb_uart;

  // ---------- signals ----------
  reg        clk = 0;
  reg        rst = 1;

  reg  [7:0] s_tdata  = 0;      // byte we want to transmit
  reg        s_tvalid = 0;
  wire       s_tready;

  wire [7:0] m_tdata;           // byte the receiver gives back
  wire       m_tvalid;
  reg        m_tready = 1;

  reg        rxd_in   = 1;      // rxd driven by the testbench
  reg        loopback = 0;      // 1 = connect txd to rxd
  wire       txd;
  wire       rxd = loopback ? txd : rxd_in;

  wire       tx_busy, rx_busy, overrun_err, frame_err;
  reg [15:0] prescale = 2;

  integer BIT = 160;            // one bit = prescale*8 clocks = 2*8*10 ns
  integer errors = 0;
  integer e0;                   // error count at the start of a test
  integer i;
  integer seed = 12345;
  integer mismatches;
  reg [7:0] tmp;

  reg [7:0] rx_mem [0:299];     // every byte received goes here
  reg [7:0] tx_mem [0:299];     // every byte we sent in the loopback test
  integer   rx_cnt = 0;
  reg       fe_seen = 0;
  reg       ov_seen = 0;

  // ---------- clock: 10 ns period ----------
  always #5 clk = ~clk;

  // ---------- design under test ----------
  uart dut (
    .clk(clk), .rst(rst),
    .s_axis_tdata(s_tdata), .s_axis_tvalid(s_tvalid), .s_axis_tready(s_tready),
    .m_axis_tdata(m_tdata), .m_axis_tvalid(m_tvalid), .m_axis_tready(m_tready),
    .rxd(rxd), .txd(txd),
    .tx_busy(tx_busy), .rx_busy(rx_busy),
    .rx_overrun_error(overrun_err), .rx_frame_error(frame_err),
    .prescale(prescale)
  );

  // ---------- monitor: runs all the time ----------
  always @(posedge clk) begin
    if (m_tvalid && m_tready) begin
      rx_mem[rx_cnt] = m_tdata;
      rx_cnt = rx_cnt + 1;
    end
    if (frame_err)   fe_seen = 1;
    if (overrun_err) ov_seen = 1;
  end

  // ---------- helper tasks ----------
  task check(input ok, input [8*40-1:0] msg);
    begin
      if (!ok) begin
        errors = errors + 1;
        $display("  FAIL: %0s", msg);
      end
    end
  endtask

  task do_reset;
    begin
      loopback = 0; rxd_in = 1; s_tvalid = 0; m_tready = 1;
      rst = 1;
      repeat (5) @(posedge clk);
      rst = 0;
      repeat (2) @(posedge clk);
      rx_cnt = 0; fe_seen = 0; ov_seen = 0;
    end
  endtask

  // give one byte to the transmitter (stream handshake)
  task send_byte(input [7:0] d);
    begin
      @(negedge clk);
      s_tdata = d;
      s_tvalid = 1;
      while (!s_tready) @(negedge clk);   // wait until tx is ready
      @(negedge clk);
      s_tvalid = 0;
    end
  endtask

  // send a byte and watch txd, sampling in the middle of every bit
  task check_tx(input [7:0] d);
    integer n;
    begin
      fork
        send_byte(d);
        begin
          @(negedge txd);                 // start bit begins
          #(BIT/2);
          check(txd === 0, "start bit should be 0");
          for (n = 0; n < 8; n = n + 1) begin
            #(BIT);
            check(txd === d[n], "data bit wrong (LSB first)");
          end
          #(BIT);
          check(txd === 1, "stop bit should be 1");
        end
      join
    end
  endtask

  // drive one frame onto rxd: start, 8 data bits LSB first, stop
  task rx_frame(input [7:0] d, input stop);
    integer n;
    begin
      rxd_in = 0;  #(BIT);
      for (n = 0; n < 8; n = n + 1) begin
        rxd_in = d[n];  #(BIT);
      end
      rxd_in = stop;  #(BIT);
      rxd_in = 1;
    end
  endtask

  // ---------- the tests ----------
  initial begin
    $dumpfile("tb_uart.vcd");
    $dumpvars(0, tb_uart);

    // F1: reset
    e0 = errors;
    do_reset;
    check(txd === 1,        "txd high after reset");
    check(tx_busy === 0,    "tx_busy low after reset");
    check(rx_busy === 0,    "rx_busy low after reset");
    check(m_tvalid === 0,   "no output valid after reset");
    if (errors == e0) $display("F1 PASS"); else $display("F1 FAIL");

    // F2: transmit one byte (prescale 2, then prescale 3)
    e0 = errors;
    do_reset;
    check_tx(8'hA5);
    repeat (40) @(posedge clk);
    check_tx(8'h01);
    repeat (40) @(posedge clk);
    prescale = 3;  BIT = 240;
    do_reset;
    check_tx(8'h3C);
    prescale = 2;  BIT = 160;
    if (errors == e0) $display("F2 PASS"); else $display("F2 FAIL");

    // F3: receive one byte
    e0 = errors;
    do_reset;
    rx_frame(8'h5A, 1);
    repeat (50) @(posedge clk);
    check(rx_cnt == 1, "exactly one byte should arrive");
    check(rx_mem[0] === 8'h5A, "received byte should be 5A");
    rx_frame(8'hC3, 1);
    repeat (50) @(posedge clk);
    check(rx_cnt == 2, "second byte should arrive");
    check(rx_mem[1] === 8'hC3, "received byte should be C3");
    if (errors == e0) $display("F3 PASS"); else $display("F3 FAIL");

    // F4: loopback with 256 random bytes
    e0 = errors;
    do_reset;
    loopback = 1;
    for (i = 0; i < 256; i = i + 1) begin
      tmp = $random(seed);
      tx_mem[i] = tmp;
      send_byte(tmp);
    end
    while (rx_cnt < 256) @(posedge clk);
    repeat (100) @(posedge clk);
    mismatches = 0;
    for (i = 0; i < 256; i = i + 1)
      if (rx_mem[i] !== tx_mem[i]) mismatches = mismatches + 1;
    $display("  loopback: %0d bytes received, %0d mismatches", rx_cnt, mismatches);
    check(rx_cnt == 256, "should receive 256 bytes");
    check(mismatches == 0, "0 mismatches expected");
    if (errors == e0) $display("F4 PASS"); else $display("F4 FAIL");

    // F5: framing error (stop bit = 0)
    e0 = errors;
    do_reset;
    rx_frame(8'h96, 1);
    repeat (50) @(posedge clk);
    check(fe_seen == 0, "good frame must not set frame error");
    rx_frame(8'hC3, 0);
    repeat (50) @(posedge clk);
    check(fe_seen == 1, "bad stop bit must set rx_frame_error");
    if (errors == e0) $display("F5 PASS"); else $display("F5 FAIL");

    // F6: overrun (second byte arrives while first one is unread)
    e0 = errors;
    do_reset;
    m_tready = 0;                    // we do not read the first byte
    rx_frame(8'h11, 1);
    repeat (10) @(posedge clk);
    check(ov_seen == 0, "no overrun after first byte");
    rx_frame(8'h22, 1);
    repeat (50) @(posedge clk);
    check(ov_seen == 1, "second unread byte must set rx_overrun_error");
    if (errors == e0) $display("F6 PASS"); else $display("F6 FAIL");

    // summary
    if (errors == 0) $display("REGRESSION RESULT: ALL TESTS PASSED (F1-F6)");
    else             $display("REGRESSION RESULT: FAILED, %0d error(s)", errors);
    $finish;
  end

  // stop the simulation if something hangs
  initial begin
    #20_000_000;
    $display("REGRESSION RESULT: FAILED (timeout)");
    $finish;
  end

endmodule