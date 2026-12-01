
import 'package:my_first_app/sitesync/features/attendance/models/attendance_model.dart';
import 'package:my_first_app/sitesync/features/attendance/services/attendance_service.dart';

class AttendanceController {
  final AttendanceService _attendanceService = AttendanceService();

  // Add attendance
  Future<void> addAttendance(AttendanceModel attendance) async {
    await _attendanceService.addAttendance(attendance);
  }

  // Get company attendance
  Future<List<AttendanceModel>> getCompanyAttendance(
    String companyId,
  ) async {
    return await _attendanceService.getCompanyAttendance(companyId);
  }

  // Get attendance by date
  Future<List<AttendanceModel>> getAttendanceByDate(
    String companyId,
    DateTime date,
  ) async {
    return await _attendanceService.getAttendanceByDate(
      companyId,
      date,
    );
  }

  // Update attendance
  Future<void> updateAttendance(AttendanceModel attendance) async {
    await _attendanceService.updateAttendance(attendance);
  }
}
