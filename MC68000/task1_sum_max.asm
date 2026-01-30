*==============================================================================
* MC68000 Assembly Program - Task 1
* Description: Input 5 integers, compute sum and maximum
* Architecture: Motorola MC68000 (CISC)
* Simulator: Easy68K
* Course: CSC302 Computer Architecture - CCP
*==============================================================================

        ORG     $1000                   ; Program start address

START:
*------------------------------------------------------------------------------
* Initialize registers and variables
*------------------------------------------------------------------------------
        LEA     NUMBERS,A0              ; A0 = pointer to numbers array
        CLR.L   D3                      ; D3 = sum accumulator (cleared to 0)
        CLR.L   D4                      ; D4 = maximum value
        MOVE.W  #5,D5                   ; D5 = counter (5 integers)
        MOVE.W  #1,D6                   ; D6 = current input number (for display)

*------------------------------------------------------------------------------
* Input Loop: Read 5 integers from user
*------------------------------------------------------------------------------
INPUT_LOOP:
        ; Display prompt "Enter integer n: "
        LEA     PROMPT,A1               ; Load prompt address
        MOVE.B  #14,D0                  ; Trap #14 = display string
        TRAP    #15                     ; Print prompt

        ; Display current number
        MOVE.L  D6,D1                   ; Move counter to D1
        MOVE.B  #3,D0                   ; Trap #3 = display number in D1.L
        TRAP    #15                     ; Print number

        ; Print colon and space
        LEA     COLON,A1
        MOVE.B  #14,D0
        TRAP    #15

        ; Read integer from user
        MOVE.B  #4,D0                   ; Trap #4 = read number into D1.L
        TRAP    #15                     ; Read integer, stored in D1.L

        ; Store in array
        MOVE.L  D1,(A0)+                ; Store number and increment pointer

        ; Add to sum
        ADD.L   D1,D3                   ; sum = sum + current_number

        ; Check if first number or compare with maximum
        CMP.W   #1,D6                   ; Is this the first number?
        BEQ     SET_MAX                 ; If yes, set as maximum

        CMP.L   D4,D1                   ; Compare current with maximum
        BLE     SKIP_MAX                ; If current <= max, skip

SET_MAX:
        MOVE.L  D1,D4                   ; Update maximum = current

SKIP_MAX:
        ; Increment input counter
        ADD.W   #1,D6                   ; counter++

        ; Decrement loop counter and check
        SUB.W   #1,D5                   ; Decrement counter
        BNE     INPUT_LOOP              ; If not zero, continue loop

*------------------------------------------------------------------------------
* Display Results
*------------------------------------------------------------------------------
        ; Print newline
        LEA     NEWLINE,A1
        MOVE.B  #14,D0
        TRAP    #15

        ; Display sum message
        LEA     SUM_MSG,A1              ; Load "Sum = " message
        MOVE.B  #14,D0
        TRAP    #15

        ; Display sum value
        MOVE.L  D3,D1                   ; Move sum to D1
        MOVE.B  #3,D0                   ; Trap #3 = display number
        TRAP    #15

        ; Print newline
        LEA     NEWLINE,A1
        MOVE.B  #14,D0
        TRAP    #15

        ; Display maximum message
        LEA     MAX_MSG,A1              ; Load "Maximum = " message
        MOVE.B  #14,D0
        TRAP    #15

        ; Display maximum value
        MOVE.L  D4,D1                   ; Move maximum to D1
        MOVE.B  #3,D0                   ; Trap #3 = display number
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
PROMPT:     DC.B    'Enter integer ',0
COLON:      DC.B    ': ',0
SUM_MSG:    DC.B    'Sum = ',0
MAX_MSG:    DC.B    'Maximum = ',0
NEWLINE:    DC.B    '',CR,LF,0

        ORG     $2000                   ; Data area
NUMBERS:    DS.L    5                   ; Array for 5 long integers

CR          EQU     $0D                 ; Carriage return
LF          EQU     $0A                 ; Line feed

        END     START

*==============================================================================
* Performance Metrics (MC68000 - CISC):
* - Instruction Count: ~45-55 instructions
* - Memory Accesses: Frequent - CISC allows memory operands in instructions
* - Variable instruction length: 2-10 bytes per instruction
* - Complex addressing modes: (A0)+ auto-increment used
* - Rich instruction set: ADD.L directly adds to memory
* - Uses D3, D4, D5, D6 data registers and A0 address register
*==============================================================================
