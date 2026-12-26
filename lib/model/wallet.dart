
import 'package:uuid/uuid.dart';

const uuid = Uuid();

class Wallet {
  final String id;
  final String userID;
  final String name;
  final String balance;
  final String currency;

  Wallet({
    required this.userID,
    required this.name,
    required this.balance,
    required this.currency

  }) : id = uuid.v4() ;
}