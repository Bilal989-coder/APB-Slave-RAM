# RTL Design Tasks on EDA Playground

## Tools Used

- **Language:** Verilog HDL
- **Simulation Tool:** EDA Playground
- **Waveform Viewer:** EPWave
- **Schematic Diagram Tool:** Yosys / Online RTL schematic generator
- **Simulator:** Aldec Riviera Pro / Icarus Verilog

## How to Run on EDA Playground

1. Open EDA Playground.
2. Select **Verilog/SystemVerilog**.
3. Select simulator such as **Aldec Riviera Pro** or **Icarus Verilog**.
4. Paste the design code in `design.sv`.
5. Paste the testbench code in `testbench.sv`.
6. Make sure the testbench contains:

```verilog
$dumpfile("dump.vcd");
$dumpvars(0, testbench);
```

7. Click **Run**.
8. Open **EPWave** to view the waveform.
9. For schematic diagram, use Yosys or another online RTL schematic generator and paste only the design code.

---

# Task: APB Slave RAM

## Objective

To design and implement an APB slave RAM module using Verilog HDL and verify read and write operations through APB protocol signals using simulation waveform.

## Description

The APB slave RAM works with APB protocol signals. It supports memory write and read operations using address, data, select, enable, and write control signals.

## Design Files

- `design.sv`
- `testbench.sv`

## Main Signals

| Signal | Description |
|---|---|
| `pclk` | APB clock |
| `presetn` | Active-low reset |
| `psel` | Slave select |
| `penable` | Enable signal |
| `pwrite` | Write control signal |
| `paddr` | Address input |
| `pwdata` | Write data input |
| `prdata` | Read data output |
| `pready` | Ready signal |
| `pslverr` | Error signal |

## Expected Output

Data should be written into RAM at the selected address and should be read back correctly from the same address.

## Schematic Diagram

![alt text](image.png)

## Output Waveform

![alt text](image-1.png)

---

## Conclusion

 RTL tasks were designed using Verilog HDL and verified through simulation on EDA Playground. The output waveforms confirm the correct behavior of each module. Schematic diagrams can be generated using an online RTL schematic tool and added to the spaces provided in this README file.