global main

extern pr
extern ln
extern prln
extern str_to_int
extern int_to_str

section .text
main:
    mov rbp, rsp
    lea rsi, [rbp + 16]

    mov rax, [rbp]
    dec rax
    mov [rbp], rax
    mov rdx, rax
    xor rcx, rcx
.str_args_to_int:
    cmp rcx, rdx
    jge .end_str_args_to_int
    mov rdi, [rsi + 8 * rcx]
    call str_to_int
    mov [rsi + 8 * rcx], rax
    inc rcx
    jmp .str_args_to_int

.end_str_args_to_int:
    lea rdi, [rbp + 16]
    call pr_nums

    lea rdi, [rbp + 16]
    xor rsi, rsi
    mov rdx, [rbp]
    call quick_sort

    call ln

    lea rdi, [rbp + 16]
    call pr_nums

    jmp exit_program

quick_sort:
    cmp rsi, rdx
    jge .end_quick_sort
    
    push rdi
    push rdx
    push rsi
    push rdi
    call partitionate

   
    pop rdi
    pop rsi
    push rax
    mov rdx, rax
    call quick_sort

    pop rsi
    inc rsi
    pop rdx
    pop rdi
    call quick_sort
.end_quick_sort:
    ret

partitionate:
    mov rbx, [rdi + 8 * (rdx - 1)]
    mov rax, rsi
    mov rcx, rsi
.partitioning:
    cmp rcx, rdx
    jge .end_partitioning

    mov r8, [rdi + 8 * rcx]
    cmp r8, rbx
    jle .handle_minor

    .continue_partitioning:
    inc rcx
    jmp .partitioning

.handle_minor:
    push r8
    mov r8, [rdi + 8 * rax]
    mov [rdi + 8 * rcx], r8
    pop r8
    mov [rdi + 8 * rax], r8

    inc rax
    jmp .continue_partitioning

.end_partitioning:
    dec rax
    ret

exit_program:
    mov rax, 60
    xor rdi, rdi
    syscall

pr_nums:
    mov rsi, rdi
    mov rdx, [rsi - 16]
    xor rcx, rcx
.loop:
    cmp rcx, rdx
    jge .end_pr_nums
    mov rdi, [rsi + 8 * rcx]
    call int_to_str
    mov rdi, rax
    call prln
    inc rcx
    jmp .loop
.end_pr_nums:
    ret

section .bss
    nums resq 1
    nums_len resd 1
