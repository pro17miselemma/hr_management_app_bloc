import 'package:equatable/equatable.dart';

class Employee extends Equatable {
  final int? id;
  final String email;
  final String firstName;
  final String lastName;
  final String avatar;

  const Employee({
    this.id,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.avatar,
  });

  String get fullName => '$firstName $lastName'.trim().isEmpty ? 'Unknown Employee' : '$firstName $lastName';

  factory Employee.fromJson(Map<String, dynamic> json) {
    String firstName = '';
    String lastName = '';

    if (json['name'] != null) {
      String fullName = json['name'].toString();
      List<String> parts = fullName.split(' ');
      if (parts.isNotEmpty) {
        firstName = parts[0];
        if (parts.length > 1) {
          lastName = parts.sublist(1).join(' ');
        }
      }
    } else {
      firstName = json['first_name']?.toString() ?? json['firstName']?.toString() ?? '';
      lastName = json['last_name']?.toString() ?? json['lastName']?.toString() ?? '';
    }

    return Employee(
      id: json['id'] is int ? json['id'] : int.tryParse(json['id']?.toString() ?? ''),
      email: json['email']?.toString() ?? '',
      firstName: firstName,
      lastName: lastName,
      avatar: json['avatar']?.toString() ?? 
              'https://ui-avatars.com/api/?name=${firstName}+${lastName}&background=random',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'email': email,
      'name': '$firstName $lastName'.trim(),
      'first_name': firstName,
      'last_name': lastName,
      'avatar': avatar,
    };
  }

  Employee copyWith({
    int? id,
    String? email,
    String? firstName,
    String? lastName,
    String? avatar,
  }) {
    return Employee(
      id: id ?? this.id,
      email: email ?? this.email,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      avatar: avatar ?? this.avatar,
    );
  }

  @override
  List<Object?> get props => [id, email, firstName, lastName, avatar];
}
