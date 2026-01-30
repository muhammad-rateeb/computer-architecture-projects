#==============================================================================
# MIPS Assembly Program - Task 8
# Description: Input positive integer (<=7), compute and display factorial
# Architecture: MIPS (RISC)
# Simulator: QtSpim
# Course: CSC302 Computer Architecture - CCP
#==============================================================================

        .data
# Prompt and output messages
prompt:         .asciiz "Enter a positive integer (1-7): "
result_msg1:    .asciiz "Factorial of "
result_msg2:    .asciiz " = "
error_msg:      .asciiz "Error: Please enter a number between 1 and 7.\n"
newline:        .asciiz "\n"

        .text
        .globl main

main:
#------------------------------------------------------------------------------
# Get input from user (with validation)
#------------------------------------------------------------------------------
get_input:
        # Print prompt
        li      $v0, 4                  # syscall 4 = print string
        la      $a0, prompt
        syscall

        # Read integer from user
        li      $v0, 5                  # syscall 5 = read integer
        syscall
        move    $s0, $v0                # $s0 = input number (n)

        # Validate: 1 <= n <= 7
        li      $t0, 1
        blt     $s0, $t0, invalid_input # If n < 1, error

        li      $t0, 7
        bgt     $s0, $t0, invalid_input # If n > 7, error

        j       compute_factorial       # Valid input, proceed

invalid_input:
        # Print error and retry
        li      $v0, 4
        la      $a0, error_msg
        syscall
        j       get_input               # Retry

#------------------------------------------------------------------------------
# Compute Factorial: n! = n * (n-1) * (n-2) * ... * 1
#------------------------------------------------------------------------------
compute_factorial:
        move    $s1, $s0                # $s1 = counter (starts at n)
        li      $s2, 1                  # $s2 = factorial result (starts at 1)

        # Handle special case n = 1 (factorial is already 1)
        li      $t0, 1
        ble     $s1, $t0, display_result

factorial_loop:
        # Multiply: factorial = factorial * counter
        mul     $s2, $s2, $s1           # factorial *= counter

        # Decrement counter
        subi    $s1, $s1, 1             # counter--

        # Check loop condition: continue if counter > 1
        li      $t0, 1
        bgt     $s1, $t0, factorial_loop

#------------------------------------------------------------------------------
# Display Result
#------------------------------------------------------------------------------
display_result:
        # Print newline
        li      $v0, 4
        la      $a0, newline
        syscall

        # Print "Factorial of "
        li      $v0, 4
        la      $a0, result_msg1
        syscall

        # Print original number
        li      $v0, 1                  # syscall 1 = print integer
        move    $a0, $s0
        syscall

        # Print " = "
        li      $v0, 4
        la      $a0, result_msg2
        syscall

        # Print factorial result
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
# - Instruction Count: ~30 + (6 * n) instructions for factorial loop
# - For n=7: approximately 72 instructions
# - Memory Accesses: Minimal (only for string output)
# - Multiplication: MIPS has hardware MUL instruction
# - Register-intensive computation: All calculation in $s0-$s2
# - Fixed 32-bit instruction format
#
# Factorial Values (for verification):
# 1! = 1, 2! = 2, 3! = 6, 4! = 24, 5! = 120, 6! = 720, 7! = 5040
#==============================================================================
