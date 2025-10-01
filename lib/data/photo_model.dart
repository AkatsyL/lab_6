class Photo {
  final int id;
  final String imgSrc;
  final String earthDate;
  final Rover rover;
  final Camera camera;

  Photo({
    required this.id,
    required this.imgSrc,
    required this.earthDate,
    required this.rover,
    required this.camera,
  });

  factory Photo.fromJson(Map<String, dynamic> json) {
    final rawUrl = json['img_src'] as String;
    final secureUrl = rawUrl.startsWith('http://')
        ? rawUrl.replaceFirst('http://', 'https://')
        : rawUrl;

    return Photo(
      id: json['id'],
      imgSrc: secureUrl,
      earthDate: json['earth_date'],
      rover: Rover.fromJson(json['rover']),
      camera: Camera.fromJson(json['camera']),
    );
  }
}

class Rover {
  final String name;
  final String status;

  Rover({required this.name, required this.status});

  factory Rover.fromJson(Map<String, dynamic> json) {
    return Rover(
      name: json['name'],
      status: json['status'],
    );
  }
}

class Camera {
  final String fullName;

  Camera({required this.fullName});

  factory Camera.fromJson(Map<String, dynamic> json) {
    return Camera(
      fullName: json['full_name'],
    );
  }
}
