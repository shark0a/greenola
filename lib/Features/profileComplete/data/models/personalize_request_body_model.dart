class PersonalizeRequestBodyModel {
  final String firstName;
  final String lastName;
  final String gender;
  final String dateOfBirth; 
  final String email;
  final bool forceSkip;
  final String phone;

  PersonalizeRequestBodyModel({
    required this.firstName,
    required this.lastName,
    required this.gender,
    required this.dateOfBirth,
    required this.email,
    required this.forceSkip,
    required this.phone,
  });

  Map<String, dynamic> toJson() {
    return {
      'first_name': firstName,
      'last_name': lastName,
      'gender': gender,
      'date_of_birth': dateOfBirth,
      'email': email,
      'force_skip': forceSkip,
      'phone': phone,
    };
  }
}
