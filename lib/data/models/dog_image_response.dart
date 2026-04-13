import 'package:json_annotation/json_annotation.dart';

part 'dog_image_response.g.dart';

@JsonSerializable(createToJson: false)
class DogImageResponse {
  @JsonKey(name: 'message')
  final String imageUrl;

  @JsonKey(name: 'status')
  final String status;

  const DogImageResponse({
    required this.imageUrl,
    required this.status,
  });

  factory DogImageResponse.fromJson(Map<String, dynamic> json) =>
      _$DogImageResponseFromJson(json);
}
