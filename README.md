# Computer Architecture - Complex Computing Problem (CCP)

## Comparison of SPARC (RISC) and Motorola MC68000 (CISC) Architectures

### Course Information
- **Course Code**: CSC302 Computer Architecture
- **University**: University of Engineering and Technology, New Campus, Lahore
- **Department**: Computer Science
- **Deadline**: 6th January 2025

---

## Project Structure

```
ca/
├── SPARC/                          # SPARC (RISC) Assembly Programs
│   ├── task1_sum_max.s            # Task 1: Sum and Maximum of 5 integers
│   ├── task6_sum_average.s        # Task 6: Sum and Average of N integers
│   └── task8_factorial.s          # Task 8: Factorial computation
│
├── MC68000/                        # MC68000 (CISC) Assembly Programs
│   ├── task1_sum_max.asm          # Task 1: Sum and Maximum of 5 integers
│   ├── task6_sum_average.asm      # Task 6: Sum and Average of N integers
│   └── task8_factorial.asm        # Task 8: Factorial computation
│
├── Documentation/
│   ├── instruction_set_analysis.md # Comparison of SPARC vs MC68000 ISA
│   ├── performance_evaluation.md   # Performance metrics and charts
│   └── conclusion.md               # Architectural advantages discussion
│
├── Report/
│   └── CCP_Report.md               # Complete project report
│
└── README.md                       # This file
```

---

## Tasks Implemented

| Task # | Description | SPARC | MC68000 |
|--------|-------------|-------|---------|
| 1 | Input 5 integers, compute sum and maximum | ✅ | ✅ |
| 6 | Input N integers (N≥5), compute sum and average | ✅ | ✅ |
| 8 | Input positive integer (≤7), compute factorial | ✅ | ✅ |

---

## Simulators Required

### MC68000 Simulator (CISC) - Easy to Run

#### Option 1: Easy68K (Recommended - Windows)
- **Download**: http://www.easy68k.com/
- **Direct Download Link**: http://www.easy68k.com/QuickStart/zip/EASy68Kv5.16.01.zip
- **Steps**:
  1. Download and extract the ZIP file
  2. Run `Edit68K.exe` (no installation needed)
  3. Open any `.asm` file from the `MC68000/` folder
  4. Press **F2** to assemble
  5. Press **F9** to run
  6. Enter inputs when prompted in the console window

#### Option 2: Online MC68000 Simulator
- **Simulator68K**: https://www.chibiakumas.com/68000/
- Note: You may need to adapt the code slightly for different I/O conventions

### SPARC Simulator (RISC) - More Complex Setup

#### Option 1: CPUlator (Online - Limited Support)
- **URL**: https://cpulator.01xz.net/
- **Limitation**: Primarily designed for ARM/MIPS, not full SPARC support
- Better for understanding concepts than running your exact code

#### Option 2: QEMU SPARC Emulation (Linux/WSL)
- **Setup** (on Ubuntu/Debian):
  ```bash
  sudo apt-get install qemu-system-sparc gcc-sparc64-linux-gnu
  sparc64-linux-gnu-gcc -static task1_sum_max.s -o task1
  qemu-sparc ./task1
  ```
- More complex but provides full SPARC environment

#### Option 3: Cross-Compile and Run in Docker
- **SPARC Cross-Compiler Docker Image**: Available on Docker Hub
- Requires Docker Desktop installed on Windows

### Recommended Approach for This Project

**For demonstration and verification:**
1. **MC68000**: Use Easy68K on Windows (easiest, works perfectly)
2. **SPARC**: If you have Linux/WSL, use QEMU; otherwise, focus on code correctness and theoretical analysis

**Note**: SPARC simulators are less accessible than MC68000 tools. For academic purposes, well-commented code + theoretical analysis (which you have) is often acceptable if actual execution isn't feasible.

---

## How to Run

### SPARC Programs
1. Load the `.s` file in the SPARC simulator
2. Assemble the program
3. Run and provide inputs when prompted

### MC68000 Programs
1. Open Easy68K IDE
2. Load the `.asm` file
3. Assemble (F2) and Run (F9)

---

## Team Members
1. [Member 1 Name] - [Roll Number]
2. [Member 2 Name] - [Roll Number]
3. [Member 3 Name] - [Roll Number]
