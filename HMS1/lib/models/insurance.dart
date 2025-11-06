class Insurance {
  final String provider;
  final String policyNumber;
  final String groupNumber;
  final DateTime validUntil;
  final String? primaryHolder;

  Insurance({
    required this.provider,
    required this.policyNumber,
    required this.groupNumber,
    required this.validUntil,
    this.primaryHolder,
  });

  Map<String, dynamic> toJson() {
    return {
      'provider': provider,
      'policyNumber': policyNumber,
      'groupNumber': groupNumber,
      'validUntil': validUntil.toIso8601String(),
      'primaryHolder': primaryHolder,
    };
  }

  factory Insurance.fromJson(Map<String, dynamic> json) {
    return Insurance(
      provider: json['provider'] as String,
      policyNumber: json['policyNumber'] as String,
      groupNumber: json['groupNumber'] as String,
      validUntil: DateTime.parse(json['validUntil'] as String),
      primaryHolder: json['primaryHolder'] as String?,
    );
  }
}