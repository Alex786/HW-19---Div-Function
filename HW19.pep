; Alexander
         BR      main        
dividend:.BLOCK  2           ; global / #2d - number to be divided
divisor: .BLOCK  2           ; global / #2d - number to divide by

; =============================================
; int divide(int x, int y)
; Parameters:
;   x - dividend
;   y - divisor
; Local variables:
;   quotient - count of subtractions
; Return value:
;   quotient

quotient:.EQUATE 0           ; local variable #2d
y:       .EQUATE 4           ; parameter #2d (divisor)
x:       .EQUATE 6           ; parameter #2d (dividend)
retVal:  .EQUATE 8           ; return value #2d

divide:  SUBSP   2,i         ; allocate local #quotient

         LDWA    0,i         ; quotient = 0
         STWA    quotient,s  

divLoop: LDWA    x,s         ; while (x > y)
         CPWA    y,s         
         BRLT    divDone     

         LDWA    x,s         ; x = x - y
         SUBA    y,s         
         STWA    x,s         

         LDWA    quotient,s  ; quotient++
         ADDA    1,i         
         STWA    quotient,s  

         BR      divLoop     

divDone: LDWA    quotient,s  ; return quotient
         STWA    retVal,s    

         ADDSP   2,i         ; deallocate local #quotient
         RET                 

main:    DECI    dividend,d  ; read dividend
         DECI    divisor,d   ; read divisor

         SUBSP   2,i         ; allocate space for return value #retVal

         SUBSP   2,i         ; push dividend parameter #x
         LDWA    dividend,d  
         STWA    0,s         

         SUBSP   2,i         ; push divisor parameter #y
         LDWA    divisor,d   
         STWA    0,s         

         CALL    divide      ; call the function

         ADDSP   4,i         ; pop parameters #y and #x

         DECO    0,s         ; print the return value
         ADDSP   2,i         ; pop return value #retVal

         STOP                
         .END                  
