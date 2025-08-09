%define FD_RD 0
%define FD_WR 1
%define SYS_RD 0
%define SYS_WR 1

%define BASE 10
%define STR_NUM_LEN 256

section .text
global int_to_str
int_to_str:
    call store_registers
    xor r9, r9
    test rdi, rdi
    jns .init_itoa

    neg rdi
    mov r9, 1

    .init_itoa:
    mov rcx, STR_NUM_LEN
    mov rax, rdi
    mov rbx, BASE 
    .itoa:
        xor rdx, rdx
        div rbx

        dec rcx
        add rdx, '0'
        mov [str_num + rcx], dl

        cmp rax, 0
        jne .itoa

    cmp r9, 1
    jne .end_itoa

    dec rcx
    mov byte [str_num + rcx], '-'

    .end_itoa:
        lea rax, [str_num + rcx]
        call restore_registers
        ret

global str_to_int
str_to_int:
    call store_registers

    xor rax, rax
    mov rbx, BASE

    xor r9, r9
    cmp byte [rdi], '-'
    jne .atoi 
    inc rdi
    mov r9, 1

    .atoi:
        movzx rcx, byte [rdi]
        cmp rcx, '0'
        jl .end_stoi
        cmp rcx, '9'
        jg .end_stoi

        sub rcx, '0'
        mul rbx
        add rax, rcx
        inc rdi
        jmp .atoi

    .end_stoi:
        cmp r9, 1
        jne .ret
        neg rax
    .ret:
        call restore_registers
        ret


global pr
pr:
    call store_registers

    xor rcx, rcx
.str_len_calc:
    cmp byte [rdi + rcx], 0
    je .end_str_len_calc
    inc rcx
    jmp .str_len_calc
.end_str_len_calc:
    mov rsi, rdi
    mov rdx, rcx
    mov rdi, FD_WR
    mov rax, SYS_WR
    syscall

    call restore_registers
    ret
       
global prln
prln:
    call pr
    call ln
    ret

global ln
ln:
    lea rdi, [rel ascii_ln]
    call pr
    ret

store_registers:
    pop r10
    push rbx
    push rcx
    push rdx
    push rdi
    push rsi
    push r10
    ret

restore_registers:
    pop r10
    pop rsi
    pop rdi
    pop rdx
    pop rcx
    pop rbx
    push r10
    ret

section .data
ascii_ln db 0xA, 0

section .bss
str_num resb STR_NUM_LEN


    
