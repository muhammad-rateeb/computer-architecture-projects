#==============================================================================
# MIPS Assembly Program - Task 1
# Description: Input 5 integers, compute sum and maximum
# Architecture: MIPS (RISC)
# Simulator: QtSpim
# Course: CSC302 Computer Architecture - CCP
#==============================================================================

        .data
# Prompt and output messages
prompt:     .asciiz "Enter integer "
colon:      .asciiz ": "
sum_msg:    .asciiz "Sum = "
max_msg:    .asciiz "Maximum = "
newline:    .asciiz "\n"

# Variables
numbers:    .space  20                  # Array to store 5 integers (5 * 4 bytes)

        .text
        .globl main

main:
#------------------------------------------------------------------------------
# Initialize registers
#------------------------------------------------------------------------------
        la      $s0, numbers            # $s0 = pointer to numbers array
        li      $s1, 0                  # $s1 = sum accumulator
        li      $s2, 0                  # $s2 = maximum value
        li      $s3, 1                  # $s3 = loop counter (1 to 5)
        li      $s4, 5                  # $s4 = total count

#------------------------------------------------------------------------------
# Input Loop: Read 5 integers from user
#------------------------------------------------------------------------------
input_loop:
        # Print "Enter integer "
        li      $v0, 4                  # syscall 4 = print string
        la      $a0, prompt
        syscall

        # Print current number
        li      $v0, 1                  # syscall 1 = print integer
        move    $a0, $s3
        syscall

        # Print ": "
        li      $v0, 4
        la      $a0, colon
        syscall

        # Read integer from user
        li      $v0, 5                  # syscall 5 = read integer
        syscall                         # Result stored in $v0

        # Store in array
        sw      $v0, 0($s0)             # Store number at current position
        addi    $s0, $s0, 4             # Increment pointer by 4 bytes

        # Add to sum
        add     $s1, $s1, $v0           # sum = sum + current_number

        # Check if first number or compare with maximum
        li      $t0, 1
        beq     $s3, $t0, set_max       # If first number, set as max
        ble     $v0, $s2, skip_max      # If current <= max, skip

set_max:
        move    $s2, $v0                # Update maximum

skip_max:
        # Increment counter and loop
        addi    $s3, $s3, 1             # counter++
        ble     $s3, $s4, input_loop    # If counter <= 5, continue

#------------------------------------------------------------------------------
# Display Results
#------------------------------------------------------------------------------
        # Print newline
        li      $v0, 4
        la      $a0, newline
        syscall

        # Print "Sum = "
        li      $v0, 4
        la      $a0, sum_msg
        syscall

        # Print sum value
        li      $v0, 1                  # syscall 1 = print integer
        move    $a0, $s1
        syscall

        # Print newline
        li      $v0, 4
        la      $a0, newline
        syscall

        # Print "Maximum = "
        li      $v0, 4
        la      $a0, max_msg
        syscall

        # Print maximum value
        li      $v0, 1
        move    $a0, $s2
        syscall

        # Print newline
        li      $v0, 4
        la      $a0, newline
        syscall

        # Exit program
        li      $v0, 10                 # syscall 10 = exit
        syscall

#==============================================================================
# Performance Metrics (MIPS - RISC):
# - Instruction Count: ~50-60 instructions per execution
# - Memory Accesses: 5 stores for input array
# - Fixed instruction length: 32 bits (4 bytes)
# - Register-based operations: Uses $s0-$s4 saved registers
# - Load-Store Architecture: Memory accessed only via LW/SW instructions
# - MIPS uses syscalls for I/O operations
#==============================================================================
