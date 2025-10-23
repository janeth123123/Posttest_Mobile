class AntiqueClock {
  final String name;
  final String era;
  final String origin;
  final String description;
  final String imageUrl;
  final double price; // Harga dalam juta Rupiah

  AntiqueClock({
    required this.name,
    required this.era,
    required this.origin,
    required this.description,
    required this.imageUrl,
    required this.price,
  });

  String get formattedPrice => 'Rp${price.toStringAsFixed(1)} jt';
}