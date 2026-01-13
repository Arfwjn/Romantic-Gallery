class GalleryItem {
  final String id;
  final String imagePath;
  final String title;
  final String description;
  final DateTime dateTime;
  final String? label;
  final String? audioPath;
  final double? latitude;
  final double? longitude;
  final String? locationName;
  final bool isFavorite;

  GalleryItem({
    required this.id,
    required this.imagePath,
    required this.title,
    required this.description,
    required this.dateTime,
    this.label,
    this.audioPath,
    this.latitude,
    this.longitude,
    this.locationName,
    this.isFavorite = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'imagePath': imagePath,
      'title': title,
      'description': description,
      'dateTime': dateTime.toIso8601String(),
      'label': label,
      'audioPath': audioPath,
      'latitude': latitude,
      'longitude': longitude,
      'locationName': locationName,
      'isFavorite': isFavorite ? 1 : 0,
    };
  }

  factory GalleryItem.fromMap(Map<String, dynamic> map) {
    return GalleryItem(
      id: map['id'],
      imagePath: map['imagePath'],
      title: map['title'],
      description: map['description'],
      dateTime: DateTime.parse(map['dateTime']),
      label: map['label'],
      audioPath: map['audioPath'],
      latitude: map['latitude'],
      longitude: map['longitude'],
      locationName: map['locationName'],
      isFavorite: map['isFavorite'] == 1,
    );
  }

  GalleryItem copyWith({
    String? id,
    String? imagePath,
    String? title,
    String? description,
    DateTime? dateTime,
    String? label,
    String? audioPath,
    double? latitude,
    double? longitude,
    String? locationName,
    bool? isFavorite,
  }) {
    return GalleryItem(
      id: id ?? this.id,
      imagePath: imagePath ?? this.imagePath,
      title: title ?? this.title,
      description: description ?? this.description,
      dateTime: dateTime ?? this.dateTime,
      label: label ?? this.label,
      audioPath: audioPath ?? this.audioPath,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      locationName: locationName ?? this.locationName,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}
