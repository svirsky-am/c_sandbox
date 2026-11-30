


# Установим breakpoint на начало каждой функции
break function_a
break function_b
break function_c

# Запустим программу
run

# === Когда остановимся в function_a ===

# Посмотрим значения регистров rsp и rbp
info registers rsp rbp

# Посмотрим стек вызовов
backtrace

# Посмотрим дизассемблированный код текущей функции
disassemble

# Посмотрим содержимое стека (10 слов от rbp)
x/10gx $rbp

# Продолжим до следующей функции
continue

# === Когда остановимся в function_b ===

# Снова посмотрим регистры - они изменились!
info registers rsp rbp

# Стек вызовов теперь длиннее
backtrace

# Посмотрим стек
x/10gx $rbp

# Продолжим
continue

# === Когда остановимся в function_c ===

# Регистры снова изменились
info registers rsp rbp

# Полный стек вызовов
backtrace

# Посмотрим стек - видим все 3 кадра
x/20gx $rbp-48

 # (Instruction Pointer — адрес текущей инструкции).
info registers rip
# (показывает много полезной информации о текущем кадре, включая адреса возврата и сохраненные регистры).
info frame

# Завершим программу
quit
