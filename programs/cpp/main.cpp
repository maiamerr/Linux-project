#include <iostream>
#include <string>
#include <iomanip>
using namespace std;

int main() {
    string name;
    float mark1, mark2, average;

    cout << "===== STUDENT GRADE CALCULATOR =====" << endl;

    cout << "Enter student name: ";
    getline(cin, name);

    cout << "Enter first mark: ";
    cin >> mark1;

    cout << "Enter second mark: ";
    cin >> mark2;

    average = (mark1 + mark2) / 2;

    cout << "\nStudent Name: " << name << endl;
    cout << "Average Mark: " << fixed << setprecision(2) << average << endl;

    if (average >= 50) {
        cout << "Result: PASS" << endl;
    } else {
        cout << "Result: FAIL" << endl;
    }

    return 0;
}
