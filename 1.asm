// Initialize registers

move R1,R0
move R2,R0
move R3,R0
move R5,R0
ADDI R1, #15          // Load numerator (15) into R1
ADDI R2, #4           // Load divisor (4) into R2
MOVE R4, R1           // Copy numerator into remainder (R4)
ADDI R5, #6           // Set loop counter to 6 (for 6-bit division)
SLL R2,R5

SLI R4, #1       // Shift remainder left by 1
SLI R3, #1         // Shift quotient left to make room for new bit
MOVE R6, R4       // Copy remainder into R6 for conditional check
BMI R6, #7  // changed
   
SUB R4, R4, R2    // R4 = R4 - R2 (subtract divisor)
BMI R4, #3 //new
ORI R3, #1   // Set LSB of quotient (R3) to 1
BR #8        // changed

XORI R3,#0 //new
BR #6  //new

ADD R4, R4, R2    // R4 = R4 + R2 (add divisor)
BMI R4, #3 //new
ORI R3,#1 //new
BR #2 //new

XORI R3, #0   // Clear LSB of quotient (R3) to 0

SUBI R5,#1            // Decrement loop counter
BZ R5, #2     // If loop counter reaches 0, finish
BR #-17       // changed

BMI R4, #2   // If remainder < 0, go to CORRECT
BR #3           // Otherwise, end

ADD R4, R4, R2    // Adjust remainder by adding divisor
XORI R3,#0            // Adjust quotient by decrementing it

ADD R3,R3,R0 //display final answer

HALT                  // End of program


// Base address of the array
move R4,R0
Addi R4,#10

// Initialize outer loop: for i = 1 to 9
move R1,R0
ADDI R1, #1           // Start i at 1

OUTER_LOOP:
    // Load key = array[i]
    ADD R5, R4, R1    // R5 = address of array[i]
    LD R2, 0(R5)      // R2 = array[i] (key)
    
    // Initialize inner loop: j = i - 1
    MOVE R3, R1       // Copy i to j
    SUBI R3,#1            // j = i - 1

INNER_LOOP:
    // Check if j >= 0 and array[j] > key
    BMI R3, #10    // If j < 0, go to INSERT_KEY
    
                         // Load array[j]
    ADD R5, R4, R3       // R5 = address of array[j]
    LD R6, 0(R5)         // R6 = array[j]
    
    // Compare array[j] with key
    SLT R7, R6, R2       // R7 = (array[j] < key) ? 1 : 0
    BZ R7, INSERT_KEY    // If key >= array[j], go to INSERT_KEY
    
    // Move array[j] to array[j + 1]
    ADD R5, R4, R3       // R5 = address of array[j]
    ADDI R5,#1               // Move to array[j + 1]
    ST 0(R5), R6         // array[j + 1] = array[j]
    
    SUBI R3,#1               // j--
    BR #-9        // Repeat inner loop

INSERT_KEY:
    // Place key at array[j + 1]
    ADD R5, R4, R3       // R5 = address of array[j]
    ADDI R5,#1               // Move to array[j + 1]
    ST 0(R5), R2         // array[j + 1] = key
    
    // Increment i and check if sorting is complete
    ADDI R1,#1   
    move R8,R0            // i++
    ADDI R8, #10         // Load 10 into R8 to compare with i ******
    SLT R9, R1, R8       // R9 = (i < 10) ? 1 : 0
    BZ R9, #2      // If i >= 10, sorting is done
    BR OUTER_LOOP        // Repeat outer loop

END_SORT:
    HALT                 // Sorting complete

LOAD_SORTED_MEMORY:
    LUI R10, #0x100       // Load base address of the sorted array into R10 (same as R4)
    move R1, R0           // Start with i = 0
    
    // Load and store each sorted element into register R9
LOAD_LOOP:
    ADD R5, R10, R1       // R5 = address of array[i]
    LD R9, 0(R5)          // Load array[i] into R9
    
    ADDI R1,#1   // Increment i
    move R8,R0
    ADDI R8, #10          // Check if we have loaded 10 elements
    SLT R7, R1, R8        // R7 = (i < 10) ? 1 : 0
    BZ R7, END_LOAD       // If i >= 10, stop loading
    
    BR LOAD_LOOP          // Repeat for the next element

END_LOAD:
    HALT          