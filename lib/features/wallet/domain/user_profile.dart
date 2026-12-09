import 'package:flutter/foundation.dart';

@immutable
class UserProfile {
  const UserProfile({required this.fullName});

  final String fullName;

  String get firstName => fullName.split(' ').first;
}
