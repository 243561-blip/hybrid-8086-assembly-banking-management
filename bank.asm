; Directives
;==============================

.MODEL SMALL
.STACK 100H
SMART         ; AUTOMATICALLY FIXES JUMP OUT OF RANGE ERRORS FOR TASM
.DATA

;============================================
;  ALL VERIABLES AND MESSAGES ARE DEFINED HERE|
;==============================================

MSG_TITLE DB ' ===  Bank Management System  ====' , 13 , 10 , '$'
MSG_MENUE   DB '1.  Create  Account' , 13 , 10
            DB '2.  Deposit Money' , 13 ,10 
            DB '3   Withdraw Money' ,13 ,10 
            DB '4.  Check Balance' ,13 , 10 
            DB '5.  Exit' , 13, 10
            DB '  ENTER CHOICE :  $'

MSG_DEPOSIT DB 'ENTER DEPOSIT AMOUNT :  $'
MSG_WITHDRAW DB ' ENTER WITHDRAW AMOUNT :  $'
MSG_BALANCE DB 'YOUR BALANCE  :  $'
MSG_INSUF DB 'Insufficient Funds !! :  ' ,13 ,10 , '$' 
MSG_OK DB 'Transaction Successful' , 13 , 10 , '$'
MSG_CREATE DB 'AcCount Created !! ' , 13 , 10 , '$'
MSG_NEWLINE DB 13 , 10 , '$'

;====================================
;   ACCOUNT DATA
;===================================

Acc_Balance DW 0000H
Acc_ID DW 1001H
INPUT_BUffer DB 6 DUP(0)
Temp_Num DW 0
Digit_Buffer DB 6 DUP('$')

;===============================
;   CODE  SEGMENT 
;===============================

.CODE    
PRINT MACRO MSG  
    LEA DX , MSG
    MOV AH , 09H
    INT 21H
ENDM

;================================
;   MAIN PROCEDURE
;=============================
MAIN  PROC
    MOV AX , @DATA
    MOV DS , AX

MENU_LOOP:
   CALL CLEAR_SCREEN  
   PRINT MSG_TITLE    
   PRINT MSG_MENUE    
    
    MOV AH , 01H
    INT 21H

    CMP AL , '1'    
    JE JUMP_CREATE
    CMP AL , '2'
    JE JUMP_DEPOSIT
    CMP AL , '3'
    JE JUMP_WITHDRAW
    CMP AL , '4'
    JE JUMP_BALANCE
    CMP AL , '5'
    JE JUMP_EXIT

    JMP MENU_LOOP  

;--- Intermediate Jumps to fix "Out of Range" ---
JUMP_CREATE: JMP CRAETE_ACC
JUMP_DEPOSIT: JMP DEPOSIT
JUMP_WITHDRAW: JMP WITHDRAW
JUMP_BALANCE: JMP CHECK_BALANCE
JUMP_EXIT: JMP EXIT_PROG

;===========================================
;     CREATE ACC : PROCEDURE
;========================================

CRAETE_ACC :
   PRINT MSG_NEWLINE
   MOV Acc_Balance , 0
   PRINT MSG_CREATE
   CALL WAIT_KEY      
   JMP MENU_LOOP

;========================================
;   DEPOSIT MONEY
;===================================
DEPOSIT:
  PRINT MSG_NEWLINE
  PRINT MSG_DEPOSIT
  CALL READ_NUMBER   
  ADD Acc_Balance , AX    
  PRINT MSG_OK
  CALL WAIT_KEY
  JMP MENU_LOOP

;=======================================
;        WITHDRAW  MONEY
;==========================================
WITHDRAW:
    PRINT MSG_NEWLINE
    PRINT MSG_WITHDRAW
    CALL READ_NUMBER
    CMP Acc_Balance , AX  
    JL INSUF_FUNDS       
    SUB Acc_Balance , AX 
    PRINT MSG_OK
    JMP DONE_WITHDRAW
INSUF_FUNDS:
  PRINT MSG_INSUF
DONE_WITHDRAW:
  CALL WAIT_KEY
  JMP MENU_LOOP

;====================================
;  PROCEDURE  BALANCE CHECK
;==================================
CHECK_BALANCE:
   PRINT MSG_NEWLINE
   PRINT MSG_BALANCE
   MOV AX , Acc_Balance  
   CALL PRINT_NUMBER   
   PRINT MSG_NEWLINE
   CALL WAIT_KEY
   JMP MENU_LOOP

EXIT_PROG:
  MOV AH , 4CH
  MOV AL ,00H
  INT 21H
MAIN ENDP

 ;====================================
 ;SUB PROCEDURE : READ NUMBER
 ;===============================================
 READ_NUMBER PROC
    PUSH BX     
    PUSH CX      
    MOV BX , 0  
READ_LOOP:
   MOV AH , 01H  
   INT 21H
   CMP AL , 13    
   JE READ_DONE
   CMP AL , '0'   
   JB READ_LOOP
   CMP AL ,'9'
   JA READ_LOOP   
   SUB AL , '0'       
   MOV AH , 0
   PUSH AX
   MOV AX , BX
   MOV CX , 10
   MUL CX
   MOV BX ,AX
   POP AX
   ADD BX ,AX
   JMP READ_LOOP
READ_DONE:
  MOV AX , BX 
  POP CX
  POP BX
  RET      
 READ_NUMBER ENDP

;============================================
;PROCEDURE PRINT NUMBER
;============================================
PRINT_NUMBER  PROC
    PUSH BX
    PUSH CX
    PUSH DX
    MOV BX , 10
    MOV CX ,0
DIV_LOOP:
    MOV DX , 0
    DIV BX
    PUSH DX
    INC CX
    CMP AX , 0
    JNE DIV_LOOP  
PRINT_LOOP:
    POP DX
    ADD DL , '0'
    MOV AH ,02H
    INT 21H
    LOOP PRINT_LOOP
    POP DX
    POP CX
    POP BX
    RET
    PRINT_NUMBER ENDP

;=================================
;  CLEAR SCREEN
;=====================================
CLEAR_SCREEN PROC
    MOV AH , 06H   
    MOV AL ,00H 
    MOV BH , 07H
    MOV CX , 0000H
    MOV DX , 184FH
    INT 10H
    MOV AH ,02H
    MOV BH ,00H 
    MOV DH , 00H 
    MOV DL , 00H 
    INT 10H
    RET
CLEAR_SCREEN ENDP

;============================================
;            WAIT KEY 
;======================================
WAIT_KEY PROC
    PRINT MSG_NEWLINE
    MOV AH ,01H
    INT 21H
    RET
WAIT_KEY ENDP

END MAIN