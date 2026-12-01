
import 'package:cloud_firestore/cloud_firestore.dart';

class AttendanceModel {
  final String id;
  final String employeeId;
  final String employeeName;
  final String companyId;
  final DateTime attendanceDate;
  final DateTime? timeIn;
  final DateTime? timeOut;
  final String groupPhotoUrl;
  final String recordedBy;
  final DateTime createdAt;

  AttendanceModel({
    required this.id,
    required this.employeeId,
    required this.employeeName,
    required this.companyId,
    required this.attendanceDate,
    this.timeIn,
    this.timeOut,
    required this.groupPhotoUrl,
    required this.recordedBy,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'employeeId': employeeId,
      'employeeName': employeeName,
      'companyId': companyId,
      'attendanceDate': Timestamp.fromDate(attendanceDate),
      'timeIn': timeIn != null
          ? Timestamp.fromDate(timeIn!)
          : null,
      'timeOut': timeOut != null
          ? Timestamp.fromDate(timeOut!)
          : null,
      'groupPhotoUrl': groupPhotoUrl,
      'recordedBy': recordedBy,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  factory AttendanceModel.fromMap(
    String id,
    Map<String, dynamic> map,
  ) {
    return AttendanceModel(
      id: id,
      employeeId: map['employeeId'] ?? '',
      employeeName: map['employeeName'] ?? '',
      companyId: map['companyId'] ?? '',
      attendanceDate:
          (map['attendanceDate'] as Timestamp).toDate(),
      timeIn: map['timeIn'] != null
          ? (map['timeIn'] as Timestamp).toDate()
          : null,
      timeOut: map['timeOut'] != null
          ? (map['timeOut'] as Timestamp).toDate()
          : null,
      groupPhotoUrl: map['groupPhotoUrl'] ?? '',
      recordedBy: map['recordedBy'] ?? '',
      createdAt: (map['createdAt'] as Timestamp).toDate(),
    );
  }
}
