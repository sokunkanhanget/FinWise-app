
import 'package:uuid/uuid.dart';

const uuid = Uuid();

class User {
  final String id;
  final String fullName;
  final String email;
  final String mobileNumber;
  final DateTime? dateOfBirth;
  final DateTime? createdAt;

  User({
    required this.fullName,
    required this.email,
    required this.mobileNumber,
    this.dateOfBirth,
    this.createdAt,
  }) : id = uuid.v4();
}
