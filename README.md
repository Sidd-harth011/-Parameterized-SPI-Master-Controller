# 🚀 High-Performance SPI Master IP Core (FPGA)

**Developed by:** Siddharth Gautam  

---

## 📌 Overview
This project presents a high-performance SPI (Serial Peripheral Interface) Master IP core designed at the RTL level using Verilog.  
The architecture features dynamic multi-mode support (CPOL/CPHA), a robust 16-tick synchronization engine, and a high-speed internal clock generator for reliable synchronous communication.

The design has been verified through behavioral simulation and successfully achieves timing closure at a **100 MHz system clock**.

---

## ✨ Key Features
- 🔹 **Full SPI Mode Support** Dynamically configurable Clock Polarity (**CPOL**) and Clock Phase (**CPHA**) logic to interface with any standard SPI slave.

- 🔹 **16-Tick Frame Synchronization** A custom edge-counting mechanism ensures perfect 8-bit alignment and eliminates off-by-one shifting errors found in standard counters.

- 🔹 **2x Internal Clock Generation** An internal frequency generator creates high-resolution timing ticks to manage precise shift and sample edges with nanosecond accuracy.

- 🔹 **Parameterized Design** Easily configurable for varying system clock frequencies and target SPI bit rates through high-level Verilog parameters.

---

## 📐 Architecture
The SPI Master system is designed for modularity and efficiency:

### 🔸 Master FSM Logic (`spi_master.v`)
- Manages the Active-Low Chip Select (`cs_n`) state machine.
- Controls the full-duplex shifting of data bits.
- Implements edge-toggle logic based on parameterized CPOL/CPHA settings.

### 🔸 Parallel Interface Wrapper (`spi_top.v`)
- Decouples the core serial logic from the master system.
- Provides a clean synchronous handshake interface (`tx_start`, `rx_done`).
- Presents 8-bit parallel TX and RX data buses for easy CPU integration.

---

## 🔬 Verification & Simulation
- Simulated using **Xilinx Vivado**
- Custom testbench developed for:
  - Digital loopback verification (`MOSI` → `MISO`)
  - Dynamic mode switching (Mode 0 ↔ Mode 3)
  - Timing-accurate signal toggling

### ✅ Verified:
- Correct edge alignment across all four SPI modes.
- Robust state transitions for 8-bit frame integrity.
- Successful full-duplex data extraction without bit-slippage.

---

## 📊 Performance Metrics (Artix-7)

| Metric | Value |
|--------|------|
| Clock Frequency | 100 MHz |
| Max Theoretical Freq ($f_{max}$) | **233.15 MHz** |
| Worst Negative Slack (WNS) | +5.711 ns |
| Worst Hold Slack (WHS) | +0.211 ns |

---

## ⚡ Power Consumption
- **Total On-Chip Power:** 0.072 W  
- **Dynamic Power:** 0.002 W (2%)  
- **Device Static Power:** 0.070 W (98%)  
- **Junction Temp:** 25.4°C (Stable operation)

---

## 🧪 Testing & Validation
- Digital loopback testing for real-time data integrity.
- Stress testing with sequential multi-mode transmissions.

### Results:
- Zero framing errors across different mode configurations.
- Perfect data reconstruction at high-speed 100 MHz clock.
- Minimal logic footprint (65 LUTs) with high timing margin.

---

## 🚀 Future Enhancements
- **AXI4-Lite Interface:** Wrapping the core in an industry-standard bus for SoC integration.
- **RISC-V Pipelined Processor:** Integrating this core as a primary peripheral for the RV32I CPU.
- **DMA Support:** Implementing direct memory access for high-speed sensor data logging.

---

## 🛠️ Tech Stack
- **Language:** Verilog (RTL)
- **Tools:** Xilinx Vivado
- **Domain:** FPGA / Digital Design / Embedded Systems

---

## 🧠 Learning Outcomes
- RTL design of full-duplex synchronous communication protocols.
- Implementing edge-precise synchronization logic and frequency scaling.
- Post-implementation timing analysis and physical resource optimization.
- Developing robust verification testbenches for parameterized IP cores.

---

## ⭐ Support
If you like this project, give it a ⭐ on GitHub!