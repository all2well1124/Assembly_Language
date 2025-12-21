#include <stdio.h>

int main() {
    int n;
    int s = 0;
    scanf("%d", &n);           // 输入 1~100
    for (int i = 1; i <= n; i++) s += i;
    printf("%d", s);
    return 0;
}
