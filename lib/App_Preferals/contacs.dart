import 'dart:typed_data';

class Contacs {
  final String name;
  final String number;
  final String email;
  final Uint8List? imageBytes;

  Contacs({
    required this.name,
    required this.number,
    required this.email,
    this.imageBytes,
  });
}
