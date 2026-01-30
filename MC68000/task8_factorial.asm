*==============================================================================
* MC68000 Assembly Program - Task 8
* Description: Input positive integer (<=7), compute and display factorial
* Architecture: Motorola MC68000 (CISC)
* Simulator: Easy68K
* Course: CSC302 Computer Architecture - CCP
*==============================================================================

        ORG     $1000                   ; Program start address

START:
*------------------------------------------------------------------------------
* Get input from user (with validation 1 <= n <= 7)
*------------------------------------------------------------------------------
GET_INPUT:
        ; Display prompt
        LEA     PROMPT,A1               ; Load prompt address
        MOVE.B  #14,D0                  ; Trap #14 = display string
        TRAP    #15                     ; Print prompt

        ; Read integer from user
        MOVE.B  #4,D0                   ; Trap #4 = read number into D1.L
        TRAP    #15                     ; Read input, stored in D1.L

        ; Validate input: 1 <= n <= 7
        CMP.L   #1,D1                   ; Check if n >= 1
        BLT     INVALID                 ; If n < 1, error

        CMP.L   #7,D1                   ; Check if n <= 7
        BGT     INVALID                 ; If n > 7, error

        BRA     VALID_INPUT             ; Input is valid

INVALID:
        ; Display error message
        LEA     ERROR_MSG,A1
        MOVE.B  #14,D0
        TRAP    #15
        BRA     GET_INPUT               ; Retry

VALID_INPUT:
        MOVE.L  D1,D7                   ; D7 = original input (save for display)

*------------------------------------------------------------------------------
* Compute Factorial
* factorial = n! = n * (n-1) * (n-2) * ... * 1
* Using MULU instruction (unsigned multiply)
*------------------------------------------------------------------------------
        MOVE.L  #1,D3                   ; D3 = factorial result (starts at 1)
        MOVE.L  D1,D2                   ; D2 = counter (starts at n)

        ; Handle special case: 0! = 1 and 1! = 1
        CMP.L   #1,D2                   ; If n <= 1
        BLE     DISPLAY_RESULT          ; factorial is already 1

FACTORIAL_LOOP:
        ; Multiply: factorial = factorial * counter
        ; MULU.W multiplies two 16-bit values to get 32-bit result
        MULU.W  D2,D3                   ; D3 = D3 * D2 (result in D3.L)

        ; Decrement counter
        SUB.L   #1,D2                   ; counter--

        ; Check if counter > 1
        CMP.L   #1,D2                   ; Compare counter with 1
        BGT     FACTORIAL_LOOP          ; If counter > 1, continue

*------------------------------------------------------------------------------
* Display Results
*------------------------------------------------------------------------------
DISPLAY_RESULT:
        ; Print newline
        LEA     NEWLINE,A1
        MOVE.B  #14,D0
        TRAP    #15

        ; Display "Factorial of "
        LEA     RESULT_MSG1,A1
        MOVE.B  #14,D0
        TRAP    #15

        ; Display original number
        MOVE.L  D7,D1                   ; Move original input to D1
        MOVE.B  #3,D0                   ; Trap #3 = display number
        TRAP    #15

        ; Display " = "
        LEA     EQUALS,A1
        MOVE.B  #14,D0
        TRAP    #15

        ; Display factorial result
        MOVE.L  D3,D1                   ; Move factorial to D1
        MOVE.B  #3,D0                   ; Display number
        TRAP    #15

        ; Print final newline
        LEA     NEWLINE,A1
        MOVE.B  #14,D0
        TRAP    #15

*------------------------------------------------------------------------------
* Exit Program
*------------------------------------------------------------------------------
        MOVE.B  #9,D0                   ; Trap #9 = halt simulator
        TRAP    #15

*------------------------------------------------------------------------------
* Data Section
*------------------------------------------------------------------------------
PROMPT:     DC.B    'Enter a positive integer (1-7): ',0
RESULT_MSG1: DC.B   'Factorial of ',0
EQUALS:     DC.B    ' = ',0
ERROR_MSG:  DC.B    'Error: Please enter a number between 1 and 7.',CR,LF,0
NEWLINE:    DC.B    '',CR,LF,0

CR          EQU     $0D                 ; Carriage return
LF          EQU     $0A                 ; Line feed

        END     START

*==============================================================================
* Performance Metrics (MC68000 - CISC):
* - Instruction Count: ~35 + (5 * n) instructions for factorial loop
* - For n=7: approximately 70 instructions
* - Memory Accesses: Minimal - mostly register operations
* - MULU instruction: Hardware multiplication (no function call needed)
* - Variable instruction length: 2-10 bytes
* - Uses D2, D3, D7 data registers efficiently
*
* Factorial Values (for verification):
* 1! = 1, 2! = 2, 3! = 6, 4! = 24, 5! = 120, 6! = 720, 7! = 5040
*
* CISC Advantage: MULU is a single instruction for multiplication
* vs RISC which typically requires function call or multiple instructions
*==============================================================================
