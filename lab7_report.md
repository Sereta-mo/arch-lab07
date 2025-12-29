# Лабораторная работа №7
## Команды безусловного и условного переходов в NASM. Программирование ветвлений.

**ФИО:** СЕРЕТА Мусса  
**Группа:** НПИбд-02-25  
**Дата:** 29.12.2025

### 1. Цель работы
Изучение команд условного и безусловного переходов. Приобретение навыков написания программ с использованием переходов. Знакомство с назначением и структурой файла листинга.

### 2. Выполнение лабораторной работы

#### 2.1. Создание рабочей среды
**Задание:** Подготовка каталога для лабораторной работы.

**Команды:**
```bash
mkdir -p ~/work/arch-pc/lab07
cd ~/work/arch-pc/lab07
2.2. Программа с безусловными переходами (lab7-1.asm)
Задание: Изучение инструкции jmp.

Код программы:
%include 'in_out.asm'

SECTION .data
msg1: DB 'Сообщение № 1',0
msg2: DB 'Сообщение № 2',0
msg3: DB 'Сообщение № 3',0

SECTION .text
GLOBAL _start
_start:

jmp _label2

_label1:
    mov  eax, msg1
    call sprintLF

_label2:
    mov  eax, msg2
    call sprintLF

_label3:
    mov  eax, msg3
    call sprintLF

_end:
    call quit
Результат выполнения:
Сообщение № 2
Сообщение № 3
2.3. Изменение порядка переходов
Задание: Изменить программу для вывода сообщений в порядке 3-2-1.

Измененный код:
%include 'in_out.asm'

SECTION .data
msg1: DB 'Сообщение № 1',0
msg2: DB 'Сообщение № 2',0
msg3: DB 'Сообщение № 3',0

SECTION .text
GLOBAL _start
_start:

jmp _label3

_label1:
    mov  eax, msg1
    call sprintLF
    jmp _end

_label2:
    mov  eax, msg2
    call sprintLF
    jmp _label1

_label3:
    mov  eax, msg3
    call sprintLF
    jmp _label2

_end:
    call quit
Результат:
Сообщение № 3
Сообщение № 2
Сообщение № 1
2.4. Программа с условными переходами (lab7-2.asm)
Задание: Нахождение наибольшего из трех чисел.

Код программы:
%include 'in_out.asm'

section .data
msg1 db 'Введите B: ',0h
msg2 db "Наибольшее число: ",0h
A dd '20'
C dd '50'

section .bss
max resb 10
B resb 10

section .text
global _start
_start:
; --- Вывод сообщения 'Введите В: '
    mov eax,msg1
    call sprint
; --- Ввод 'В'
    mov ecx,B
    mov edx,10
    call sread
; --- Преобразование 'В' из символа в число
    mov eax,B
    call atoi
    mov [B],eax
; --- Записываем 'А' в переменную 'max'
    mov ecx,[A]
    mov [max],ecx
; --- Сравниваем 'А' и 'С' (как символы)
    cmp ecx,[C]
    jg check_B
    mov ecx,[C]
    mov [max],ecx
; --- Преобразование 'max(A,C)' из символа в число
check_B:
    mov eax,max
    call atoi
    mov [max],eax
; --- Сравниваем 'max(A,C)' и 'В' (как числа)
    mov ecx,[max]
    cmp ecx,[B]
    jg fin
    mov ecx,[B]
    mov [max],ecx
; --- Вывод результата
fin:
    mov eax, msg2
    call sprint
    mov eax,[max]
    call iprintLF
    call quit
Тестирование:

При B=30: Наибольшее число: 50

При B=100: Наибольшее число: 100
2.5. Файл листинга
Задание: Изучение структуры файла листинга.

Команда генерации:
nasm -f elf -l lab7-2.lst lab7-2.asm
Пример содержимого файла листинга:

1    %include 'in_out.asm'
1    <1> ;--- slen ---
2    <1> ; Функция вычисления длины сообщения
3    <1> slen:
4 00000000 S3    <1> push ebx
5 00000001 B9C3    <1> mov ebx, eax
...
2.6. Ошибка компиляции
Задание: Создание ошибки в инструкции cmp для изучения поведения компилятора.

Ошибка:
lab7-2.asm:31: error: invalid combination of opcode and operands
3. Самостоятельная работа
3.1. Программа поиска минимального числа (min.asm)
Вариант 1: a=17, b=23, c=45

Код программы:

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
    jl check_c
    mov ecx, [b]
    mov [min], ecx
    
check_c:
    ; --- Сравниваем 'min' и 'c'
    mov ecx, [min]
    cmp ecx, [c]
    jl print_result
    mov ecx, [c]
    mov [min], ecx
    
print_result:
    ; --- Вывод результата
    mov eax, msg
    call sprint
    mov eax, [min]
    call iprintLF
    call quit
Результат:
Наименьшее число: 17
3.2. Программа вычисления функции (func.asm)
Вариант 1:
f(x) = 2a - x, если x < a
f(x) = 8, если x ≥ a
Код программы:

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
    jl calc_formula
    mov eax, [const8]
    mov [result], eax
    jmp print_result
    
calc_formula:
    mov eax, [a]
    mov ebx, 2
    mul ebx
    sub eax, [x]
    mov [result], eax
    
print_result:
    mov eax, msg_res
    call sprint
    mov eax, [result]
    call iprintLF
    call quit
Тестирование:

(x=1, a=2): Результат: 3

(x=2, a=1): Результат: 8
4. Выводы
В ходе лабораторной работы были изучены команды безусловного (jmp) и условных (cmp, jg, jl, etc.) переходов в ассемблере NASM. Были приобретены навыки написания программ с ветвлениями и изучена структура файла листинга. Все задания выполнены успешно, включая самостоятельную работу по созданию программ для поиска минимального числа и вычисления кусочно-заданной функции.
