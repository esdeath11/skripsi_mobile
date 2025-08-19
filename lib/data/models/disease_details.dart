import 'package:sipar_mobile/config/constant/constant.dart';

class DiseaseDetails {
  String kode;
  String? penyakit;
  String? imageUrl;

  DiseaseDetails({
    required this.kode,
    required this.penyakit,
    required this.imageUrl,
  });

  factory DiseaseDetails.fromJson(Map<String, dynamic> json) => DiseaseDetails(
        kode: json["KODE"],
        penyakit: json["PENYAKIT"],
        // imageUrl: "$API_ENDPOINT/image/penyakit?id=${json["KODE"]}",
        imageUrl: "$API_ENDPOINT/image/penyakit/${json["KODE"]}",
      );

  Map<String, dynamic> toJson() => {
        "KODE": kode,
        "PENYAKIT": penyakit,
        "IMAGE_URL": imageUrl,
      };
}
