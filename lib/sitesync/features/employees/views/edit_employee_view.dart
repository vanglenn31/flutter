import 'package:flutter/material.dart';
import 'package:my_first_app/sitesync/resources/constant/app_colors.dart';
import 'package:my_first_app/sitesync/features/employees/models/employee_model.dart';
import 'package:my_first_app/sitesync/features/employees/controllers/employee_controller.dart';

class EditEmployeeView extends StatefulWidget {
  final EmployeeModel employee;

  const EditEmployeeView({
    super.key,
    required this.employee,
  });

  @override
  State<EditEmployeeView> createState() => _EditEmployeeViewState();
}

class _EditEmployeeViewState extends State<EditEmployeeView> {
  final _formKey = GlobalKey<FormState>();

  final EmployeeController _employeeController = EmployeeController();

  final _firstNameController = TextEditingController();
  final _middleInitialController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _positionController = TextEditingController();
  final _departmentController = TextEditingController();

  @override
  void initState() {
    super.initState();

    _firstNameController.text = widget.employee.firstName;
    _middleInitialController.text = widget.employee.middleInitial;
    _lastNameController.text = widget.employee.lastName;
    _positionController.text = widget.employee.position;
    _departmentController.text = widget.employee.department;
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _middleInitialController.dispose();
    _lastNameController.dispose();
    _positionController.dispose();
    _departmentController.dispose();

    super.dispose();
  }

  bool _isSaving = false;

  EmployeeModel _getUpdatedEmployee() {
    return EmployeeModel(
      id: widget.employee.id,
      firstName: _firstNameController.text.trim(),
      middleInitial: _middleInitialController.text.trim(),
      lastName: _lastNameController.text.trim(),
      position: _positionController.text.trim(),
      department: _departmentController.text.trim(),
      companyId: widget.employee.companyId,
      isActive: widget.employee.isActive,
      createdAt: widget.employee.createdAt,
    );
  }

  Future<void> _saveChanges() async {
  if (!_formKey.currentState!.validate()) {
    return;
  }

  setState(() {
    _isSaving = true;
  });

  try {
    await _employeeController.updateEmployee(_getUpdatedEmployee());

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Employee updated successfully!'),
      ),
    );

    Navigator.pop(context, true);
  } catch (e) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Failed to update employee: $e'),
      ),
    );
  } finally {
    if (mounted) {
      setState(() {
        _isSaving = false;
      });
    }
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        title: const Text('Edit Employee'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Employee Information',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.text,
                ),
              ),

              const SizedBox(height: 20),

              // First Name
              TextFormField(
                controller: _firstNameController,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'First Name',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter the first name';
                  }

                  if (value.trim().length < 2) {
                    return 'First name must be at least 2 characters';
                  }

                  if (!RegExp(r"^[a-zA-Z0-9 '\-]+$").hasMatch(value.trim())) {
                    return 'First name contains invalid characters';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 15),

              // Middle Initial
              TextFormField(
              controller: _middleInitialController,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(
                labelText: 'Middle Initial',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter the middle initial';
                }

                if (value.trim().length > 2) {
                  return 'Middle initial must not exceed 2 characters';
                }

                if (!RegExp(r'^[a-zA-Z0-9]+$').hasMatch(value.trim())) {
                  return 'Middle initial must contain letters or numbers only';
                }

                return null;
              },
            ),

              const SizedBox(height: 15),

              // Last Name
              TextFormField(
                controller: _lastNameController,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'Last Name',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter the last name';
                  }

                  if (value.trim().length < 2) {
                    return 'Last name must be at least 2 characters';
                  }

                  if (!RegExp(r"^[a-zA-Z0-9 '\-]+$").hasMatch(value.trim())) {
                    return 'Last name contains invalid characters';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 15),

              // Position
             TextFormField(
                controller: _positionController,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'Position',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter the employee position';
                  }

                  if (value.trim().length < 2) {
                    return 'Position must be at least 2 characters';
                  }

                  if (!RegExp(r"^[a-zA-Z0-9 &/().'\-]+$").hasMatch(value.trim())) {
                    return 'Position contains invalid characters';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 15),

              // Department
              TextFormField(
                controller: _departmentController,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'Department',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter the employee department';
                  }

                  if (value.trim().length < 2) {
                    return 'Department must be at least 2 characters';
                  }

                  if (!RegExp(r"^[a-zA-Z0-9 &/().'\-]+$").hasMatch(value.trim())) {
                    return 'Department contains invalid characters';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isSaving ? null : _saveChanges,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: _isSaving
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : const Text('Save Changes'),
                ),
              ),

              const SizedBox(height: 15),
            ],
          ),
        ),
      ),
    );
  }
}