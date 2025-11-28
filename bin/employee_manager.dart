import 'dart:io';
import 'package:employee_manager/employee.dart';
import 'package:employee_manager/employee_service.dart';

void main() {
  while (true) {
    print("\n EMPLOYEE MANAGEMENT ");
    print("1. Add new Employee");
    print("2. Update Employee");
    print("3. Show all Employees");
    print("4. Exit");
    stdout.write("Your choice: ");

    String? choice = stdin.readLineSync();

    switch (choice) {
      case "1":
        addEmployeeInput();
        break;

      case "2":
        updateEmployeeInput();
        break;

      case "3":
        showAllEmployee();
        break;

      case "4":
        print("Exiting program...");
        exit(0);

      default:
        print("Invalid choice. Please try again.");
    }
  }
}


void addEmployeeInput() {
  stdout.write("Enter ID: ");
  String id = stdin.readLineSync()!;

  stdout.write("Enter Full Name: ");
  String fullName = stdin.readLineSync()!;

  stdout.write("Enter Birthday: ");
  String birthday = stdin.readLineSync()!;

  stdout.write("Enter Address: ");
  String address = stdin.readLineSync()!;

  stdout.write("Enter Phone Number: ");
  String phone = stdin.readLineSync()!;

  addNewEmployee(Employee(
    id: id,
    fullName: fullName,
    birthday: birthday,
    address: address,
    phoneNumber: phone,
  ));
}

void updateEmployeeInput() {
  stdout.write("Enter Employee ID to update: ");
  String id = stdin.readLineSync()!;

  stdout.write("Enter new Full Name: ");
  String fullName = stdin.readLineSync()!;

  stdout.write("Enter new Birthday: ");
  String birthday = stdin.readLineSync()!;

  stdout.write("Enter new Address: ");
  String address = stdin.readLineSync()!;

  stdout.write("Enter new Phone Number: ");
  String phone = stdin.readLineSync()!;

  updateEmployee(
    id,
    Employee(
      id: id,
      fullName: fullName,
      birthday: birthday,
      address: address,
      phoneNumber: phone,
    ),
  );
}
