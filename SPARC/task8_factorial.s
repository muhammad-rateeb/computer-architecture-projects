!==============================================================================
! SPARC Assembly Program - Task 8
! Description: Input positive integer (<=7), compute and display factorial
! Architecture: SPARC (RISC)
! Course: CSC302 Computer Architecture - CCP
!==============================================================================

        .section ".data"
        .align 4

! Prompt and output messages
prompt:         .asciz  "Enter a positive integer (1-7): "
result_msg:     .asciz  "Factorial of %d = %d\n"
error_msg:      .asciz  "Error: Please enter a number between 1 and 7.\n"
input_fmt:      .asciz  "%d"

! Variables
number:         .word   0               ! Input number
factorial:      .word   1               ! Result (factorial value)

        .section ".text"
        .align 4
        .global main

main:
        save    %sp, -112, %sp          ! Create stack frame

get_input:
        ! Prompt user for input
        set     prompt, %o0             ! Load prompt string
        call    printf                  ! Print prompt
        nop

        ! Read integer from user
        set     input_fmt, %o0          ! Input format
        set     number, %o1             ! Address to store input
        call    scanf                   ! Read input
        nop

        ! Load and validate input (1 <= n <= 7)
        set     number, %l0             ! Get address of number
        ld      [%l0], %l1              ! %l1 = input number

        cmp     %l1, 1                  ! Check if n >= 1
        bl      invalid_input           ! If n < 1, error
        nop

        cmp     %l1, 7                  ! Check if n <= 7
        bg      invalid_input           ! If n > 7, error
        nop

        ba      compute_factorial       ! Valid input, proceed
        nop

invalid_input:
        ! Print error and retry
        set     error_msg, %o0
        call    printf
        nop
        ba      get_input               ! Retry
        nop

compute_factorial:
        ! Initialize factorial computation
        ! factorial = n! = n * (n-1) * (n-2) * ... * 1
        
        mov     %l1, %l2                ! %l2 = counter (starts at n)
        mov     1, %l3                  ! %l3 = factorial result (starts at 1)

        ! Handle special case n = 0 or n = 1
        cmp     %l1, 1                  ! If n <= 1
        ble     display_result          ! factorial is already 1
        nop

factorial_loop:
        ! Multiply: factorial = factorial * counter
        ! SPARC uses SMUL for signed multiplication
        mov     %l3, %o0                ! First operand
        mov     %l2, %o1                ! Second operand
        call    .mul                    ! Call multiplication routine
        nop
        mov     %o0, %l3                ! Store result back in %l3

        ! Decrement counter
        sub     %l2, 1, %l2             ! counter--

        ! Check loop condition
        cmp     %l2, 1                  ! Is counter > 1?
        bg      factorial_loop          ! If yes, continue
        nop

display_result:
        ! Display result: "Factorial of n = result"
        set     result_msg, %o0         ! Result message format
        mov     %l1, %o1                ! Original number
        mov     %l3, %o2                ! Factorial result
        call    printf                  ! Print result
        nop

        ! Exit program
        mov     0, %o0                  ! Return code 0
        call    exit                    ! Exit
        nop

        ret                             ! Return
        restore                         ! Restore window

!==============================================================================
! Performance Metrics (SPARC - RISC):
! - Instruction Count: ~30 + (8 * n) instructions for factorial loop
! - For n=7: approximately 86 instructions
! - Memory Accesses: 1 read for input, minimal memory operations
! - Multiplication: Requires .mul call (SPARC V8 uses software multiplication)
! - Register-intensive computation: All calculation in registers
! - Fixed 32-bit instruction format
!
! Factorial Values (for verification):
! 1! = 1, 2! = 2, 3! = 6, 4! = 24, 5! = 120, 6! = 720, 7! = 5040
!==============================================================================
