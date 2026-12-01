
class EmployeeModel {
  final String id;
  final String firstName;
  final String middleInitial;
  final String lastName;
  final String position;
  final String department;
  final String companyId;
  final bool isActive;
  final DateTime createdAt;

  EmployeeModel({
    required this.id,
    required this.firstName,
    required this.middleInitial,
    required this.lastName,
    required this.position,
    required this.department,
    required this.companyId,
    required this.isActive,
    required this.createdAt,
  });
}
