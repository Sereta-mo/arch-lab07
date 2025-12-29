%include 'in_out.asm'

section .data
msg db 'Наименьшее число: ',0h
a dd 17
b dd 23
c dd 45

section .bss
min resb 10

section .text
global _start
_start:
    ; --- Записываем 'a' в переменную 'min'
    mov ecx, [a]
    mov [min], ecx
    
    ; --- Сравниваем 'min' и 'b'
    cmp ecx, [b]
    jl check_c      ; если min < b, переходим к сравнению с c
    mov ecx, [b]    ; иначе min = b
    mov [min], ecx
    
check_c:
    ; --- Сравниваем 'min' и 'c'
    mov ecx, [min]
    cmp ecx, [c]
    jl print_result ; если min < c, переходим к выводу
    mov ecx, [c]    ; иначе min = c
    mov [min], ecx
    
print_result:
    ; --- Вывод результата
    mov eax, msg
    call sprint
    mov eax, [min]
    call iprintLF
    call quit
