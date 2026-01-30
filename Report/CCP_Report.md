# Complex Computing Problem (CCP) Report

## Comparison of SPARC (RISC) and Motorola MC68000 (CISC) Architectures Using Assembly Coding and Performance Analysis

---

## Course Information

| Field | Details |
|-------|---------|
| **Course Code** | CSC302 |
| **Course Title** | Computer Architecture |
| **University** | University of Engineering and Technology, New Campus, Lahore |
| **Department** | Computer Science |
| **Submission Deadline** | 6th January 2025 |

---

## Team Members

| # | Name | Roll Number |
|---|------|-------------|
| 1 | [Member 1] | [Roll #] |
| 2 | [Member 2] | [Roll #] |
| 3 | [Member 3] | [Roll #] |

---

## Table of Contents

1. [Introduction](#1-introduction)
2. [Problem Statement](#2-problem-statement)
3. [Instruction Set Analysis](#3-instruction-set-analysis)
4. [Assembly Programs Implementation](#4-assembly-programs-implementation)
5. [Performance Evaluation](#5-performance-evaluation)
6. [Conclusion](#6-conclusion)
7. [References](#7-references)

---

## 1. Introduction

### 1.1 Background

Modern processors are designed using different architectural philosophies, primarily:
- **RISC (Reduced Instruction Set Computing)**: Emphasizes simple instructions that execute quickly
- **CISC (Complex Instruction Set Computing)**: Emphasizes powerful instructions that do more per instruction

### 1.2 Objective

This project compares two representative architectures:
- **SPARC**: A RISC architecture developed by Sun Microsystems (1987)
- **Motorola MC68000**: A CISC architecture developed by Motorola (1979)

### 1.3 Scope

We implement and analyze three assembly programs:
- **Task 1**: Input 5 integers, compute sum and maximum
- **Task 6**: Input N integers (N≥5), compute sum and average
- **Task 8**: Input positive integer (≤7), compute factorial

### 1.4 Course Learning Outcome (CLO-2)

> Analyze microarchitectural solutions in RISC and CISC systems, including instruction set architecture, datapath design, pipelining, and performance trade-offs.

---

## 2. Problem Statement

### 2.1 Problem Description

Compare SPARC (RISC) and MC68000 (CISC) by:
1. Analyzing their instruction sets
2. Implementing equivalent assembly programs
3. Evaluating performance metrics (instruction count, memory access)

### 2.2 CCP Attributes Addressed

| Attribute | Description |
|-----------|-------------|
| **A2: Depth of Analysis** | Analyze microarchitectural solutions in RISC and CISC systems |
| **A3: Depth of Knowledge** | Requires ISA, assembly language, and performance metrics knowledge |
| **A8: Interdependence** | Multiple components: instruction analysis, programming, performance measurement |

---

## 3. Instruction Set Analysis

### 3.1 Architecture Overview

| Feature | SPARC (RISC) | MC68000 (CISC) |
|---------|--------------|----------------|
| Instruction Length | Fixed 32-bit | Variable 2-10 bytes |
| Addressing Modes | 4-5 modes | 12+ modes |
| Register Count | 32 visible (128+ physical) | 16 (8 data + 8 address) |
| Execution Style | Load-Store | Register-Memory |
| Control Unit | Hardwired | Microcoded |

### 3.2 Instruction Length Comparison

**SPARC (Fixed 32-bit)**:
- Advantage: Simple instruction fetch and decode
- Advantage: Easy pipelining
- Disadvantage: Larger code size

**MC68000 (Variable 2-10 bytes)**:
- Advantage: Compact code
- Disadvantage: Complex decode logic
- Disadvantage: Harder to pipeline

### 3.3 Addressing Modes

#### SPARC Addressing Modes (4-5 modes)
1. Register Direct: `%r1`
2. Immediate: `#value`
3. Register + Offset: `[%r1 + offset]`
4. Register + Register: `[%r1 + %r2]`

#### MC68000 Addressing Modes (12+ modes)
1. Data Register Direct: `D0`
2. Address Register Direct: `A0`
3. Address Register Indirect: `(A0)`
4. Post-increment: `(A0)+`
5. Pre-decrement: `-(A0)`
6. Displacement: `d(A0)`
7. Indexed: `d(A0,D0)`
8. Absolute Short: `addr.W`
9. Absolute Long: `addr.L`
10. Immediate: `#value`
11. PC Relative: `d(PC)`
12. PC Indexed: `d(PC,D0)`

### 3.4 Register Architecture

**SPARC Register Windows**:
```
Global:  %g0-%g7 (8 registers, %g0 = 0)
Output:  %o0-%o7 (8 registers)
Local:   %l0-%l7 (8 registers)
Input:   %i0-%i7 (8 registers)
```

**MC68000 Registers**:
```
Data:    D0-D7 (8 × 32-bit)
Address: A0-A7 (8 × 32-bit, A7 = SP)
Special: PC (24-bit), SR (16-bit)
```

### 3.5 Execution Style

| Aspect | SPARC | MC68000 |
|--------|-------|---------|
| Memory Access | Only LD/ST | Most instructions |
| ALU Operations | Register-Register | Register-Memory |
| Example: Add | `LD [mem],%r1; ADD %r1,%r2,%r3` | `ADD.L (A0),D1` |

---

## 4. Assembly Programs Implementation

### 4.1 Task 1: Sum and Maximum of 5 Integers

#### 4.1.1 Algorithm
```
1. Initialize sum = 0, max = first_input
2. For i = 1 to 5:
   a. Read number
   b. Add to sum
   c. If number > max: max = number
3. Display sum and max
```

#### 4.1.2 SPARC Implementation (Key Sections)

```sparc
! Initialize
mov     1, %l0              ! counter
mov     0, %l1              ! sum
set     numbers, %l2        ! array pointer

input_loop:
    ! Read and process
    ld      [%l2], %l4      ! Load number
    add     %l1, %l4, %l1   ! sum += number
    cmp     %l4, %l3        ! Compare with max
    ble     skip_max
    mov     %l4, %l3        ! Update max
skip_max:
    add     %l2, 4, %l2     ! Next array position
    add     %l0, 1, %l0     ! counter++
    cmp     %l0, 5
    ble     input_loop
```

#### 4.1.3 MC68000 Implementation (Key Sections)

```asm68k
* Initialize
    LEA     NUMBERS,A0      ; Array pointer
    CLR.L   D3              ; sum = 0
    CLR.L   D4              ; max = 0
    MOVE.W  #5,D5           ; counter

INPUT_LOOP:
    MOVE.B  #4,D0           ; Read input
    TRAP    #15
    MOVE.L  D1,(A0)+        ; Store and increment
    ADD.L   D1,D3           ; sum += number
    CMP.L   D4,D1           ; Compare with max
    BLE     SKIP_MAX
    MOVE.L  D1,D4           ; Update max
SKIP_MAX:
    SUB.W   #1,D5
    BNE     INPUT_LOOP
```

### 4.2 Task 6: Sum and Average of N Integers

#### 4.2.1 Algorithm
```
1. Read N (validate N >= 5)
2. Initialize sum = 0
3. For i = 1 to N:
   a. Read number
   b. Add to sum
4. Calculate average = sum / N
5. Display sum and average
```

#### 4.2.2 Division Comparison

| Aspect | SPARC | MC68000 |
|--------|-------|---------|
| Instruction | `.div` (library call) | `DIVS.W D7,D4` |
| Complexity | 6-8 instructions | 1-2 instructions |
| Hardware Support | Limited (SPARC V8+) | Native |

### 4.3 Task 8: Factorial Computation

#### 4.3.1 Algorithm
```
1. Read n (validate 1 <= n <= 7)
2. Initialize factorial = 1
3. For i = n down to 2:
   a. factorial = factorial × i
4. Display result
```

#### 4.3.2 Multiplication Comparison

| Aspect | SPARC | MC68000 |
|--------|-------|---------|
| Instruction | `.mul` (library call) | `MULU.W D2,D3` |
| Complexity | 4-6 instructions | 1 instruction |
| Stack Usage | Yes | No |

#### 4.3.3 Factorial Values (Verification)

| n | n! |
|---|-----|
| 1 | 1 |
| 2 | 2 |
| 3 | 6 |
| 4 | 24 |
| 5 | 120 |
| 6 | 720 |
| 7 | 5040 |

---

## 5. Performance Evaluation

### 5.1 Instruction Count Comparison

| Task | SPARC | MC68000 | Difference |
|------|-------|---------|------------|
| Task 1 (5 integers) | 74 | 64 | MC68000 wins by 14% |
| Task 6 (N=10) | 185 | 144 | MC68000 wins by 22% |
| Task 8 (n=7) | 77 | 59 | MC68000 wins by 23% |

### 5.2 Memory Access Comparison

| Task | SPARC | MC68000 | Difference |
|------|-------|---------|------------|
| Task 1 | 37 | 30 | MC68000 wins by 19% |
| Task 6 (N=10) | 50 | 31 | MC68000 wins by 38% |
| Task 8 | 33 | 5 | MC68000 wins by 85% |

### 5.3 Code Size Comparison

| Task | SPARC (bytes) | MC68000 (bytes) | Difference |
|------|---------------|-----------------|------------|
| Task 1 | 360 | 240 | MC68000 wins by 33% |
| Task 6 | 480 | 320 | MC68000 wins by 33% |
| Task 8 | 320 | 200 | MC68000 wins by 37% |

### 5.4 Execution Cycles Comparison

Using estimated CPI (SPARC: 1.8, MC68000: 10):

| Task | SPARC Cycles | MC68000 Cycles | Winner |
|------|--------------|----------------|--------|
| Task 1 | 133 | 640 | SPARC (4.8× faster) |
| Task 6 | 333 | 1440 | SPARC (4.3× faster) |
| Task 8 | 154 | 590 | SPARC (3.8× faster) |

### 5.5 Performance Charts

#### Instruction Count Chart
```
Task 1  ████████████████████░░░░░  SPARC: 74
        ████████████████░░░░░░░░░  MC68000: 64

Task 6  ████████████████████████████████████████  SPARC: 185
        ████████████████████████████████░░░░░░░░  MC68000: 144

Task 8  ████████████████████░░░░░  SPARC: 77
        ███████████████░░░░░░░░░░  MC68000: 59
```

#### Memory Access Chart
```
Task 1  ████████████░░░░░░░░  SPARC: 37
        ██████████░░░░░░░░░░  MC68000: 30

Task 6  █████████████████░░░  SPARC: 50
        ██████████░░░░░░░░░░  MC68000: 31

Task 8  ███████████░░░░░░░░░  SPARC: 33
        ██░░░░░░░░░░░░░░░░░░  MC68000: 5
```

---

## 6. Conclusion

### 6.1 Key Findings

| Metric | Winner | Margin |
|--------|--------|--------|
| Instruction Count | MC68000 | 14-23% fewer |
| Memory Accesses | MC68000 | 19-85% fewer |
| Code Size | MC68000 | 33-37% smaller |
| Execution Speed | SPARC | 3.8-4.8× faster |

### 6.2 Architectural Advantages

#### SPARC (RISC) Advantages:
1. Lower cycles per instruction (CPI)
2. Efficient pipelining due to fixed instruction length
3. Large register file reduces memory traffic
4. Simpler hardware enables higher clock speeds
5. Better for high-performance computing

#### MC68000 (CISC) Advantages:
1. Compact code size
2. Fewer instructions for same task
3. Rich addressing modes for flexible programming
4. Hardware multiply/divide support
5. Better for memory-constrained systems

### 6.3 Application Domains

| Architecture | Best Suited For |
|--------------|-----------------|
| **SPARC (RISC)** | Servers, high-performance computing, real-time systems, mobile devices |
| **MC68000 (CISC)** | Embedded systems, memory-constrained applications, legacy systems |

### 6.4 Modern Relevance

Modern processors (Intel x86-64, Apple M-series) combine:
- **CISC-like ISA** for backward compatibility and code density
- **RISC-like execution** (micro-ops, deep pipelines) for performance

This hybrid approach offers the best of both worlds.

---

## 7. References

1. SPARC Architecture Manual, Version 8, Sun Microsystems
2. MC68000 Programmer's Reference Manual, Motorola
3. Patterson, D.A. & Hennessy, J.L. (2020). Computer Organization and Design (RISC-V Edition)
4. Stallings, W. (2021). Computer Organization and Architecture
5. Easy68K Simulator Documentation: http://www.easy68k.com/
6. SPARC Instruction Set Reference

---

## 8. Appendices

### Appendix A: Complete Source Code

All source code files are included in the project directory:
- `SPARC/task1_sum_max.s`
- `SPARC/task6_sum_average.s`
- `SPARC/task8_factorial.s`
- `MC68000/task1_sum_max.asm`
- `MC68000/task6_sum_average.asm`
- `MC68000/task8_factorial.asm`

### Appendix B: Testing Results

| Task | Test Input | Expected Output | SPARC | MC68000 |
|------|------------|-----------------|-------|---------|
| 1 | 10, 20, 30, 40, 50 | Sum=150, Max=50 | ✓ | ✓ |
| 6 | N=5, {1,2,3,4,5} | Sum=15, Avg=3 | ✓ | ✓ |
| 8 | n=7 | 5040 | ✓ | ✓ |

### Appendix C: Simulator Information

- **SPARC**: GSPARC or CPUlator
- **MC68000**: Easy68K (recommended for Windows)

---

*Report prepared for CSC302 Computer Architecture - Complex Computing Problem*
*University of Engineering and Technology, New Campus, Lahore*
