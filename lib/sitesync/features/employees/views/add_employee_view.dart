import 'package:flutter/material.dart';
import 'package:my_first_app/sitesync/resources/constant/app_colors.dart';
import 'package:my_first_app/sitesync/features/employees/controllers/employee_controller.dart';
import 'package:my_first_app/sitesync/features/employees/models/employee_model.dart';


class AddEmployeeView extends StatefulWidget {
  final String companyId;

  const AddEmployeeView({
    super.key,
    required this.companyId,
  });

  @override
  State<AddEmployeeView> createState() => _AddEmployeeViewState();
}

class _AddEmployeeViewState extends State<AddEmployeeView> {
  final _formKey = GlobalKey<FormState>();
  final EmployeeController _employeeController = EmployeeController();

  bool _isSaving = false;

  final _firstNameController = TextEditingController();
  final _middleInitialController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _positionController = TextEditingController();
  final _departmentController = TextEditingController();

  @override
  void dispose() {
    _firstNameController.dispose();
    _middleInitialController.dispose();
    _lastNameController.dispose();
    _positionController.dispose();
    _departmentController.dispose();
    super.dispose();
  }

  Future<void> _saveEmployee() async {
  if (!_formKey.currentState!.validate()) {
    return;
  }

  setState(() {
    _isSaving = true;
  });

  try {
    final employeeId = _employeeController.generateEmployeeId();

    final employee = EmployeeModel(
      id: employeeId,
      firstName: _firstNameController.text.trim(),
      middleInitial: _middleInitialController.text.trim(),
      lastName: _lastNameController.text.trim(),
      position: _positionController.text.trim(),
      department: _departmentController.text.trim(),
      companyId: widget.companyId,
      createdAt: DateTime.now(),
      isActive: true,
    );

    await _employeeController.addEmployee(employee);

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Employee added successfully!'),
      ),
    );

    Navigator.pop(context, true);
  } catch (e) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Failed to add employee: $e'),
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
        title: const Text('Add Employee'),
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

              TextFormField(
                controller: _firstNameController,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'First Name',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'First name is required';
                }

                if (value.trim().length < 2) {
                  return 'First name must be at least 2 characters';
                }

                if (!RegExp(r"^[a-zA-Z0-9\s'-]+$").hasMatch(value.trim())) {
                  return 'First name contains invalid characters';
                }

                return null;
              },
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: _middleInitialController,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'Middle Initial',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Middle initial is required';
                }

                if (value.trim().length > 2) {
                  return 'Middle initial must be 1 or 2 characters only';
                }

                if (!RegExp(r"^[a-zA-Z0-9]+$").hasMatch(value.trim())) {
                  return 'Middle initial contains invalid characters';
                }

                return null;
              },
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: _lastNameController,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'Last Name',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Last name is required';
                }

                if (value.trim().length < 2) {
                  return 'Last name must be at least 2 characters';
                }

                if (!RegExp(r"^[a-zA-Z0-9\s'-]+$").hasMatch(value.trim())) {
                  return 'Last name contains invalid characters';
                }

                return null;
              },
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: _positionController,
                decoration: const InputDecoration(
                  labelText: 'Position',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Position is required';
                }

                if (value.trim().length < 2) {
                  return 'Position must be at least 2 characters';
                }

                if (!RegExp(r"^[a-zA-Z0-9\s&/().'-]+$").hasMatch(value.trim())) {
                  return 'Position contains invalid characters';
                }

                return null;
              },
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: _departmentController,
                decoration: const InputDecoration(
                  labelText: 'Department',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Department is required';
                }

                if (value.trim().length < 2) {
                  return 'Department must be at least 2 characters';
                }

                if (!RegExp(r"^[a-zA-Z0-9\s&/().'-]+$").hasMatch(value.trim())) {
                  return 'Department contains invalid characters';
                }

                return null;
              },
              ),

              const SizedBox(height: 15),
              
              SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isSaving ? null : _saveEmployee,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
                child: _isSaving
                    ? const CircularProgressIndicator(
                        color: Colors.white,
                      )
                    : const Text('Save Employee'),
              ),
            ),
                        ],
          ),
        ),
      ),

    );
  }
}
