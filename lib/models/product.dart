class Product {
  final int id;
  final String name, tagline, description, price, currency, image;
  final Map<String, String> specs;

  const Product({
    required this.id,
    required this.name,
    required this.tagline,
    required this.description,
    required this.price,
    required this.currency,
    required this.image,
    required this.specs,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    if (json
        case {
          'id': int id,
          'name': String name,
          'tagline': String tagline,
          'description': String description,
          'price': String price,
          'currency': String currency,
          'image': String image,
          'specs': Map<String, dynamic> specs,
        }
        when id > 0 &&
            name.trim().isNotEmpty &&
            price.trim().isNotEmpty &&
            specs.values.every((value) => value is String)) {
      return Product(
        id: id,
        name: name,
        tagline: tagline,
        description: description,
        price: price,
        currency: currency,
        image: image,
        specs: Map<String, String>.from(specs),
      );
    }
    throw const FormatException('Geçersiz ürün kaydı.');
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'tagline': tagline,
    'description': description,
    'price': price,
    'currency': currency,
    'image': image,
    'specs': specs,
  };
}
