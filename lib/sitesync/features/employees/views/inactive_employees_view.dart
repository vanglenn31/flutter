
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:my_first_app/sitesync/features/employees/models/employee_model.dart';
import 'package:my_first_app/sitesync/features/employees/controllers/employee_controller.dart';
import 'package:my_first_app/sitesync/resources/constant/app_colors.dart';

class InactiveEmployeesView extends StatefulWidget {
  const InactiveEmployeesView({super.key});

  @override
  State<InactiveEmployeesView> createState() =>
      _InactiveEmployeesViewState();
}

class _InactiveEmployeesViewState extends State<InactiveEmployeesView> {
  final EmployeeController _employeeController = EmployeeController();

  Future<List<EmployeeModel>>? _employeesFuture;

  @override
  void initState() {
    super.initState();
    _loadInactiveEmployees();
  }

  Future<void> _loadInactiveEmployees() async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) return;

    final userDocument = await FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .get();

    final companyId = userDocument.data()?['companyId'];

    if (companyId == null) return;

    setState(() {
      _employeesFuture =
          _employeeController.getInactiveEmployees(companyId);
    });
  }

  Future<void> _restoreEmployee(EmployeeModel employee) async {
    try {
      await _employeeController.restoreEmployee(employee.id);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Employee restored successfully!'),
        ),
      );

      _loadInactiveEmployees();
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to restore employee: $e'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Inactive Employees'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: FutureBuilder<List<EmployeeModel>>(
        future: _employeesFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return const Center(
              child: Text('Failed to load inactive employees.'),
            );
          }

          final employees = snapshot.data ?? [];

          if (employees.isEmpty) {
            return const Center(
              child: Text('No inactive employees found.'),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: employees.length,
            itemBuilder: (context, index) {
              final employee = employees[index];

              return Card(
                child: ListTile(
                  title: Text(
                    '${employee.firstName} ${employee.middleInitial} ${employee.lastName}',
                  ),
                  subtitle: Text(
                    '${employee.position} • ${employee.department}',
                  ),
                  trailing: IconButton(
                    icon: const Icon(
                      Icons.restore,
                      color: Colors.green,
                    ),
                    tooltip: 'Restore Employee',
                    onPressed: () => _restoreEmployee(employee),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
