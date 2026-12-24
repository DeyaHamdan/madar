import 'package:uuid/uuid.dart';
import '../../domain/models/user.dart';
import '../../domain/models/provider.dart';
import '../../domain/models/drone.dart';
import '../../domain/models/mission_request.dart';

class MockData {
  static const _uuid = Uuid();

  static final User currentUser = User(
    id: _uuid.v4(),
    fullName: 'Ahmed Al-Masri',
    email: 'ahmed@example.com',
    phoneNumber: '+962 79 123 4567',
  );

  static final List<Provider> providers = [
    Provider(
      id: _uuid.v4(),
      name: 'SkyTech Solutions',
      description: 'Leading provider of aerial photography and surveying.',
      logoUrl: '',
      rating: 4.8,
      reviewsCount: 124,
      basePricePerHour: 150.0,
    ),
    Provider(
      id: _uuid.v4(),
      name: 'AgriDrones JO',
      description: 'Specialized in agricultural monitoring and crop analysis.',
      logoUrl: '',
      rating: 4.5,
      reviewsCount: 89,
      basePricePerHour: 120.0,
    ),
  ];

  static final List<Drone> drones = [
    Drone(
      id: _uuid.v4(),
      providerId: providers[0].id,
      modelName: 'DJI Matrice 300 RTK',
      registrationNumber: 'JO-DRN-001',
      capabilities: ['4K Camera', 'Thermal Imaging', 'LIDAR'],
    ),
  ];

  static final List<MissionRequest> missions = [];
}
