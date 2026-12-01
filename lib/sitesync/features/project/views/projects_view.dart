
import 'package:flutter/material.dart';
import 'package:my_first_app/sitesync/resources/constant/app_colors.dart';


class ProjectsView extends StatelessWidget {
  const ProjectsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Projects'),
      ),
      body: const Center(
        child: Text(
          'Project Management',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
