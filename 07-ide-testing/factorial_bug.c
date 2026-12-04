// Программа с ошибкой: считает факториал неправильно.
// Ошибка ищется отладчиком VS Code (см. README.md).
#include <stdio.h>

long long factorial(int n) {
    long long result = 1;
    for (int i = 1; i < n; i++) {   // ошибка здесь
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
