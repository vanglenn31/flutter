import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:my_first_app/sitesync/features/attendance/models/attendance_model.dart';

class AttendanceService {
  final CollectionReference attendanceCollection =
      FirebaseFirestore.instance.collection('attendance');

  // Save attendance record
  Future<void> addAttendance(AttendanceModel attendance) async {
    await attendanceCollection.doc(attendance.id).set(
      attendance.toMap(),
    );
  }

  // Get attendance records for a company
  Future<List<AttendanceModel>> getCompanyAttendance(
    String companyId,
  ) async {
    final snapshot = await attendanceCollection
        .where('companyId', isEqualTo: companyId)
        .get();

    return snapshot.docs.map((doc) {
      return AttendanceModel.fromMap(
        doc.id,
        doc.data() as Map<String, dynamic>,
      );
    }).toList();
  }

  // Get attendance records for a specific date
  Future<List<AttendanceModel>> getAttendanceByDate(
    String companyId,
    DateTime date,
  ) async {
    final startOfDay = DateTime(date.year, date.month, date.day);
    final endOfDay = startOfDay.add(const Duration(days: 1));

    final snapshot = await attendanceCollection
        .where('companyId', isEqualTo: companyId)
        .where(
          'attendanceDate',
          isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay),
        )
        .where(
          'attendanceDate',
          isLessThan: Timestamp.fromDate(endOfDay),
        )
        .get();

    return snapshot.docs.map((doc) {
      return AttendanceModel.fromMap(
        doc.id,
        doc.data() as Map<String, dynamic>,
      );
    }).toList();
  }

  // Update attendance record
  Future<void> updateAttendance(
    AttendanceModel attendance,
  ) async {
    await attendanceCollection.doc(attendance.id).update(
      attendance.toMap(),
    );
  }
}
