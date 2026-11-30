#include <stdio.h>

// Функция с локальными переменными
void function_c(int x, int y) {
    int local_c1 = 100;
    int local_c2 = 200;
    
    printf("In function_c: local_c1=%d, local_c2=%d\n", local_c1, local_c2);
    printf("Press Enter to continue...\n");
    getchar(); // Пауза, чтобы можно было посмотреть регистры в GDB
}

void function_b(int value) {
    int local_b = value * 2;
    printf("In function_b: local_b=%d\n", local_b);
    
    // Вызов следующей функции
    function_c(local_b, 42);
}

void function_a(void) {
    int local_a1 = 10;
    int local_a2 = 20;
    printf("In function_a: local_a1=%d, local_a2=%d\n", local_a1, local_a2);
    
    // Вызов следующей функции
    function_b(local_a1 + local_a2);
}

int main(void) {
    printf("Starting stack demo...\n");
    function_a();
    printf("Done!\n");
    return 0;
}
