// To parse this JSON data, do
//
//     final researchResponseIndex = researchResponseIndexFromJson(jsonString);

import 'package:hive/hive.dart';
import 'dart:convert';

part 'research_response_index.g.dart';

ResearchResponseIndex researchResponseIndexFromJson(String str) =>
    ResearchResponseIndex.fromJson(json.decode(str));

String researchResponseIndexToJson(ResearchResponseIndex data) =>
    json.encode(data.toJson());

///Request
@HiveType(typeId: 1)
class ResearchResponseIndex {
  @HiveField(1)
  List<Datum> data;
  @HiveField(2)
  int dataCount;
  @HiveField(3)
  int status;
  @HiveField(4)
  String statusMessage;

  ResearchResponseIndex({
    required this.data,
    required this.dataCount,
    required this.status,
    required this.statusMessage,
  });

  ResearchResponseIndex copyWith({
    List<Datum>? data,
    int? dataCount,
    int? status,
    String? statusMessage,
  }) => ResearchResponseIndex(
    data: data ?? this.data,
    dataCount: dataCount ?? this.dataCount,
    status: status ?? this.status,
    statusMessage: statusMessage ?? this.statusMessage,
  );

  factory ResearchResponseIndex.fromJson(Map<String, dynamic> json) =>
      ResearchResponseIndex(
        data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
        dataCount: json["dataCount"],
        status: json["status"],
        statusMessage: json["statusMessage"],
      );

  Map<String, dynamic> toJson() => {
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
    "dataCount": dataCount,
    "status": status,
    "statusMessage": statusMessage,
  };
}

@HiveType(typeId: 2)
class Datum {
  @HiveField(1)
  dynamic desc;
  @HiveField(2)
  dynamic fileLink;
  @HiveField(3)
  List<History> history;
  @HiveField(4)
  int id;
  @HiveField(5)
  String inisiateDate;
  @HiveField(6)
  Konsulen konsulen;
  @HiveField(7)
  String konsulenId;
  @HiveField(8)
  Mahasiswa mahasiswa;
  @HiveField(9)
  String mahasiswaId;
  @HiveField(10)
  String nama;
  @HiveField(11)
  StateStatuses stateStatus;

  Datum({
    required this.desc,
    required this.fileLink,
    required this.history,
    required this.id,
    required this.inisiateDate,
    required this.konsulen,
    required this.konsulenId,
    required this.mahasiswa,
    required this.mahasiswaId,
    required this.nama,
    required this.stateStatus,
  });

  Datum copyWith({
    dynamic desc,
    dynamic fileLink,
    List<History>? history,
    int? id,
    String? inisiateDate,
    Konsulen? konsulen,
    String? konsulenId,
    Mahasiswa? mahasiswa,
    String? mahasiswaId,
    String? nama,
    StateStatuses? stateStatus,
  }) => Datum(
    desc: desc ?? this.desc,
    fileLink: fileLink ?? this.fileLink,
    history: history ?? this.history,
    id: id ?? this.id,
    inisiateDate: inisiateDate ?? this.inisiateDate,
    konsulen: konsulen ?? this.konsulen,
    konsulenId: konsulenId ?? this.konsulenId,
    mahasiswa: mahasiswa ?? this.mahasiswa,
    mahasiswaId: mahasiswaId ?? this.mahasiswaId,
    nama: nama ?? this.nama,
    stateStatus: stateStatus ?? this.stateStatus,
  );

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    desc: json["desc"],
    fileLink: json["file_link"],
    history: List<History>.from(
      json["history"].map((x) => History.fromJson(x)),
    ),
    id: json["id"],
    inisiateDate: json["inisiate_date"],
    konsulen: Konsulen.fromJson(json["konsulen"]),
    konsulenId: json["konsulen_id"],
    mahasiswa: Mahasiswa.fromJson(json["mahasiswa"]),
    mahasiswaId: json["mahasiswa_id"],
    nama: json["nama"],
    stateStatus: StateStatuses.fromJson(json["state_status"]),
  );

  Map<String, dynamic> toJson() => {
    "desc": desc,
    "file_link": fileLink,
    "history": List<dynamic>.from(history.map((x) => x.toJson())),
    "id": id,
    "inisiate_date": inisiateDate,
    "konsulen": konsulen.toJson(),
    "konsulen_id": konsulenId,
    "mahasiswa": mahasiswa.toJson(),
    "mahasiswa_id": mahasiswaId,
    "nama": nama,
    "state_status": stateStatus.toJson(),
  };
}

@HiveType(typeId: 3)
class History {
  @HiveField(1)
  dynamic desc;
  @HiveField(2)
  int id;
  @HiveField(3)
  String researchId;
  @HiveField(4)
  StateStatus stateStatus;
  @HiveField(5)
  String stateStatusId;
  @HiveField(6)
  Status status;
  @HiveField(7)
  String statusId;
  @HiveField(8)
  String? tanggalWaktu;

  History({
    required this.desc,
    required this.id,
    required this.researchId,
    required this.stateStatus,
    required this.stateStatusId,
    required this.status,
    required this.statusId,
    required this.tanggalWaktu,
  });

  History copyWith({
    dynamic desc,
    int? id,
    String? researchId,
    StateStatus? stateStatus,
    String? stateStatusId,
    Status? status,
    String? statusId,
    String? tanggalWaktu,
  }) => History(
    desc: desc ?? this.desc,
    id: id ?? this.id,
    researchId: researchId ?? this.researchId,
    stateStatus: stateStatus ?? this.stateStatus,
    stateStatusId: stateStatusId ?? this.stateStatusId,
    status: status ?? this.status,
    statusId: statusId ?? this.statusId,
    tanggalWaktu: tanggalWaktu ?? this.tanggalWaktu,
  );

  factory History.fromJson(Map<String, dynamic> json) => History(
    desc: json["desc"],
    id: json["id"],
    researchId: json["research_id"],
    stateStatus: StateStatus.fromJson(json["state_status"]),
    stateStatusId: json["state_status_id"],
    status: Status.fromJson(json["status"]),
    statusId: json["status_id"],
    tanggalWaktu: json["tanggal_waktu"],
  );

  Map<String, dynamic> toJson() => {
    "desc": desc,
    "id": id,
    "research_id": researchId,
    "state_status": stateStatus.toJson(),
    "state_status_id": stateStatusId,
    "status": status.toJson(),
    "status_id": statusId,
    "tanggal_waktu": tanggalWaktu,
  };
}

@HiveType(typeId: 4)
class StateStatus {
  @HiveField(1)
  String category;
  @HiveField(2)
  String desc;
  @HiveField(3)
  int id;
  @HiveField(4)
  String name;
  @HiveField(5)
  String type;

  StateStatus({
    required this.category,
    required this.desc,
    required this.id,
    required this.name,
    required this.type,
  });

  StateStatus copyWith({
    String? category,
    String? desc,
    int? id,
    String? name,
    String? type,
  }) => StateStatus(
    category: category ?? this.category,
    desc: desc ?? this.desc,
    id: id ?? this.id,
    name: name ?? this.name,
    type: type ?? this.type,
  );

  factory StateStatus.fromJson(Map<String, dynamic> json) => StateStatus(
    category: json["category"],
    desc: json["desc"],
    id: json["id"],
    name: json["name"],
    type: json["type"],
  );

  Map<String, dynamic> toJson() => {
    "category": category,
    "desc": desc,
    "id": id,
    "name": name,
    "type": type,
  };
}

@HiveType(typeId: 5)
class Status {
  @HiveField(1)
  String category;
  @HiveField(2)
  String desc;
  @HiveField(3)
  int id;
  @HiveField(4)
  String name;
  @HiveField(5)
  String type;

  Status({
    required this.category,
    required this.desc,
    required this.id,
    required this.name,
    required this.type,
  });

  Status copyWith({
    String? category,
    String? desc,
    int? id,
    String? name,
    String? type,
  }) => Status(
    category: category ?? this.category,
    desc: desc ?? this.desc,
    id: id ?? this.id,
    name: name ?? this.name,
    type: type ?? this.type,
  );

  factory Status.fromJson(Map<String, dynamic> json) => Status(
    category: json["category"],
    desc: json["desc"],
    id: json["id"],
    name: json["name"],
    type: json["type"],
  );

  Map<String, dynamic> toJson() => {
    "category": category,
    "desc": desc,
    "id": id,
    "name": name,
    "type": type,
  };
}

@HiveType(typeId: 6)
class Konsulen {
  @HiveField(1)
  String? alamat;
  @HiveField(2)
  String avatar;
  @HiveField(3)
  String? cityId;
  @HiveField(4)
  String? districtId;
  @HiveField(5)
  int id;
  @HiveField(6)
  String kode;
  @HiveField(7)
  String kodeBpjs;
  @HiveField(8)
  String lulusan;
  @HiveField(9)
  String nama;
  @HiveField(10)
  String nik;
  @HiveField(11)
  String nip;
  @HiveField(12)
  dynamic noTelp;
  @HiveField(13)
  String? postalCode;
  @HiveField(14)
  String? provinceId;
  @HiveField(15)
  String spesialisasi;
  @HiveField(16)
  String userId;
  @HiveField(17)
  String? villageId;

  Konsulen({
    required this.alamat,
    required this.avatar,
    required this.cityId,
    required this.districtId,
    required this.id,
    required this.kode,
    required this.kodeBpjs,
    required this.lulusan,
    required this.nama,
    required this.nik,
    required this.nip,
    required this.noTelp,
    required this.postalCode,
    required this.provinceId,
    required this.spesialisasi,
    required this.userId,
    required this.villageId,
  });

  Konsulen copyWith({
    String? alamat,
    String? avatar,
    String? cityId,
    String? districtId,
    int? id,
    String? kode,
    String? kodeBpjs,
    String? lulusan,
    String? nama,
    String? nik,
    String? nip,
    dynamic noTelp,
    String? postalCode,
    String? provinceId,
    String? spesialisasi,
    String? userId,
    String? villageId,
  }) => Konsulen(
    alamat: alamat ?? this.alamat,
    avatar: avatar ?? this.avatar,
    cityId: cityId ?? this.cityId,
    districtId: districtId ?? this.districtId,
    id: id ?? this.id,
    kode: kode ?? this.kode,
    kodeBpjs: kodeBpjs ?? this.kodeBpjs,
    lulusan: lulusan ?? this.lulusan,
    nama: nama ?? this.nama,
    nik: nik ?? this.nik,
    nip: nip ?? this.nip,
    noTelp: noTelp ?? this.noTelp,
    postalCode: postalCode ?? this.postalCode,
    provinceId: provinceId ?? this.provinceId,
    spesialisasi: spesialisasi ?? this.spesialisasi,
    userId: userId ?? this.userId,
    villageId: villageId ?? this.villageId,
  );

  factory Konsulen.fromJson(Map<String, dynamic> json) => Konsulen(
    alamat: json["alamat"],
    avatar: json["avatar"],
    cityId: json["city_id"],
    districtId: json["district_id"],
    id: json["id"],
    kode: json["kode"],
    kodeBpjs: json["kode_bpjs"],
    lulusan: json["lulusan"],
    nama: json["nama"],
    nik: json["nik"],
    nip: json["nip"],
    noTelp: json["no_telp"],
    postalCode: json["postal_code"],
    provinceId: json["province_id"],
    spesialisasi: json["spesialisasi"],
    userId: json["user_id"],
    villageId: json["village_id"],
  );

  Map<String, dynamic> toJson() => {
    "alamat": alamat,
    "avatar": avatar,
    "city_id": cityId,
    "district_id": districtId,
    "id": id,
    "kode": kode,
    "kode_bpjs": kodeBpjs,
    "lulusan": lulusan,
    "nama": nama,
    "nik": nik,
    "nip": nip,
    "no_telp": noTelp,
    "postal_code": postalCode,
    "province_id": provinceId,
    "spesialisasi": spesialisasi,
    "user_id": userId,
    "village_id": villageId,
  };
}

@HiveType(typeId: 7)
class Mahasiswa {
  @HiveField(1)
  String alamat;
  @HiveField(2)
  dynamic avatar;
  @HiveField(3)
  dynamic cityId;
  @HiveField(4)
  dynamic districtId;
  @HiveField(5)
  int id;
  @HiveField(6)
  String jenisKelamin;
  @HiveField(7)
  dynamic jurusan;
  @HiveField(8)
  String nama;
  @HiveField(9)
  String nik;
  @HiveField(10)
  String nim;
  @HiveField(11)
  String noTelp;
  @HiveField(12)
  dynamic postalCode;
  @HiveField(13)
  dynamic provinceId;
  @HiveField(14)
  dynamic statusAkademis;
  @HiveField(15)
  String tahunAngkatan;
  @HiveField(16)
  String tanggalLahir;
  @HiveField(17)
  String tempatLahir;
  @HiveField(18)
  String universitasId;
  @HiveField(19)
  String userId;
  @HiveField(20)
  dynamic villageId;

  Mahasiswa({
    required this.alamat,
    required this.avatar,
    required this.cityId,
    required this.districtId,
    required this.id,
    required this.jenisKelamin,
    required this.jurusan,
    required this.nama,
    required this.nik,
    required this.nim,
    required this.noTelp,
    required this.postalCode,
    required this.provinceId,
    required this.statusAkademis,
    required this.tahunAngkatan,
    required this.tanggalLahir,
    required this.tempatLahir,
    required this.universitasId,
    required this.userId,
    required this.villageId,
  });

  Mahasiswa copyWith({
    String? alamat,
    dynamic avatar,
    dynamic cityId,
    dynamic districtId,
    int? id,
    String? jenisKelamin,
    dynamic jurusan,
    String? nama,
    String? nik,
    String? nim,
    String? noTelp,
    dynamic postalCode,
    dynamic provinceId,
    dynamic statusAkademis,
    String? tahunAngkatan,
    String? tanggalLahir,
    String? tempatLahir,
    String? universitasId,
    String? userId,
    dynamic villageId,
  }) => Mahasiswa(
    alamat: alamat ?? this.alamat,
    avatar: avatar ?? this.avatar,
    cityId: cityId ?? this.cityId,
    districtId: districtId ?? this.districtId,
    id: id ?? this.id,
    jenisKelamin: jenisKelamin ?? this.jenisKelamin,
    jurusan: jurusan ?? this.jurusan,
    nama: nama ?? this.nama,
    nik: nik ?? this.nik,
    nim: nim ?? this.nim,
    noTelp: noTelp ?? this.noTelp,
    postalCode: postalCode ?? this.postalCode,
    provinceId: provinceId ?? this.provinceId,
    statusAkademis: statusAkademis ?? this.statusAkademis,
    tahunAngkatan: tahunAngkatan ?? this.tahunAngkatan,
    tanggalLahir: tanggalLahir ?? this.tanggalLahir,
    tempatLahir: tempatLahir ?? this.tempatLahir,
    universitasId: universitasId ?? this.universitasId,
    userId: userId ?? this.userId,
    villageId: villageId ?? this.villageId,
  );

  factory Mahasiswa.fromJson(Map<String, dynamic> json) => Mahasiswa(
    alamat: json["alamat"],
    avatar: json["avatar"],
    cityId: json["city_id"],
    districtId: json["district_id"],
    id: json["id"],
    jenisKelamin: json["jenis_kelamin"],
    jurusan: json["jurusan"],
    nama: json["nama"],
    nik: json["nik"],
    nim: json["nim"],
    noTelp: json["no_telp"],
    postalCode: json["postal_code"],
    provinceId: json["province_id"],
    statusAkademis: json["status_akademis"],
    tahunAngkatan: json["tahun_angkatan"],
    tanggalLahir: json["tanggal_lahir"],
    tempatLahir: json["tempat_lahir"],
    universitasId: json["universitas_id"],
    userId: json["user_id"],
    villageId: json["village_id"],
  );

  Map<String, dynamic> toJson() => {
    "alamat": alamat,
    "avatar": avatar,
    "city_id": cityId,
    "district_id": districtId,
    "id": id,
    "jenis_kelamin": jenisKelamin,
    "jurusan": jurusan,
    "nama": nama,
    "nik": nik,
    "nim": nim,
    "no_telp": noTelp,
    "postal_code": postalCode,
    "province_id": provinceId,
    "status_akademis": statusAkademis,
    "tahun_angkatan": tahunAngkatan,
    "tanggal_lahir": tanggalLahir,
    "tempat_lahir": tempatLahir,
    "universitas_id": universitasId,
    "user_id": userId,
    "village_id": villageId,
  };
}

@HiveType(typeId: 8)
class StateStatuses {
  @HiveField(1)
  String category;
  @HiveField(2)
  String desc;
  @HiveField(3)
  int id;
  @HiveField(4)
  String name;
  @HiveField(5)
  String type;

  StateStatuses({
    required this.category,
    required this.desc,
    required this.id,
    required this.name,
    required this.type,
  });

  StateStatus copyWith({
    String? category,
    String? desc,
    int? id,
    String? name,
    String? type,
  }) => StateStatus(
    category: category ?? this.category,
    desc: desc ?? this.desc,
    id: id ?? this.id,
    name: name ?? this.name,
    type: type ?? this.type,
  );

  factory StateStatuses.fromJson(Map<String, dynamic> json) => StateStatuses(
    category: json["category"],
    desc: json["desc"],
    id: json["id"],
    name: json["name"],
    type: json["type"],
  );

  Map<String, dynamic> toJson() => {
    "category": category,
    "desc": desc,
    "id": id,
    "name": name,
    "type": type,
  };
}
