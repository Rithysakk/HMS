class EmergencyContact {
  final String name;
  final String relationship;
  final String contact;
  final String address;

  EmergencyContact({
    required this.name,
    required this.relationship,
    required this.contact,
    required this.address,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'relationship': relationship,
      'contact': contact,
      'address': address,
    };
  }

  factory EmergencyContact.fromJson(Map<String, dynamic> json) {
    return EmergencyContact(
      name: json['name'] as String,
      relationship: json['relationship'] as String,
      contact: json['contact'] as String,
      address: json['address'] as String,
    );
  }
}