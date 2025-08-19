import 'package:uuid/uuid.dart';

class Solution {
  String id;
  String kodeSolusi;
  String kodePenyakit;
  String kodeGejala;
  String bobotPenyakit;
  int bobotTotal;
  List<String> solusi;
  String? imageUrl;

  Solution({
    required this.kodeSolusi,
    required this.kodePenyakit,
    required this.kodeGejala,
    required this.bobotPenyakit,
    required this.bobotTotal,
    required this.solusi,
    required this.imageUrl,
    required this.id,
  });

  factory Solution.fromJson(Map<String, dynamic> json) => Solution(
        id: const Uuid().v4(),
        kodeSolusi: json["KODE_SOLUSI"],
        kodePenyakit: json["KODE_PENYAKIT"],
        kodeGejala: json["KODE_GEJALA"],
        bobotPenyakit: json["BOBOT_PENYAKIT"],
        bobotTotal: json["BOBOT_TOTAL"],
        solusi: (json["SOLUSI"] as String).split("|"),
        imageUrl: json["IMAGE_URL"],
      );

  Map<String, dynamic> toJson() => {
        "KODE_SOLUSI": kodeSolusi,
        "KODE_PENYAKIT": kodePenyakit,
        "KODE_GEJALA": kodeGejala,
        "BOBOT_PENYAKIT": bobotPenyakit,
        "BOBOT_TOTAL": bobotTotal,
        "SOLUSI": solusi,
        "IMAGE_URL": imageUrl,
      };
}
