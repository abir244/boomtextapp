class UserModel {
  final String id;
  final String name;
  final String email;
  final String? imageUrl;
  final bool isOnline;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.imageUrl,
    this.isOnline = false,
  });

  factory UserModel.mock(int index) {
    return UserModel(
      id: 'user_$index',
      name: 'User $index',
      email: 'user$index@example.com',
      isOnline: index % 2 == 0,
    );
  }
}
