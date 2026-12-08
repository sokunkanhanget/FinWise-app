
class SignUpRequest {
  final String fullName;
  final String email;
  final String mobileNumber;
  final DateTime dateOfBirth;
  final String password;
  final String confirmPassword;

  SignUpRequest({
    required this.fullName,
    required this.email,
    required this.mobileNumber,
    required this.dateOfBirth,
    required this.password,
    required this.confirmPassword,
  });

}
