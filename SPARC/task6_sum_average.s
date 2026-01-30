!==============================================================================
! SPARC Assembly Program - Task 6
! Description: Input N integers (N >= 5), compute sum and average
! Architecture: SPARC (RISC)
! Course: CSC302 Computer Architecture - CCP
!==============================================================================

        .section ".data"
        .align 4

! Prompt and output messages
prompt_n:       .asciz  "Enter the number of integers (N >= 5): "
prompt_int:     .asciz  "Enter integer %d: "
sum_msg:        .asciz  "Sum = %d\n"
avg_msg:        .asciz  "Average (integer division) = %d\n"
error_msg:      .asciz  "Error: N must be >= 5. Please try again.\n"
input_fmt:      .asciz  "%d"

! Variables
n_count:        .word   0               ! Number of integers (N)
numbers:        .skip   400             ! Array for up to 100 integers
sum:            .word   0               ! Sum of all numbers
average:        .word   0               ! Average (integer division)

        .section ".text"
        .align 4
        .global main

main:
        save    %sp, -112, %sp          ! Create stack frame

get_n:
        ! Prompt for N
        set     prompt_n, %o0           ! Load prompt for N
        call    printf                  ! Print prompt
        nop

        ! Read N from user
        set     input_fmt, %o0          ! Input format
        set     n_count, %o1            ! Address to store N
        call    scanf                   ! Read N
        nop

        ! Load N and validate (N >= 5)
        set     n_count, %l0            ! Get address of n_count
        ld      [%l0], %l1              ! %l1 = N

        cmp     %l1, 5                  ! Check if N >= 5
        bge     valid_n                 ! If valid, continue
        nop

        ! Print error message and retry
        set     error_msg, %o0
        call    printf
        nop
        ba      get_n                   ! Retry input
        nop

valid_n:
        ! Initialize for input loop
        mov     1, %l2                  ! %l2 = loop counter (1 to N)
        mov     0, %l3                  ! %l3 = sum accumulator
        set     numbers, %l4            ! %l4 = pointer to array

input_loop:
        ! Print prompt for current integer
        set     prompt_int, %o0         ! Load prompt format
        mov     %l2, %o1                ! Pass counter
        call    printf                  ! Print prompt
        nop

        ! Read integer from user
        set     input_fmt, %o0          ! Input format
        mov     %l4, %o1                ! Current array position
        call    scanf                   ! Read integer
        nop

        ! Load entered number and add to sum
        ld      [%l4], %l5              ! %l5 = current number
        add     %l3, %l5, %l3           ! sum += current_number

        ! Advance to next array position
        add     %l4, 4, %l4             ! Move pointer by 4 bytes

        ! Increment counter and check condition
        add     %l2, 1, %l2             ! counter++
        cmp     %l2, %l1                ! Compare counter with N
        ble     input_loop              ! If counter <= N, continue
        nop

        ! Calculate average using integer division
        ! SPARC uses SDIV for signed division
        mov     %l3, %o0                ! Dividend (sum) in %o0
        mov     %l1, %o1                ! Divisor (N) in %o1
        call    .div                    ! Call division routine
        nop
        mov     %o0, %l6                ! %l6 = average = sum / N

        ! Display sum
        set     sum_msg, %o0            ! Sum message format
        mov     %l3, %o1                ! Pass sum
        call    printf                  ! Print sum
        nop

        ! Display average
        set     avg_msg, %o0            ! Average message format
        mov     %l6, %o1                ! Pass average
        call    printf                  ! Print average
        nop

        ! Exit program
        mov     0, %o0                  ! Return code 0
        call    exit                    ! Exit
        nop

        ret                             ! Return
        restore                         ! Restore window

!==============================================================================
! Performance Metrics (SPARC - RISC):
! - Instruction Count: ~45 + (15 * N) instructions
! - Memory Accesses: N reads for input + N stores + N loads + validation reads
! - Division: Requires function call (.div) - SPARC has limited HW division
! - Fixed 32-bit instruction width
! - Efficient register usage: %l1-%l6 for local variables
!==============================================================================
