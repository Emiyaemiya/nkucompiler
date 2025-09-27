#include <stdio.h>

int main() {
    int i, n, f;
    scanf("%d", &n);
    i = 2;
    f = 1;

    while (i <= n) {
        f = f * i;
        i = i + 1;
    }
    printf("%d\n", f);

    return 0;
}
/*
对于预处理，直接调用
···
cpp main.c -o main2.i
···

接着
···
diff main2.i main.i
···


*/