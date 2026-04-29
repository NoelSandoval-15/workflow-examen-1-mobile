import '../domain/profile_model.dart';

class ProfileService {
  Future<ProfileModel?> getProfile() async {
    return const ProfileModel(
      id: '1',
      fullName: 'Juan Perez Garcia',
      email: 'admin@gmail.com',
      documentNumber: '12345678-A',
      phone: '+34 612 345 678',
    );
  }
}
