import 'package:flutter/material.dart';
import 'package:urolog/features/konsulen/repository/model/mode_detail_teaching.dart';



class ModelViewDetailTeaching extends ChangeNotifier {
  late ModeDetailTeaching modeDetailTeaching;

  ModelViewDetailTeaching() {
    // Data di-hardcode contoh; di real app ambil dari repository/service
    modeDetailTeaching = ModeDetailTeaching(
      university: 'Universitas Indonesia',
      hospital: 'Rumah Sakit Bhayangkara',
      name: 'Sanjaya',
      specialist: 'Urologi',
      dob: DateTime(1989, 2, 29),
      gender: 'Pria',
      email: 'sanjaya@ui.ac.id',
      phone: '+62 81288137369',
      avatarUrl: 'https://example.com/avatar.jpg',
    );
  }

  String get dobFormatted =>
      '${modeDetailTeaching.dob.day.toString().padLeft(2,'0')} '
          '${_monthName(modeDetailTeaching.dob.month)} ${modeDetailTeaching.dob.year}';

  String _monthName(int m) {
    const months = [
      '', 'Januari','Februari','Maret','April','Mei','Juni',
      'Juli','Agustus','September','Oktober','November','Desember'
    ];
    return months[m];
  }

// Tambahkan fungsi update jika data diubah
}
