import 'employee.dart';

List<Employee> employeeList = [];


void addNewEmployee(Employee employee) {
  employeeList.add(employee);
  print("✔ Added new employee: ${employee.fullName}");
}


List<Employee> getAllEmployee() {
  return employeeList;
}


void updateEmployee(String id, Employee updatedEmployee) {
  for (int i = 0; i < employeeList.length; i++) {
    if (employeeList[i].id == id) {
      employeeList[i] = updatedEmployee;
      print("Employee ID $id updated.");
      return;
    }
  }
  print("Employee with ID $id not found.");
}


void showAllEmployee() {
  if (employeeList.isEmpty) {
    print("No employees found.");
  } else {
    print(" EMPLOYEE LIST ");
    for (var employee in employeeList) {
      print(employee);
    }
  }
}
