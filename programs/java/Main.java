import java.util.Scanner;

public class Main {
    public static void main(String[] args) {

        Scanner input = new Scanner(System.in);

        System.out.println("===== STUDENT GRADE CALCULATOR =====");

        System.out.print("Enter student name: ");
        String name = input.nextLine();

        System.out.print("Enter first mark: ");
        double mark1 = input.nextDouble();

        System.out.print("Enter second mark: ");
        double mark2 = input.nextDouble();

        double average = (mark1 + mark2) / 2;

        System.out.println("\nStudent Name: " + name);
        System.out.printf("Average Mark: %.2f%n", average);

        if (average >= 50) {
            System.out.println("Result: PASS");
        } else {
            System.out.println("Result: FAIL");
        }

        input.close();
    }
}
