class Product {
  final String id;
  final String name;
  final String category;
  final int price;
  final String imageUrl;
  final List<String> galleryImages;
  final List<String> availableColors;
  final String description;
  final Map<String, String> specifications;

  Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.imageUrl,
    this.galleryImages = const [],
    this.availableColors = const [],
    this.description = '',
    this.specifications = const {},
  });

  List<String> get allImages {
    if (galleryImages.isEmpty) {
      return [imageUrl];
    }
    return [imageUrl, ...galleryImages];
  }
}