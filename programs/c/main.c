#include <stdio.h>

int main() {
    char name[50];
    float mark1, mark2, average;

    printf("===== STUDENT GRADE CALCULATOR =====\n");

    printf("Enter student name: ");
    scanf("%49s", name);

    printf("Enter first mark: ");
    scanf("%f", &mark1);

    printf("Enter second mark: ");
    scanf("%f", &mark2);

    average = (mark1 + mark2) / 2;

    printf("\nStudent Name: %s\n", name);
    printf("Average Mark: %.2f\n", average);

    if (average >= 50) {
        printf("Result: PASS\n");
    } else {
        printf("Result: FAIL\n");
    }

    return 0;
}
