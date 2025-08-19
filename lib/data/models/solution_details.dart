import 'package:sipar_mobile/config/constant/constant.dart';

class SolutionDetails {
  String kodeSolusi;
  String kodePenyakit;
  String kodeGejala;
  String bobotPenyakit;
  int bobotTotal;
  List<String> solusi;
  String? imageUrl;

  SolutionDetails({
    required this.kodeSolusi,
    required this.kodePenyakit,
    required this.kodeGejala,
    required this.bobotPenyakit,
    required this.bobotTotal,
    required this.solusi,
    required this.imageUrl,
  });

  factory SolutionDetails.fromJson(Map<String, dynamic> json) =>
      SolutionDetails(
        kodeSolusi: json["KODE_SOLUSI"],
        kodePenyakit: json["KODE_PENYAKIT"],
        kodeGejala: json["KODE_GEJALA"],
        bobotPenyakit: json["BOBOT_PENYAKIT"],
        bobotTotal: json["BOBOT_TOTAL"],
        solusi: (json["SOLUSI"] as String).split("|"),
        imageUrl: "$API_ENDPOINT/image/penyakit/${json["KODE_PENYAKIT"]}",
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
