import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:my_first_app/sitesync/features/employees/models/employee_model.dart';

class EmployeeService {
  final CollectionReference employeesCollection =
      FirebaseFirestore.instance.collection('employees');

  Future<void> addEmployee(EmployeeModel employee) async {
  await employeesCollection.doc(employee.id).set({
    'firstName': employee.firstName,
    'middleInitial': employee.middleInitial,
    'lastName': employee.lastName,
    'position': employee.position,
    'department': employee.department,
    'companyId': employee.companyId,
    'createdAt': Timestamp.fromDate(employee.createdAt),
    'isActive': employee.isActive,
  });
}

  Future<List<EmployeeModel>> getEmployees(String companyId) async {
    final snapshot = await employeesCollection
        .where('companyId', isEqualTo: companyId)
        .where('isActive', isEqualTo: true)
        .get();

    return snapshot.docs.map((doc) {
      final data = doc.data() as Map<String, dynamic>;

      return EmployeeModel(
        id: doc.id,
        firstName: data['firstName'],
        middleInitial: data['middleInitial'],
        lastName: data['lastName'],
        position: data['position'],
        department: data['department'],
        companyId: data['companyId'],
        createdAt: (data['createdAt'] as Timestamp).toDate(),
        isActive: data['isActive'] ?? true,
      );
    }).toList();
  }

  Future<List<EmployeeModel>> getInactiveEmployees(String companyId) async {
  final snapshot = await employeesCollection
      .where('companyId', isEqualTo: companyId)
      .where('isActive', isEqualTo: false)
      .get();

  return snapshot.docs.map((doc) {
    final data = doc.data() as Map<String, dynamic>;

    return EmployeeModel(
      id: doc.id,
      firstName: data['firstName'],
      middleInitial: data['middleInitial'],
      lastName: data['lastName'],
      position: data['position'],
      department: data['department'],
      companyId: data['companyId'],
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      isActive: data['isActive'] ?? false,
    );
  }).toList();
}


  Future<void> updateEmployee(EmployeeModel employee) async {
    await employeesCollection.doc(employee.id).update({
      'firstName': employee.firstName,
      'middleInitial': employee.middleInitial,
      'lastName': employee.lastName,
      'position': employee.position,
      'department': employee.department,
      'companyId': employee.companyId,
      'isActive': employee.isActive,  
    });
  }
  Future<void> deleteEmployee(String employeeId) async {
  await employeesCollection.doc(employeeId).update({
    'isActive': false,
  });
  }

  Future<void> restoreEmployee(String employeeId) async {
  await employeesCollection.doc(employeeId).update({
    'isActive': true,
  });
}

  String generateEmployeeId() {
    return employeesCollection.doc().id;
  }
}