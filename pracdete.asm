section .data 
menu db "1.Addition",10
     db "2.Subtraction",10
     db "3.Multiplication",10
     db "4.Division",10
     db "5.Exit",10
     db "Enter your choice: ",0
menulen equ $-menu

msg1 db 10,"Enter the First Number: ",0
len1 equ $-msg1

msg2 db 10,"Enter the Second Number: ",0
len2 equ $-msg2

msg3 db 10,"Result = ",0
len3 equ $-msg3

msg8 db 10,"Invalid Choice!",10,0
len8 equ $-msg8

newline db 10,0
nlen equ $-newline

section .bss
a resq 1
b resq 1
c resq 1
choice resb 2
char_buff resb 32

section .text
global _start

%macro WRITE 2
    mov rax,1
    mov rdi,1
    mov rsi,%1
    mov rdx,%2
    syscall
%endmacro

%macro READ 2
    mov rax,0
    mov rdi,0
    mov rsi,%1
    mov rdx,%2
    syscall
%endmacro

%macro EXIT 0
    mov rax,60
    xor rdi,rdi
    syscall
%endmacro

_start:
    WRITE msg1,len1
    READ char_buff,32
    call accept
    mov [a], rax          ; store first number

    WRITE msg2,len2
    READ char_buff,32
    call accept
    mov [b], rax          ; store second number

printmenu:
    WRITE menu,menulen
    READ choice,2

    cmp byte [choice],'1'
    je Addition
    cmp byte [choice],'2'
    je Subtraction
    cmp byte [choice],'3'
    je Multiplication
    cmp byte [choice],'4'
    je Division
    cmp byte [choice],'5'
    je exitprog

    WRITE msg8,len8
    jmp printmenu

Addition:
    mov rax, [a]
    add rax, [b]
    mov [c], rax
    WRITE msg3, len3
    mov rax, [c]
    call display
    WRITE newline, nlen
    jmp printmenu

Subtraction:
    mov rax, [a]
    sub rax, [b]
    mov [c], rax
    WRITE msg3, len3
    mov rax, [c]
    call display
    WRITE newline, nlen
    jmp printmenu

Multiplication:
    mov rax, [a]
    imul qword [b]
    mov [c], rax
    WRITE msg3, len3
    mov rax, [c]
    call display
    WRITE newline, nlen
    jmp printmenu

Division:
    mov rdx, 0
    mov rax, [a]
    div qword [b]
    mov [c], rax
    WRITE msg3, len3
    mov rax, [c]
    call display
    WRITE newline, nlen
    jmp printmenu

exitprog:
    EXIT

; ------- SIMPLE ACCEPT FUNCTION -------
accept:
    mov rsi, char_buff
    xor rax, rax
.next:
    mov bl, [rsi]
    cmp bl, 10
    je .done
    sub bl, '0'
    imul rax, 10
    add al, bl
    inc rsi
    jmp .next
.done:
    ret
; --------------------------------------

display:
    mov rbx, 10
    mov rsi, char_buff + 31
    mov byte [rsi], 10
    dec rsi
    mov rcx, 0
.convert:
    xor rdx, rdx
    div rbx
    add dl, '0'
    mov [rsi], dl
    dec rsi
    inc rcx
    test rax, rax
    jnz .convert
    inc rsi
    WRITE rsi, rcx
    ret

