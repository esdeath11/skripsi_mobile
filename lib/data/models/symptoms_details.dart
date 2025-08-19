import 'package:sipar_mobile/config/constant/constant.dart';

class SymptomsDetails {
  String kode;
  String gejala;
  int bobot;
  String? imageUrl;

  SymptomsDetails({
    required this.kode,
    required this.gejala,
    required this.bobot,
    required this.imageUrl,
  });

  factory SymptomsDetails.fromJson(Map<String, dynamic> json) =>
      SymptomsDetails(
        kode: json["KODE"],
        gejala: json["GEJALA"],
        bobot: json["BOBOT"],
        imageUrl: "$API_ENDPOINT/image/gejala/${json["KODE"]}",
      );

  Map<String, dynamic> toJson() => {
        "KODE": kode,
        "GEJALA": gejala,
        "BOBOT": bobot,
        "IMAGE_URL": imageUrl,
      };
}
