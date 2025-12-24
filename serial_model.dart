class SerialModel {
  final String serial;
  final String status;

  SerialModel({required this.serial, required this.status});

  factory SerialModel.fromJson(Map<String, dynamic> json) {
    return SerialModel(
      serial: json['serial'] ?? '',
      status: json['status'] ?? '',
    );
  }
}
