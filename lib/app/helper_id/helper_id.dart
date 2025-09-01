// helpers/login_response_ext.dart
import '../../features/auth/model/login_response_model.dart';

extension LoginResponseX on LoginResponseModel {
  /// return id mahasiswa kalau user adalah MahasiswaUser, selain itu null
  int? get mahasiswaId {
    final u = user;
    if (u is MahasiswaUser) return u.mahasiswa.id;
    return null;
  }

  /// contoh tambahan: nama user terlepas tipe
  String? get displayName {
    final u = user;
    if (u is MahasiswaUser) return u.name ?? u.mahasiswa.nama;
    if (u is KonsulenUser) return u.name ?? u.konsulen.nama;
    return null;
  }

  /// kalau kamu butuh konsulenId juga
  int? get konsulenId {
    final u = user;
    if (u is KonsulenUser) return u.konsulen.id;
    return null;
  }
}
