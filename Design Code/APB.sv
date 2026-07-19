module apb_slave_ram(
  input pclk,
  input presetn,
  input psel,
  input penable,
  input pwrite,
  input [3:0] paddr,
  input [7:0] pwdata,
  output reg [7:0] prdata,
  output pready,
  output pslverr
);

  reg [7:0] mem [0:15];

  assign pready = 1'b1;
  assign pslverr = 1'b0;

  always @(posedge pclk or negedge presetn) begin
    if (!presetn) begin
      prdata <= 8'b00000000;
    end
    else begin
      if (psel && penable) begin
        if (pwrite) begin
          mem[paddr] <= pwdata;
        end
        else begin
          prdata <= mem[paddr];
        end
      end
    end
  end

endmodule