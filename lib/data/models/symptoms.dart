import 'package:uuid/uuid.dart';

class Symptoms {
  String id;
  String kode;
  String gejala;
  int? bobot;
  String? imageUrl;

  Symptoms({
    required this.id,
    required this.kode,
    required this.gejala,
    required this.bobot,
    required this.imageUrl,
  });

  factory Symptoms.fromJson(Map<String, dynamic> json) => Symptoms(
        id: const Uuid().v4(),
        kode: json["KODE"],
        gejala: json["GEJALA"],
        bobot: json["BOBOT"],
        imageUrl: json["IMAGE_URL"],
      );

  Map<String, dynamic> toJson() => {
        "KODE": kode,
        "GEJALA": gejala,
        "BOBOT": bobot,
        "IMAGE_URL": imageUrl,
      };
}
