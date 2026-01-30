*==============================================================================
* MC68000 Assembly Program - Task 6
* Description: Input N integers (N >= 5), compute sum and average
* Architecture: Motorola MC68000 (CISC)
* Simulator: Easy68K
* Course: CSC302 Computer Architecture - CCP
*==============================================================================

        ORG     $1000                   ; Program start address

START:
*------------------------------------------------------------------------------
* Get N from user (with validation N >= 5)
*------------------------------------------------------------------------------
GET_N:
        ; Display prompt for N
        LEA     PROMPT_N,A1             ; Load prompt address
        MOVE.B  #14,D0                  ; Trap #14 = display string
        TRAP    #15                     ; Print prompt

        ; Read N from user
        MOVE.B  #4,D0                   ; Trap #4 = read number into D1.L
        TRAP    #15                     ; Read N, stored in D1.L

        ; Validate N >= 5
        CMP.L   #5,D1                   ; Compare N with 5
        BGE     VALID_N                 ; If N >= 5, proceed

        ; Display error message
        LEA     ERROR_MSG,A1
        MOVE.B  #14,D0
        TRAP    #15
        BRA     GET_N                   ; Retry input

VALID_N:
        MOVE.L  D1,D7                   ; D7 = N (store for later use)
        MOVE.L  D1,D5                   ; D5 = loop counter

*------------------------------------------------------------------------------
* Initialize for input loop
*------------------------------------------------------------------------------
        LEA     NUMBERS,A0              ; A0 = pointer to numbers array
        CLR.L   D3                      ; D3 = sum accumulator
        MOVE.W  #1,D6                   ; D6 = current input number (for display)

*------------------------------------------------------------------------------
* Input Loop: Read N integers from user
*------------------------------------------------------------------------------
INPUT_LOOP:
        ; Display prompt "Enter integer n: "
        LEA     PROMPT_INT,A1           ; Load prompt address
        MOVE.B  #14,D0
        TRAP    #15

        ; Display current number
        MOVE.L  D6,D1                   ; Move counter to D1
        MOVE.B  #3,D0                   ; Trap #3 = display number
        TRAP    #15

        ; Print colon and space
        LEA     COLON,A1
        MOVE.B  #14,D0
        TRAP    #15

        ; Read integer from user
        MOVE.B  #4,D0                   ; Trap #4 = read number
        TRAP    #15                     ; Read integer, stored in D1.L

        ; Store in array
        MOVE.L  D1,(A0)+                ; Store and increment pointer

        ; Add to sum
        ADD.L   D1,D3                   ; sum = sum + current_number

        ; Increment display counter
        ADD.W   #1,D6                   ; counter++

        ; Decrement loop counter and check
        SUB.L   #1,D5                   ; Decrement counter
        BNE     INPUT_LOOP              ; If not zero, continue

*------------------------------------------------------------------------------
* Calculate Average (Integer Division)
* MC68000 uses DIVS (signed) or DIVU (unsigned) instruction
* DIVS.W divides D3 by D7 - quotient in lower word, remainder in upper
*------------------------------------------------------------------------------
        MOVE.L  D3,D4                   ; D4 = sum (copy for division)
        
        ; Perform signed division: D4 / D7
        ; Note: DIVS works with 32-bit / 16-bit = 16-bit quotient
        DIVS.W  D7,D4                   ; D4.L / D7.W -> D4 (quotient in lower word)
        
        ; Extract quotient (lower 16 bits)
        EXT.L   D4                      ; Sign-extend to get proper result
        AND.L   #$0000FFFF,D4           ; Mask to get quotient only

*------------------------------------------------------------------------------
* Display Results
*------------------------------------------------------------------------------
        ; Print newline
        LEA     NEWLINE,A1
        MOVE.B  #14,D0
        TRAP    #15

        ; Display sum message
        LEA     SUM_MSG,A1
        MOVE.B  #14,D0
        TRAP    #15

        ; Display sum value
        MOVE.L  D3,D1                   ; Move sum to D1
        MOVE.B  #3,D0                   ; Display number
        TRAP    #15

        ; Print newline
        LEA     NEWLINE,A1
        MOVE.B  #14,D0
        TRAP    #15

        ; Display average message
        LEA     AVG_MSG,A1
        MOVE.B  #14,D0
        TRAP    #15

        ; Display average value
        MOVE.L  D4,D1                   ; Move average to D1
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
PROMPT_N:   DC.B    'Enter the number of integers (N >= 5): ',0
PROMPT_INT: DC.B    'Enter integer ',0
COLON:      DC.B    ': ',0
SUM_MSG:    DC.B    'Sum = ',0
AVG_MSG:    DC.B    'Average (integer division) = ',0
ERROR_MSG:  DC.B    'Error: N must be >= 5. Please try again.',CR,LF,0
NEWLINE:    DC.B    '',CR,LF,0

        ORG     $2000                   ; Data area
NUMBERS:    DS.L    100                 ; Array for up to 100 long integers

CR          EQU     $0D                 ; Carriage return
LF          EQU     $0A                 ; Line feed

        END     START

*==============================================================================
* Performance Metrics (MC68000 - CISC):
* - Instruction Count: ~50 + (12 * N) instructions
* - Memory Accesses: N reads + N stores + string operations
* - DIVS instruction: Single instruction for division (CISC advantage)
* - Variable instruction length: 2-10 bytes
* - Uses auto-increment addressing mode (A0)+
* - Efficient string handling with Trap #14
* - Hardware division support (DIVS.W) - no function call needed
*==============================================================================
