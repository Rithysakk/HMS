class VitalSigns {
  final double temperature;    // in Celsius
  final int heartRate;        // beats per minute
  final int respiratoryRate;  // breaths per minute
  final int bloodPressureSystolic;
  final int bloodPressureDiastolic;
  final int oxygenSaturation; // percentage
  final DateTime timestamp;

  VitalSigns({
    required this.temperature,
    required this.heartRate,
    required this.respiratoryRate,
    required this.bloodPressureSystolic,
    required this.bloodPressureDiastolic,
    required this.oxygenSaturation,
    required this.timestamp,
  });

  Map<String, dynamic> toJson() {
    return {
      'temperature': temperature,
      'heartRate': heartRate,
      'respiratoryRate': respiratoryRate,
      'bloodPressureSystolic': bloodPressureSystolic,
      'bloodPressureDiastolic': bloodPressureDiastolic,
      'oxygenSaturation': oxygenSaturation,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  factory VitalSigns.fromJson(Map<String, dynamic> json) {
    return VitalSigns(
      temperature: json['temperature'] as double,
      heartRate: json['heartRate'] as int,
      respiratoryRate: json['respiratoryRate'] as int,
      bloodPressureSystolic: json['bloodPressureSystolic'] as int,
      bloodPressureDiastolic: json['bloodPressureDiastolic'] as int,
      oxygenSaturation: json['oxygenSaturation'] as int,
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  @override
  String toString() {
    return '''
      Temperature: $temperature°C
      Heart Rate: $heartRate bpm
      Respiratory Rate: $respiratoryRate bpm
      Blood Pressure: $bloodPressureSystolic/$bloodPressureDiastolic mmHg
      O2 Saturation: $oxygenSaturation%
      Recorded: ${timestamp.toLocal()}
    ''';
  }
}