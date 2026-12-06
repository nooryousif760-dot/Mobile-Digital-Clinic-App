enum UserRole { patient, field, consultant, admin }

enum AppLanguage { ar, en }

enum LoginState { normal, focus, error, loading, success, disabled }

enum SyncState { online, offline, syncing, success, error }

enum AppScreen {
  splash,
  onboarding,
  login,
  signup,
  home,
  booking,
  appointments,
  record,
  prescriptions,
  labs,
  notifications,
  map,
  profile,
  field,
  doctorRecord,
  telemedicine,
  consultant,
  admin,
  reports,
  patientSearch,
  qrScan,
  inventory,
  dailyAppointments,
  vitalSigns,
  diagnosis,
  addPrescription,
  consultationNotes,
}

class Patient {
  const Patient({
    required this.id,
    required this.nameAr,
    required this.nameEn,
    required this.phone,
    this.bloodType = 'O+',
  });

  final String id;
  final String nameAr;
  final String nameEn;
  final String phone;
  final String bloodType;

  Map<String, Object?> toMap() => {
        'id': id,
        'name_ar': nameAr,
        'name_en': nameEn,
        'phone': phone,
        'blood_type': bloodType,
      };
}

class Appointment {
  const Appointment({
    this.id,
    required this.patientId,
    required this.startsAt,
    required this.locationAr,
    required this.locationEn,
    this.status = 'scheduled',
    this.syncStatus = 'pending',
  });

  final int? id;
  final String patientId;
  final DateTime startsAt;
  final String locationAr;
  final String locationEn;
  final String status;
  final String syncStatus;

  Map<String, Object?> toMap() => {
        'id': id,
        'patient_id': patientId,
        'starts_at': startsAt.toIso8601String(),
        'location_ar': locationAr,
        'location_en': locationEn,
        'status': status,
        'sync_status': syncStatus,
      };
}
