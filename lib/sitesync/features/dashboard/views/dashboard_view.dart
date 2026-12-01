
import 'package:flutter/material.dart';
import 'package:my_first_app/sitesync/features/dashboard/views/dashboard_home_view.dart';
import 'package:my_first_app/sitesync/features/dashboard/widgets/dashboard_navbar.dart';
import 'package:my_first_app/sitesync/features/employees/views/employees_view.dart';
import 'package:my_first_app/sitesync/features/inventory/view/inventory_view.dart';
import 'package:my_first_app/sitesync/features/profile/views/profile_view.dart';
import 'package:my_first_app/sitesync/features/project/views/projects_view.dart';
import 'package:my_first_app/sitesync/resources/constant/app_colors.dart';

class DashboardView extends StatefulWidget {
  const DashboardView({super.key});

  @override
  State<DashboardView> createState() => _DashboardViewState();
}

class _DashboardViewState extends State<DashboardView> {
  int _currentIndex = 0;

  Widget _buildPage() {
  switch (_currentIndex) {
    case 0:
       return const DashboardHomeView();

    case 1:
      return const EmployeesView();

    case 2:
      return const InventoryView();

    case 3:                                 
      return const ProjectsView();

    case 4:
      return ProfileView();

    default:
      return const Center(
        child: Text('Dashboard Home'),
      );
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SiteSync'),
      ),

      body: _buildPage(),

      bottomNavigationBar: DashboardNavbar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}