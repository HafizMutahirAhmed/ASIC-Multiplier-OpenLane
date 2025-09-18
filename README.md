# ASIC Physical Design of a 32-bit Multiplier using OpenLane (Sky130)

This repository contains the RTL-to-GDSII flow of a **32-bit multiplier** implemented using the **OpenLane ASIC Physical Design flow** on the **SkyWater SKY130 PDK**.

The design starts from a SystemVerilog RTL (`Multiplier.sv`) and is taken through the full ASIC backend flow:
- Synthesis  
- Floorplanning  
- Placement  
- Clock Tree Synthesis (CTS)  
- Routing  
- GDSII generation  

The final output is a **GDSII layout** that can be viewed with tools like **KLayout**.

---

## 📂 Repository Structure

```
asic-pd-multiplier-openlane/
├── designs/
│   └── Multiplier/          # Design-specific configuration
│       ├── config.tcl       # OpenLane config file for Multiplier
│       └── src/Multiplier.sv  # RTL source
├── runs/
│   └── RUN_2025.09.18_14.14.45/   # Example run directory (latest results)
│       └── results/
│           └── final/
│               ├── Multiplier.gds   # Final GDSII layout
│               ├── Multiplier.lef   # Layout exchange format
│               ├── Multiplier.def   # DEF file
│               ├── Multiplier.sdc   # Constraints
│               ├── Multiplier.spef  # Parasitics
│               ├── Multiplier.v     # Final netlist
│               └── reports/         # Timing, area, and power reports
└── README.md
```

---

## 🚀 How to Run the Flow

### 1. Clone OpenLane
```bash
git clone https://github.com/The-OpenROAD-Project/OpenLane.git
cd OpenLane
make
```

> ⚠️ Note: Make sure you have **Docker** installed and configured properly.

---

### 2. Add Your Design
Place your design under `designs/Multiplier/` with the following structure:
```
designs/Multiplier/
├── config.tcl
└── src/
    └── Multiplier.sv
```

---

### 3. Run the Flow
From the OpenLane directory:
```bash
./flow.tcl -design Multiplier
```

This will automatically run the full ASIC PD flow.

To run step-by-step:
```bash
./flow.tcl -design Multiplier -from synthesis -to routing
```

---

### 4. View the Layout
Install [KLayout](https://www.klayout.de/) and run:
```bash
klayout designs/Multiplier/runs/<latest-run>/results/final/Multiplier.gds
```

---

## 📊 Results

- **Final GDSII**: `Multiplier.gds`
- **Standard Cell Library**: SkyWater SKY130 (HD)  
- **Clock Period**: 10 ns  
- **Target Placement Density**: 0.50  

Reports are available inside:
```
designs/Multiplier/runs/<latest-run>/results/final/reports/
```

---

## 📝 Notes
- Some filler/decap cells may be blackboxed during STA — this is expected.  
- IR drop analysis requires VSRC locations; by default OpenLane skips accurate values.  

---

## 🔗 References
- [OpenLane Documentation](https://openlane.readthedocs.io/)
- [SkyWater SKY130 PDK](https://github.com/google/skywater-pdk)
- [KLayout](https://www.klayout.de/)
