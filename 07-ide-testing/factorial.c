// Исправленная версия factorial_bug.c.
// Ошибка найдена отладчиком: цикл не доходил до i = n.
#include <stdio.h>

long long factorial(int n) {
    long long result = 1;
    for (int i = 1; i <= n; i++) {   // исправлено: было i < n
        result *= i;
    }
    return result;
}

int main(void) {
    int n;
    if (scanf("%d", &n) != 1 || n < 0 || n > 20) {
        printf("error\n");
        return 1;
    }
    printf("%d! = %lld\n", n, factorial(n));
    return 0;
}
