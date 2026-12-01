import 'package:flutter/material.dart';
import 'package:my_first_app/sitesync/features/employees/controllers/employee_controller.dart';
import 'package:my_first_app/sitesync/resources/constant/app_colors.dart';
import 'package:my_first_app/sitesync/features/employees/models/employee_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:my_first_app/sitesync/features/employees/views/add_employee_view.dart';
import 'package:my_first_app/sitesync/features/employees/views/edit_employee_view.dart';
import 'package:my_first_app/sitesync/features/employees/views/inactive_employees_view.dart';

class EmployeesView extends StatefulWidget {
  const EmployeesView({super.key});

  @override
  State<EmployeesView> createState() => _EmployeesViewState();
}

class _EmployeesViewState extends State<EmployeesView> {
  final EmployeeController _employeeController = EmployeeController();
  bool _isLoadingCompany = true;
  String? _companyId;

  @override
    void initState() {
      super.initState();
      _loadCompanyId();
    }

  Future<List<EmployeeModel>>? _employeesFuture;

    
Future<void> _loadCompanyId() async {
  try {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      setState(() {
        _isLoadingCompany = false;
      });
      return;
    }

    final userDoc = await FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .get();

    if (!mounted) return;

    final companyId = userDoc.data()?['companyId'] as String?;

    setState(() {
      _companyId = companyId;

      _employeesFuture = companyId == null
          ? null
          : _employeeController.getEmployees(companyId);

      _isLoadingCompany = false;
    });
  } catch (e) {
    debugPrint('Error loading company ID: $e');

    if (!mounted) return;

    setState(() {
      _isLoadingCompany = false;
    });
  }
}

  Future<void> _confirmDeleteEmployee(EmployeeModel employee) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Employee'),
        content: Text(
          'Are you sure you want to delete ${employee.firstName} ${employee.lastName}?',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context, false);
            },
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context, true);
            },
            child: const Text(
              'Delete',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    try {
      await _employeeController.deleteEmployee(employee.id);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Employee deleted successfully!'),
        ),
      );

      setState(() {
        _employeesFuture =
            _employeeController.getEmployees(_companyId!);
      });
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to delete employee: $e'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
      title: const Text('Employees'),
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
      actions: [
        IconButton(
          icon: const Icon(Icons.archive_outlined),
          tooltip: 'Inactive Employees',
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const InactiveEmployeesView(),
              ),
            );
          },
        ),
      ],
    ),
      floatingActionButton: FloatingActionButton(
      onPressed: _companyId == null
      ? null
      : () async {
          final result = await Navigator.push<bool>(
            context,
            MaterialPageRoute(
              builder: (context) => AddEmployeeView(
                companyId: _companyId!,
              ),
            ),
          );

          if (result == true && mounted) {
            setState(() {
              _employeesFuture =
                  _employeeController.getEmployees(_companyId!);
            });
          }
        },
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
      child: const Icon(Icons.add),
      ),
      body: _isLoadingCompany
    ? const Center(
        child: CircularProgressIndicator(),
      )
    : _companyId == null
        ? const Center(
            child: Text('Company information is not available.'),
          )
        : FutureBuilder<List<EmployeeModel>>(
        future: _employeesFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return const Center(
              child: Text('Failed to load employees.'),
            );
          }

          final employees = snapshot.data ?? [];

          if (employees.isEmpty) {
            return const Center(
              child: Text('No employees found.'),
            );
          }

          return ListView.builder(
            itemCount: employees.length,
            itemBuilder: (context, index) {
              final employee = employees[index];

              return ListTile(
                title: Text(
                  '${employee.firstName} ${employee.lastName}',
                ),
                subtitle: Text(
                  '${employee.position} - ${employee.department}',
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.edit),
                    const SizedBox(width: 12),
                    IconButton(
                      icon: const Icon(
                        Icons.delete,
                        color: Colors.red,
                      ),
                      onPressed: () {
                        _confirmDeleteEmployee(employee);
                      },
                    ),
                  ],
                ),
                onTap: () async {
                  final result = await Navigator.push<bool>(
                    context,
                    MaterialPageRoute(
                      builder: (context) => EditEmployeeView(
                        employee: employee,
                      ),
                    ),
                  );

                  if (result == true && mounted) {
                    setState(() {
                      _employeesFuture =
                          _employeeController.getEmployees(_companyId!);
                    });
                  }
                },
              );
            },
          );
        },
      ),
    );
  }
}
