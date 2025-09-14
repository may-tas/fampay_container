class CardImageModel {
  final String imageType;
  final String? assetType;
  final String? imageUrl;
  final double? aspectRatio;

  CardImageModel({
    required this.imageType,
    this.assetType,
    this.imageUrl,
    this.aspectRatio,
  });

  factory CardImageModel.fromJson(Map<String, dynamic> json) {
    return CardImageModel(
      imageType: json['image_type'] ?? '',
      assetType: json['asset_type'],
      imageUrl: json['image_url'],
      aspectRatio: json['aspect_ratio']?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'image_type': imageType,
      'asset_type': assetType,
      'image_url': imageUrl,
      'aspect_ratio': aspectRatio,
    };
  }

  bool get isExternal => imageType == 'ext' || imageType == 'external';
  bool get isAsset => imageType == 'asset';

  @override
  String toString() {
    return 'CardImageModel(imageType: $imageType, imageUrl: $imageUrl, aspectRatio: $aspectRatio)';
  }
}
