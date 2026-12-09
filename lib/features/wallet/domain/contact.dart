import 'package:flutter/foundation.dart';

@immutable
class Contact {
  const Contact({
    required this.id,
    required this.name,
    required this.accountNumber,
  });

  final String id;
  final String name;
  final String accountNumber;

  String get firstName => name.split(' ').first;
}
