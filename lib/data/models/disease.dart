import 'package:uuid/uuid.dart';

class Disease {
  String id;
  String kode;
  String? penyakit;
  String? imageUrl;

  Disease({
    required this.id,
    required this.kode,
    required this.penyakit,
    required this.imageUrl,
  });

  factory Disease.fromJson(Map<String, dynamic> json) => Disease(
        id: const Uuid().v4(),
        kode: json["KODE"],
        penyakit: json["PENYAKIT"],
        imageUrl: json["IMAGE_URL"],
      );

  Map<String, dynamic> toJson() => {
        "KODE": kode,
        "PENYAKIT": penyakit,
        "IMAGE_URL": imageUrl,
      };
}
