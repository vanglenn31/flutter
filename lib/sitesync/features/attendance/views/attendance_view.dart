
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:my_first_app/sitesync/features/employees/models/employee_model.dart';
import 'package:my_first_app/sitesync/features/employees/services/employee_service.dart';

class AttendanceView extends StatefulWidget {
  const AttendanceView({super.key});

  @override
  State<AttendanceView> createState() => _AttendanceViewState();
}

class _AttendanceViewState extends State<AttendanceView> {
  final EmployeeService _employeeService = EmployeeService();

  List<EmployeeModel> _employees = [];
  final Set<String> _selectedEmployeeIds = {};

  bool _isLoading = true;

  String _companyId = '';
  String _recordedBy = '';

  @override
  void initState() {
    super.initState();
    _loadAttendanceData();
  }

  Future<void> _loadAttendanceData() async {
    try {
      final currentUser = FirebaseAuth.instance.currentUser;

      if (currentUser == null) return;

      final userDocument = await FirebaseFirestore.instance
          .collection('users')
          .doc(currentUser.uid)
          .get();

      if (!userDocument.exists) return;

      final userData = userDocument.data()!;

      _companyId = userData['companyId'] ?? '';

      final firstName = userData['firstName'] ?? '';
      final lastName = userData['lastName'] ?? '';

      _recordedBy = '$firstName $lastName'.trim();

      if (_companyId.isNotEmpty) {
        _employees = await _employeeService.getEmployees(_companyId);
      }
    } catch (e) {
      debugPrint('Error loading attendance data: $e');
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _toggleEmployee(String employeeId, bool selected) {
    setState(() {
      if (selected) {
        _selectedEmployeeIds.add(employeeId);
      } else {
        _selectedEmployeeIds.remove(employeeId);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Attendance'),
      ),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : _employees.isEmpty
              ? const Center(
                  child: Text('No active employees found.'),
                )
              : Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Select Employees',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            '${_selectedEmployeeIds.length} selected',
                          ),
                        ],
                      ),
                    ),

                    Expanded(
                      child: ListView.builder(
                        itemCount: _employees.length,
                        itemBuilder: (context, index) {
                          final employee = _employees[index];

                          return CheckboxListTile(
                            title: Text(
                              '${employee.firstName} ${employee.lastName}',
                            ),
                            subtitle: Text(employee.position),
                            value: _selectedEmployeeIds.contains(employee.id),
                            onChanged: (value) {
                              _toggleEmployee(
                                employee.id,
                                value ?? false,
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
    );
  }
}
