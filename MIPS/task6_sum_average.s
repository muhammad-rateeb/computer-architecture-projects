#==============================================================================
# MIPS Assembly Program - Task 6
# Description: Input N integers (N >= 5), compute sum and average
# Architecture: MIPS (RISC)
# Simulator: QtSpim
# Course: CSC302 Computer Architecture - CCP
#==============================================================================

        .data
# Prompt and output messages
prompt_n:       .asciiz "Enter the number of integers (N >= 5): "
prompt_int:     .asciiz "Enter integer "
colon:          .asciiz ": "
sum_msg:        .asciiz "Sum = "
avg_msg:        .asciiz "Average (integer division) = "
error_msg:      .asciiz "Error: N must be >= 5. Please try again.\n"
newline:        .asciiz "\n"

# Variables
numbers:        .space  400             # Array for up to 100 integers

        .text
        .globl main

main:
#------------------------------------------------------------------------------
# Get N from user (with validation)
#------------------------------------------------------------------------------
get_n:
        # Print prompt for N
        li      $v0, 4                  # syscall 4 = print string
        la      $a0, prompt_n
        syscall

        # Read N from user
        li      $v0, 5                  # syscall 5 = read integer
        syscall
        move    $s0, $v0                # $s0 = N (number of integers)

        # Validate N >= 5
        li      $t0, 5
        bge     $s0, $t0, valid_n       # If N >= 5, continue

        # Print error message and retry
        li      $v0, 4
        la      $a0, error_msg
        syscall
        j       get_n                   # Retry input

valid_n:
#------------------------------------------------------------------------------
# Initialize for input loop
#------------------------------------------------------------------------------
        li      $s1, 1                  # $s1 = loop counter (1 to N)
        li      $s2, 0                  # $s2 = sum accumulator
        la      $s3, numbers            # $s3 = pointer to array

#------------------------------------------------------------------------------
# Input Loop: Read N integers from user
#------------------------------------------------------------------------------
input_loop:
        # Print "Enter integer "
        li      $v0, 4
        la      $a0, prompt_int
        syscall

        # Print current number
        li      $v0, 1                  # syscall 1 = print integer
        move    $a0, $s1
        syscall

        # Print ": "
        li      $v0, 4
        la      $a0, colon
        syscall

        # Read integer from user
        li      $v0, 5                  # syscall 5 = read integer
        syscall                         # Result in $v0

        # Store in array
        sw      $v0, 0($s3)             # Store at current position
        addi    $s3, $s3, 4             # Move pointer by 4 bytes

        # Add to sum
        add     $s2, $s2, $v0           # sum += current_number

        # Increment counter and check condition
        addi    $s1, $s1, 1             # counter++
        ble     $s1, $s0, input_loop    # If counter <= N, continue

#------------------------------------------------------------------------------
# Calculate Average (integer division)
#------------------------------------------------------------------------------
        # MIPS has built-in DIV instruction
        div     $s2, $s0                # LO = sum / N, HI = sum % N
        mflo    $s4                     # $s4 = average (quotient)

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
        li      $v0, 1
        move    $a0, $s2
        syscall

        # Print newline
        li      $v0, 4
        la      $a0, newline
        syscall

        # Print "Average = "
        li      $v0, 4
        la      $a0, avg_msg
        syscall

        # Print average value
        li      $v0, 1
        move    $a0, $s4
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
# - Instruction Count: ~45 + (15 * N) instructions
# - Memory Accesses: N stores for input array
# - Division: MIPS has hardware DIV instruction (faster than SPARC)
# - Fixed 32-bit instruction width
# - Efficient register usage: $s0-$s4 for preserved values
# - Uses syscalls for I/O (simpler than C library calls)
#==============================================================================
