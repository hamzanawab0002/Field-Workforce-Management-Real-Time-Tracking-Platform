enum Role {
  employee,
  supervisor,
  admin,
}

class User {
  final String id;
  final String name;
  final String email;
  final Role role;
  final String avatarUrl;

  const User({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    this.avatarUrl = '',
  });

  factory User.employee() => const User(
        id: 'FE-1042',
        name: 'Aliza Latif',
        email: 'aliza@fieldpulse.com',
        role: Role.employee,
      );

  factory User.supervisor() => const User(
        id: 'SV-201',
        name: 'S. Raza',
        email: 'raza@fieldpulse.com',
        role: Role.supervisor,
      );

  factory User.admin() => const User(
        id: 'AD-001',
        name: 'Admin User',
        email: 'admin@fieldpulse.com',
        role: Role.admin,
      );
}
