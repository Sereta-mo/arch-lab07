%include 'in_out.asm'

section .data
msg_x db 'Введите x: ',0h
msg_a db 'Введите a: ',0h
msg_res db 'Результат: ',0h
const8 dd 8

section .bss
x resb 10
a resb 10
result resb 10

section .text
global _start
_start:
    ; --- Ввод x
    mov eax, msg_x
    call sprint
    mov ecx, x
    mov edx, 10
    call sread
    mov eax, x
    call atoi
    mov [x], eax
    
    ; --- Ввод a
    mov eax, msg_a
    call sprint
    mov ecx, a
    mov edx, 10
    call sread
    mov eax, a
    call atoi
    mov [a], eax
    
    ; --- Сравнение x и a
    mov ecx, [x]
    cmp ecx, [a]
    jl calc_formula   ; если x < a, переходим к вычислению формулы
    ; --- Иначе результат = 8
    mov eax, [const8]
    mov [result], eax
    jmp print_result
    
calc_formula:
    ; --- Вычисляем 2a - x
    mov eax, [a]
    mov ebx, 2
    mul ebx          ; eax = 2 * a
    sub eax, [x]     ; eax = 2a - x
    mov [result], eax
    
print_result:
    ; --- Вывод результата
    mov eax, msg_res
    call sprint
    mov eax, [result]
    call iprintLF
    call quit
