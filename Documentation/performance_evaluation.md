# Performance Evaluation

## SPARC (RISC) vs MC68000 (CISC) Performance Comparison

---

## 1. Performance Metrics Overview

The following metrics are used to evaluate and compare both architectures:

1. **Instruction Count** - Total number of instructions executed
2. **Memory Accesses** - Number of memory read/write operations
3. **Code Size** - Total bytes of program code
4. **Cycles Per Instruction (CPI)** - Average clock cycles per instruction
5. **Total Execution Cycles** - Instruction Count × CPI

---

## 2. Task 1: Sum and Maximum of 5 Integers

### Instruction Count Analysis

| Phase | SPARC Instructions | MC68000 Instructions |
|-------|-------------------|---------------------|
| Initialization | 6 | 4 |
| Input Loop (×5) | 45 (9×5) | 40 (8×5) |
| Sum Computation | (included in loop) | (included in loop) |
| Maximum Finding | 15 (3×5) | 10 (2×5) |
| Output Display | 8 | 10 |
| **Total** | **74** | **64** |

### Memory Access Analysis

| Operation | SPARC | MC68000 |
|-----------|-------|---------|
| Input reads (I/O) | 5 | 5 |
| Array stores | 5 | 5 |
| Array loads | 5 | 0* |
| Variable accesses | 10 | 6 |
| String/Prompt loads | 12 | 14 |
| **Total Memory Accesses** | **37** | **30** |

*MC68000 uses registers more efficiently with auto-increment addressing

### Code Size Comparison

| Metric | SPARC | MC68000 |
|--------|-------|---------|
| Code Size (bytes) | 296 (74×4) | ~180 (variable) |
| Data Size (bytes) | 64 | 60 |
| **Total Size** | **360 bytes** | **~240 bytes** |

---

## 3. Task 6: Sum and Average of N Integers (N=10 example)

### Instruction Count Analysis

| Phase | SPARC Instructions | MC68000 Instructions |
|-------|-------------------|---------------------|
| Get N & Validation | 12 | 8 |
| Initialization | 5 | 4 |
| Input Loop (×N) | 15×N | 12×N |
| Division Operation | 8 (function call) | 4 (DIVS instruction) |
| Output Display | 10 | 12 |
| **Total (N=10)** | **185** | **144** |

### Memory Access Analysis (N=10)

| Operation | SPARC | MC68000 |
|-----------|-------|---------|
| Input reads (I/O) | 11 | 11 |
| Array stores | 10 | 10 |
| Array loads | 10 | 0 |
| Division operands | 4 | 2 |
| Variable accesses | 15 | 8 |
| **Total Memory Accesses** | **50** | **31** |

### Division Operation Comparison

| Aspect | SPARC | MC68000 |
|--------|-------|---------|
| Division Method | `.div` library call | `DIVS.W` instruction |
| Instructions Needed | 6-8 | 1-2 |
| Function Call Overhead | Yes | No |
| Cycles | ~40-60 | ~140 (single instruction) |

---

## 4. Task 8: Factorial Computation

### Instruction Count Analysis (for n=7: 7! = 5040)

| Phase | SPARC Instructions | MC68000 Instructions |
|-------|-------------------|---------------------|
| Input & Validation | 15 | 12 |
| Initialization | 4 | 3 |
| Multiply Loop (×6) | 48 (8×6) | 30 (5×6) |
| Output Display | 10 | 14 |
| **Total** | **77** | **59** |

### Memory Access Analysis

| Operation | SPARC | MC68000 |
|-----------|-------|---------|
| Input reads (I/O) | 1 | 1 |
| Multiplication calls | 6 (×2 accesses each) | 0 |
| Variable accesses | 8 | 4 |
| Stack operations | 12 | 0 |
| **Total Memory Accesses** | **33** | **5** |

### Multiplication Comparison

| Aspect | SPARC | MC68000 |
|--------|-------|---------|
| Multiplication Method | `.mul` library call | `MULU.W` instruction |
| Instructions per multiply | 4-6 | 1 |
| Stack usage | Yes (save/restore) | No |
| Cycles per multiply | ~30-40 | ~70 (single instruction) |

---

## 5. Summary Comparison Tables

### Instruction Count Summary

| Task | SPARC | MC68000 | Difference | Winner |
|------|-------|---------|------------|--------|
| Task 1 (5 integers) | 74 | 64 | -10 | MC68000 |
| Task 6 (N=10) | 185 | 144 | -41 | MC68000 |
| Task 8 (n=7) | 77 | 59 | -18 | MC68000 |

### Memory Access Summary

| Task | SPARC | MC68000 | Difference | Winner |
|------|-------|---------|------------|--------|
| Task 1 | 37 | 30 | -7 | MC68000 |
| Task 6 (N=10) | 50 | 31 | -19 | MC68000 |
| Task 8 | 33 | 5 | -28 | MC68000 |

### Code Size Summary

| Task | SPARC (bytes) | MC68000 (bytes) | Winner |
|------|---------------|-----------------|--------|
| Task 1 | ~360 | ~240 | MC68000 |
| Task 6 | ~480 | ~320 | MC68000 |
| Task 8 | ~320 | ~200 | MC68000 |

---

## 6. Performance Charts

### Chart 1: Instruction Count Comparison

```
Instruction Count by Task
═══════════════════════════════════════════════════════════════════

Task 1    ████████████████████████████████████░░░░░░░░░░░  SPARC: 74
(5 ints)  ██████████████████████████████░░░░░░░░░░░░░░░░░  MC68000: 64

Task 6    ███████████████████████████████████████████████  SPARC: 185
(N=10)    ████████████████████████████████████░░░░░░░░░░░  MC68000: 144

Task 8    ███████████████████████████████████░░░░░░░░░░░░  SPARC: 77
(n=7)     ████████████████████████████░░░░░░░░░░░░░░░░░░░  MC68000: 59

          0    25    50    75    100   125   150   175   200
```

### Chart 2: Memory Access Comparison

```
Memory Accesses by Task
═══════════════════════════════════════════════════════════════════

Task 1    █████████████████████████████████████░░░░░░░░░░  SPARC: 37
          ██████████████████████████████░░░░░░░░░░░░░░░░░  MC68000: 30

Task 6    ██████████████████████████████████████████████████  SPARC: 50
          ███████████████████████████████░░░░░░░░░░░░░░░░░  MC68000: 31

Task 8    █████████████████████████████████░░░░░░░░░░░░░░  SPARC: 33
          █████░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░  MC68000: 5

          0    10    20    30    40    50    60
```

### Chart 3: Code Size Comparison (bytes)

```
Code Size by Task (bytes)
═══════════════════════════════════════════════════════════════════

Task 1    ████████████████████████████████████████████████  SPARC: 360
          ████████████████████████████████░░░░░░░░░░░░░░░░  MC68000: 240

Task 6    ████████████████████████████████████████████████████  SPARC: 480
          ████████████████████████████████████░░░░░░░░░░░░░░  MC68000: 320

Task 8    ██████████████████████████████████████████░░░░░░  SPARC: 320
          ██████████████████████████░░░░░░░░░░░░░░░░░░░░░░  MC68000: 200

          0    100   200   300   400   500
```

---

## 7. CPI and Total Cycles Analysis

### Estimated CPI (Cycles Per Instruction)

| Instruction Type | SPARC CPI | MC68000 CPI |
|------------------|-----------|-------------|
| Simple ALU ops | 1 | 4-8 |
| Memory Load | 1-2 | 8-16 |
| Memory Store | 1-2 | 8-12 |
| Branch (taken) | 2-3 | 10 |
| Branch (not taken) | 1 | 8 |
| Multiply | 1-5 | 40-70 |
| Divide | 1-37 | 140-160 |
| Function Call | 2-4 | 16-20 |

### Average CPI Comparison

| Architecture | Average CPI | Reasoning |
|--------------|-------------|-----------|
| SPARC | 1.5 - 2.0 | Pipelined, simple instructions |
| MC68000 | 8 - 12 | Complex instructions, microcoded |

### Total Execution Cycles (Estimated)

| Task | SPARC Cycles | MC68000 Cycles | Faster |
|------|--------------|----------------|--------|
| Task 1 | 74 × 1.8 = 133 | 64 × 10 = 640 | SPARC |
| Task 6 | 185 × 1.8 = 333 | 144 × 10 = 1440 | SPARC |
| Task 8 | 77 × 2.0 = 154 | 59 × 10 = 590 | SPARC |

---

## 8. Efficiency Analysis

### Metric: Instructions per Useful Operation

| Operation | SPARC | MC68000 |
|-----------|-------|---------|
| Add two numbers | 3 (load, load, add) | 1 (ADD.L (A0),D1) |
| Compare and branch | 2 | 2 |
| Store result | 1 | 1 |
| Multiply | 4-6 (call overhead) | 1 |
| Divide | 4-8 (call overhead) | 2-3 |

### Memory Bandwidth Utilization

| Architecture | Observation |
|--------------|-------------|
| SPARC | More instructions fetched, but fixed size (efficient bus use) |
| MC68000 | Fewer instructions, but variable size (complex fetch) |

---

## 9. Key Findings

### SPARC (RISC) Advantages:
1. **Lower CPI**: Simple instructions execute faster
2. **Predictable Timing**: Fixed instruction length aids pipelining
3. **Efficient Registers**: Large register file reduces memory access need
4. **Total Cycle Count**: Generally lower despite more instructions

### MC68000 (CISC) Advantages:
1. **Fewer Instructions**: Complex instructions reduce instruction count
2. **Smaller Code Size**: Variable-length encoding is more compact
3. **Fewer Memory Accesses**: Direct memory operands reduce load/store
4. **Hardware Mul/Div**: No function call overhead

---

## 10. Conclusion

| Metric | Winner | Margin |
|--------|--------|--------|
| Instruction Count | MC68000 | 15-25% fewer |
| Memory Accesses | MC68000 | 20-85% fewer |
| Code Size | MC68000 | 30-35% smaller |
| Execution Cycles | SPARC | 4-5× faster |
| Pipeline Efficiency | SPARC | Significantly better |

**Overall Assessment**: 
- **MC68000** excels in code density and instruction efficiency
- **SPARC** excels in execution speed due to simpler, faster instructions
- Modern processors combine best of both: RISC core with CISC-like complex instructions
