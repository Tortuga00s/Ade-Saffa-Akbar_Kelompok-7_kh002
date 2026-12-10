class LabLoan {
  final int id;
  final String equipmentName;
  final String borrowerName;
  final bool isReturned;
  final double latitude;
  final double longitude;
  final String labName;
  final String notes;
  final DateTime borrowedAt;

  LabLoan({
    required this.id,
    required this.equipmentName,
    required this.borrowerName,
    required this.isReturned,
    required this.latitude,
    required this.longitude,
    this.labName = 'Lab Kampus',
    this.notes = '',
    DateTime? borrowedAt,
  }) : borrowedAt = borrowedAt ?? DateTime.now();

  bool get isBorrowed => !isReturned;

  String get formattedCoordinates =>
      '${latitude.toStringAsFixed(5)}, ${longitude.toStringAsFixed(5)}';

  LabLoan copyWith({
    int? id,
    String? equipmentName,
    String? borrowerName,
    bool? isReturned,
    double? latitude,
    double? longitude,
    String? labName,
    String? notes,
    DateTime? borrowedAt,
  }) {
    return LabLoan(
      id: id ?? this.id,
      equipmentName: equipmentName ?? this.equipmentName,
      borrowerName: borrowerName ?? this.borrowerName,
      isReturned: isReturned ?? this.isReturned,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      labName: labName ?? this.labName,
      notes: notes ?? this.notes,
      borrowedAt: borrowedAt ?? this.borrowedAt,
    );
  }

  factory LabLoan.fromJson(Map<String, dynamic> json) {
    final userId = json['userId'] ?? 1;
    final rawEquipment =
        json['equipmentName'] ?? json['title'] ?? 'Alat Lab';
    final rawBorrower =
        json['borrowerName'] ?? 'Mahasiswa Lab $userId';

    return LabLoan(
      id: (json['id'] as num?)?.toInt() ?? 0,
      equipmentName: rawEquipment.toString(),
      borrowerName: rawBorrower.toString(),
      isReturned: json['isReturned'] as bool? ?? false,
      latitude: (json['latitude'] as num?)?.toDouble() ?? 0.0,
      longitude: (json['longitude'] as num?)?.toDouble() ?? 0.0,
      labName: json['labName']?.toString() ?? 'Lab Kampus',
      notes: json['notes']?.toString() ?? '',
      borrowedAt: json['borrowedAt'] != null
          ? DateTime.tryParse(json['borrowedAt'].toString()) ?? DateTime.now()
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'equipmentName': equipmentName,
      'borrowerName': borrowerName,
      'isReturned': isReturned,
      'latitude': latitude,
      'longitude': longitude,
      'labName': labName,
      'notes': notes,
      'borrowedAt': borrowedAt.toIso8601String(),
    };
  }
}
