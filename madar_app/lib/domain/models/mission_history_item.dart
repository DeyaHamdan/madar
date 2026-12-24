import 'mission_request.dart';

class MissionHistoryItem {
  final String id;
  final String title;
  final String providerName;
  final String location;
  final String date;
  final String time;
  final MissionState status;
  final bool isUserCreated;
  final String? imageUrl;
  final String? droneIconPath;
  final String? droneName;
  final String? missionPurpose;

  const MissionHistoryItem({
    required this.id,
    required this.title,
    required this.providerName,
    required this.location,
    required this.date,
    required this.time,
    required this.status,
    this.isUserCreated = false,
    this.imageUrl,
    this.droneIconPath,
    this.droneName,
    this.missionPurpose,
  });

  MissionHistoryItem copyWith({
    String? id,
    String? title,
    String? providerName,
    String? location,
    String? date,
    String? time,
    MissionState? status,
    bool? isUserCreated,
    String? imageUrl,
    String? droneIconPath,
    String? droneName,
    String? missionPurpose,
  }) {
    return MissionHistoryItem(
      id: id ?? this.id,
      title: title ?? this.title,
      providerName: providerName ?? this.providerName,
      location: location ?? this.location,
      date: date ?? this.date,
      time: time ?? this.time,
      status: status ?? this.status,
      isUserCreated: isUserCreated ?? this.isUserCreated,
      imageUrl: imageUrl ?? this.imageUrl,
      droneIconPath: droneIconPath ?? this.droneIconPath,
      droneName: droneName ?? this.droneName,
      missionPurpose: missionPurpose ?? this.missionPurpose,
    );
  }
}

const mockHistoryMissions = [
  MissionHistoryItem(
    id: '#10425',
    title: 'Aerial Photography',
    providerName: 'SkyVision',
    location: 'Main St, Amman, Jordan',
    date: 'April 25, 2026',
    time: '11:00AM - 12:00PM',
    status: MissionState.pending,
    imageUrl: 'assets/images/history/aerial_photography_thumb.png',
    droneIconPath: 'assets/images/history/provider_drone_icon.svg',
  ),
  MissionHistoryItem(
    id: '#10407',
    title: 'Inspection',
    providerName: 'DroneTech',
    location: 'Industrial Area, Zarqa, Jordan',
    date: 'April 20, 2026',
    time: '2:00PM - 3:00PM',
    status: MissionState.approved,
    imageUrl: 'assets/images/history/inspection_thumb.png',
    droneIconPath: 'assets/images/history/provider_drone_icon.svg',
  ),
  MissionHistoryItem(
    id: '#10389',
    title: 'Survey & Mapping',
    providerName: 'SkyEyes',
    location: 'Downtown, Irbid, Jordan',
    date: 'April 15, 2026',
    time: '2:00PM - 3:00PM',
    status: MissionState.rejected,
    imageUrl: 'assets/images/history/survey_mapping_thumb.png',
    droneIconPath: 'assets/images/history/provider_drone_icon.svg',
  ),
  MissionHistoryItem(
    id: '#10330',
    title: 'Pesticide Spraying',
    providerName: 'AgriAir',
    location: 'Green Vally Farm, Madaba',
    date: 'April 15, 2026',
    time: '8:00AM - 10:00AM',
    status: MissionState.active, // In Progress
    imageUrl: 'assets/images/history/pesticide_spraying_thumb.png',
    droneIconPath: 'assets/images/history/provider_drone_icon.svg',
  ),
  MissionHistoryItem(
    id: '#1010',
    title: 'Graduation Photography',
    providerName: 'SkyVision',
    location: 'Yarmouk University, Irbid',
    date: 'Jun 25, 2026',
    time: '12:00PM - 1:00PM',
    status: MissionState.completed,
    imageUrl: 'assets/images/history/graduation_photography_thumb.png',
    droneIconPath: 'assets/images/history/provider_drone_icon.svg',
  ),
];
