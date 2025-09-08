// lib/database/model/epa_assesment/practical_activities_detail_request_model.dart
class PracticalActivitiesDetailRequestModel {
  final int idLogKegiatanPraktik;
  final bool showRelatedData;
  final List<String> additionalRelations;
  final bool showFullPathUrl;

  PracticalActivitiesDetailRequestModel({
    required this.idLogKegiatanPraktik,
    this.showRelatedData = true,
    this.additionalRelations = const [],
    this.showFullPathUrl = false,
  });

  Map<String, dynamic> toJson() {
    return {
      "id_log_kegiatan_praktik": idLogKegiatanPraktik,
      "showRelatedData": showRelatedData,
      "additionalRelations": additionalRelations,
      "showFullPathUrl": showFullPathUrl,
    };
  }
}
