class DogImage {
  final String status;
  final String imageUrl;

  DogImage({required this.status, required this.imageUrl});

  factory DogImage.fromJson(Map<String, dynamic> json) {
    return DogImage(
      status: json['status'] as String,
      imageUrl: json['message'] as String,
    );
  }
}
