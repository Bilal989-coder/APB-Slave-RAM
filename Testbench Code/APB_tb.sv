module testbench;

  reg pclk, presetn;
  reg psel, penable, pwrite;
  reg [3:0] paddr;
  reg [7:0] pwdata;
  wire [7:0] prdata;
  wire pready, pslverr;

  apb_slave_ram dut(
    pclk,
    presetn,
    psel,
    penable,
    pwrite,
    paddr,
    pwdata,
    prdata,
    pready,
    pslverr
  );

  initial begin
    pclk = 0;
    forever #5 pclk = ~pclk;
  end

  task apb_write;
    input [3:0] addr;
    input [7:0] data;
    begin
      @(negedge pclk);
      paddr = addr;
      pwdata = data;
      pwrite = 1;
      psel = 1;
      penable = 0;

      @(negedge pclk);
      penable = 1;

      @(posedge pclk);
      #1;
      $display("WRITE addr=%h data=%h pready=%b pslverr=%b",
                paddr, pwdata, pready, pslverr);

      @(negedge pclk);
      psel = 0;
      penable = 0;
      pwrite = 0;
    end
  endtask

  task apb_read;
    input [3:0] addr;
    begin
      @(negedge pclk);
      paddr = addr;
      pwrite = 0;
      psel = 1;
      penable = 0;

      @(negedge pclk);
      penable = 1;

      @(posedge pclk);
      #1;
      $display("READ addr=%h data=%h pready=%b pslverr=%b",
                paddr, prdata, pready, pslverr);

      @(negedge pclk);
      psel = 0;
      penable = 0;
    end
  endtask

  initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, testbench);

    $display("APB SLAVE RAM TESTBENCH");

    presetn = 0;
    psel = 0;
    penable = 0;
    pwrite = 0;
    paddr = 0;
    pwdata = 0;
    #15;

    presetn = 1;

    apb_write(4'h1, 8'hA5);
    apb_write(4'h2, 8'h5A);
    apb_write(4'h3, 8'hFF);

    apb_read(4'h1);
    apb_read(4'h2);
    apb_read(4'h3);

    #30;
    $finish;
  end

endmodule