!==============================================================================
! SPARC Assembly Program - Task 1
! Description: Input 5 integers, compute sum and maximum
! Architecture: SPARC (RISC)
! Course: CSC302 Computer Architecture - CCP
!==============================================================================

        .section ".data"
        .align 4

! Prompt and output messages
prompt:     .asciz  "Enter integer %d: "
sum_msg:    .asciz  "Sum = %d\n"
max_msg:    .asciz  "Maximum = %d\n"
newline:    .asciz  "\n"
input_fmt:  .asciz  "%d"

! Variables
count:      .word   5                   ! Number of integers to input
numbers:    .skip   20                  ! Array to store 5 integers (5 * 4 bytes)
sum:        .word   0                   ! Variable to store sum
maximum:    .word   0                   ! Variable to store maximum

        .section ".text"
        .align 4
        .global main

main:
        save    %sp, -112, %sp          ! Create stack frame

        ! Initialize loop counter
        mov     1, %l0                  ! %l0 = loop counter (1 to 5)
        mov     0, %l1                  ! %l1 = sum accumulator
        set     numbers, %l2            ! %l2 = pointer to numbers array
        mov     0, %l3                  ! %l3 = maximum value

input_loop:
        ! Print prompt "Enter integer n: "
        set     prompt, %o0             ! Load prompt format string
        mov     %l0, %o1                ! Pass counter as argument
        call    printf                  ! Call printf
        nop

        ! Read integer from user
        set     input_fmt, %o0          ! Load input format string
        add     %l2, 0, %o1             ! Address to store input
        call    scanf                   ! Call scanf
        nop

        ! Load the entered number
        ld      [%l2], %l4              ! %l4 = current number

        ! Add to sum
        add     %l1, %l4, %l1           ! sum = sum + current_number

        ! Check if first number or greater than maximum
        cmp     %l0, 1                  ! Is this the first number?
        be      set_max                 ! If yes, set as maximum
        nop
        
        cmp     %l4, %l3                ! Compare current with maximum
        ble     skip_max                ! If current <= max, skip
        nop

set_max:
        mov     %l4, %l3                ! Update maximum

skip_max:
        ! Move to next array position
        add     %l2, 4, %l2             ! Increment array pointer by 4 bytes
        
        ! Increment counter and check loop condition
        add     %l0, 1, %l0             ! counter++
        cmp     %l0, 5                  ! Compare with 5
        ble     input_loop              ! If counter <= 5, continue loop
        nop

        ! Display sum
        set     sum_msg, %o0            ! Load sum message format
        mov     %l1, %o1                ! Pass sum value
        call    printf                  ! Print sum
        nop

        ! Display maximum
        set     max_msg, %o0            ! Load max message format
        mov     %l3, %o1                ! Pass maximum value
        call    printf                  ! Print maximum
        nop

        ! Exit program
        mov     0, %o0                  ! Return code 0
        call    exit                    ! Exit program
        nop

        ret                             ! Return from main
        restore                         ! Restore previous window

!==============================================================================
! Performance Metrics (SPARC - RISC):
! - Instruction Count: ~50-60 instructions per execution
! - Memory Accesses: 5 reads for input + 5 stores + 5 loads for processing
! - Fixed instruction length: 32 bits (4 bytes)
! - Register-based operations: Uses %l0-%l4 local registers
! - Load-Store Architecture: Memory accessed only via LD/ST instructions
!==============================================================================
