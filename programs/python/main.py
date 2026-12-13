print("===== STUDENT GRADE CALCULATOR =====")

name = input("Enter student name: ")

mark1 = float(input("Enter first mark: "))
mark2 = float(input("Enter second mark: "))

average = (mark1 + mark2) / 2

print("\nStudent Name:", name)
print("Average Mark:", average)

if average >= 50:
    print("Result: PASS")
else:
    print("Result: FAIL")

print("====================================")
