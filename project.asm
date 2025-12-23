SECTION .data
    choiceMsg db "Enter 1 for Encrypt, 2 for Decrypt: "
    choiceLen equ $ - choiceMsg

    keyMsg    db "Enter key (1-9): "
    keyLen    equ $ - keyMsg

    textMsg   db "Enter text: "
    textLen   equ $ - textMsg

SECTION .bss
    choiceBuf resb 2
    keyBuf    resb 4
    key       resb 1
    buffer    resb 256

SECTION .text
    global _start

_start:

; ---------- ASK FOR ENCRYPT/DECRYPT ----------
    mov rax, 1
    mov rdi, 1
    mov rsi, choiceMsg
    mov rdx, choiceLen
    syscall

    mov rax, 0
    mov rdi, 0
    mov rsi, choiceBuf
    mov rdx, 2
    syscall

    mov al, [choiceBuf]
    sub al, '0'       ; convert ASCII to number
    mov [choiceBuf], al

; ---------- ASK FOR KEY ----------
    mov rax, 1
    mov rdi, 1
    mov rsi, keyMsg
    mov rdx, keyLen
    syscall

    mov rax, 0
    mov rdi, 0
    mov rsi, keyBuf
    mov rdx, 4
    syscall

    mov al, [keyBuf]
    sub al, '0'
    mov [key], al

; ---------- ASK FOR TEXT ----------
    mov rax, 1
    mov rdi, 1
    mov rsi, textMsg
    mov rdx, textLen
    syscall

    mov rax, 0
    mov rdi, 0
    mov rsi, buffer
    mov rdx, 256
    syscall
    mov r8, rax      ; save text length

; ---------- CHECK CHOICE ----------
    mov al, [choiceBuf]
    cmp al, 1
    je do_encrypt
    cmp al, 2
    je do_decrypt
    jmp exit_program   ; invalid choice

; ---------- ENCRYPT ----------
do_encrypt:
    mov rcx, r8
    mov rbx, buffer
    mov r9b, [key]

encrypt_loop:
    mov al, [rbx]

    cmp al, 'A'
    jb enc_skip
    cmp al, 'Z'
    jbe enc_upper

    cmp al, 'a'
    jb enc_skip
    cmp al, 'z'
    ja enc_skip

    add al, r9b
    cmp al, 'z'
    jbe enc_store
    sub al, 26
    jmp enc_store

enc_upper:
    add al, r9b
    cmp al, 'Z'
    jbe enc_store
    sub al, 26

enc_store:
    mov [rbx], al

enc_skip:
    inc rbx
    loop encrypt_loop

    jmp print_result

; ---------- DECRYPT ----------
do_decrypt:
    mov rcx, r8
    mov rbx, buffer
    mov r9b, [key]

decrypt_loop:
    mov al, [rbx]

    cmp al, 'A'
    jb dec_skip
    cmp al, 'Z'
    jbe dec_upper

    cmp al, 'a'
    jb dec_skip
    cmp al, 'z'
    ja dec_skip

    sub al, r9b
    cmp al, 'a'
    jae dec_store
    add al, 26
    jmp dec_store

dec_upper:
    sub al, r9b
    cmp al, 'A'
    jae dec_store
    add al, 26

dec_store:
    mov [rbx], al

dec_skip:
    inc rbx
    loop decrypt_loop

; ---------- PRINT RESULT ----------
print_result:
    mov rax, 1
    mov rdi, 1
    mov rsi, buffer
    mov rdx, r8
    syscall

; ---------- EXIT ----------
exit_program:
    mov rax, 60
    xor rdi, rdi
    syscall
