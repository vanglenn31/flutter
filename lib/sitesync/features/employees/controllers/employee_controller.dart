import 'package:my_first_app/sitesync/features/employees/models/employee_model.dart';
import 'package:my_first_app/sitesync/features/employees/services/employee_service.dart';


class EmployeeController {
  final EmployeeService _employeeService = EmployeeService();

  Future<void> addEmployee(EmployeeModel employee) async {
    await _employeeService.addEmployee(employee);
  }

  Future<List<EmployeeModel>> getEmployees(String companyId) async {
    return await _employeeService.getEmployees(companyId);
  }

  Future<List<EmployeeModel>> getInactiveEmployees(String companyId) async {
    return await _employeeService.getInactiveEmployees(companyId);
  }

  Future<void> updateEmployee(EmployeeModel employee) async {
    await _employeeService.updateEmployee(employee);
  }

  Future<void> deleteEmployee(String employeeId) async {
    await _employeeService.deleteEmployee(employeeId);
  }

  Future<void> restoreEmployee(String employeeId) async {
    await _employeeService.restoreEmployee(employeeId);
  }

  String generateEmployeeId() {
  return _employeeService.generateEmployeeId();
}
}
