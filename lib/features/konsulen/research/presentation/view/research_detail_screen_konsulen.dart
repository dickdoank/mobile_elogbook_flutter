import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:urolog/app/router/config/route_extention.dart';
import 'package:urolog/features/ppds/research/model/research_response_index.dart';
import 'package:urolog/gen/colors.gen.dart';
import 'package:urolog/shared/common_widgets/custom_form_field.dart';
import 'package:file_picker/file_picker.dart';

class ResearchDetailScreenKonsulen extends StatefulWidget {
  final int status;
  const ResearchDetailScreenKonsulen({super.key, required this.status});

  @override
  State<ResearchDetailScreenKonsulen> createState() =>
      _ResearchDetailScreenKonsulenState();
}

class _ResearchDetailScreenKonsulenState
    extends State<ResearchDetailScreenKonsulen> {
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _attachmentController = TextEditingController();

  // DateTime? _selectedDate;
  String? _selectedAttachmentType; // 'file' or 'url'

  // Dummy sample Datum
  late Datum datum;

  @override
  void initState() {
    super.initState();
    datum = Datum(
      id: 361,
      inisiateDate: "2024-07-15 13:30:34",
      nama: "Logbook Uji Logbook Logbook",
      desc: null,
      fileLink: null,
      konsulenId: "4",
      mahasiswaId: '5',
      stateStatus: StateStatuses(
        id: 16,
        type: "Research",
        category: "Research State Status",
        name: "Inisiated",
        desc: "Inisiated For Uncheck UI",
      ),
      mahasiswa: Mahasiswa(
        id: 5,
        userId: "62",
        universitasId: "16",
        nama: "R.A. Puti Dongoran",
        nik: "NIM837419",
        nim: "NIM837419",
        tempatLahir: "Mataram",
        jenisKelamin: "P",
        tanggalLahir: "2004-06-03",
        noTelp: "083056159221",
        tahunAngkatan: "2022",
        avatar: null,
        jurusan: null,
        provinceId: null,
        cityId: null,
        districtId: null,
        villageId: null,
        postalCode: null,
        alamat: "Jl. Kenangan No. 123, Sijunjung",
        statusAkademis: null,
      ),
      konsulen: Konsulen(
        id: 4,
        nama: "dr. Budi Hartono",
        kode: "DR-BUDI03",
        kodeBpjs: "BPJS-789012",
        lulusan: "Universitas Gadjah Mada",
        spesialisasi: "Bedah Umum",
        avatar: "https://example.com/images/budi.jpg",
        nik: "3203030303030003",
        nip: "198012101999031003",
        userId: "96",
        alamat: null,
        postalCode: null,
        villageId: null,
        districtId: null,
        cityId: null,
        provinceId: null,
        noTelp: null,
      ),
      history: [
        History(
          id: 1444,
          researchId: "361",
          statusId: widget.status == 0 ? "14" : "12",
          stateStatusId: "17",
          desc: null,
          tanggalWaktu: "2025-05-27 10:26:49",
          status: Status(
            id: 12,
            type: "Research",
            category: "Research Status",
            name: "Conceptualization/Protocol",
            desc: "Conceptualization/Protocol",
          ),
          stateStatus: StateStatus(
            id: 17,
            type: "Research",
            category: "Research State Status",
            name: "Prosesed",
            desc: "Prosessed For orange Check UI",
          ),
        ),
        History(
          id: 1445,
          researchId: "361",
          statusId: widget.status == 0 ? "14" : "12",
          stateStatusId: "16",
          desc: null,
          tanggalWaktu: null,
          status: Status(
            id: 13,
            type: "Research",
            category: "Research Status",
            name: "Data Collection",
            desc: "Data Collection",
          ),
          stateStatus: StateStatus(
            id: 16,
            type: "Research",
            category: "Research State Status",
            name: "Inisiated",
            desc: "Inisiated For Uncheck UI",
          ),
        ),
        History(
          id: 1446,
          researchId: "361",
          statusId: widget.status == 0 ? "14" : "12",
          stateStatusId: "16",
          desc: null,
          tanggalWaktu: null,
          status: Status(
            id: 14,
            type: "Research",
            category: "Research Status",
            name: "Manuscript Writing",
            desc: "Manuscript Writing",
          ),
          stateStatus: StateStatus(
            id: 16,
            type: "Research",
            category: "Research State Status",
            name: "Inisiated",
            desc: "Inisiated For Uncheck UI",
          ),
        ),
        History(
          id: 1447,
          researchId: "361",
          statusId: widget.status == 0 ? "14" : "12",
          stateStatusId: "16",
          desc: null,
          tanggalWaktu: null,
          status: Status(
            id: 15,
            type: "Research",
            category: "Research Status",
            name: "Finalization / Review",
            desc: "Finalization / Review",
          ),
          stateStatus: StateStatus(
            id: 16,
            type: "Research",
            category: "Research State Status",
            name: "Inisiated",
            desc: "Inisiated For Uncheck UI",
          ),
        ),
      ],
    );

    _dateController.text = datum.inisiateDate;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(56),
        child: Container(
          decoration: const BoxDecoration(color: Color(0xFF084287)),
          child: SafeArea(
            child: SizedBox(
              height: 56,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Back button at left
                  Positioned(
                    left: 0,
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                    ),
                  ),
                  // Center title
                  Center(
                    child: Text(
                      'Research',
                      style: const TextStyle(
                        fontSize: 20,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: Container(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  decoration: const BoxDecoration(
                    color: Color(0xFF084287),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(30),
                      bottomRight: Radius.circular(30),
                    ),
                  ),
                  child: Padding(
                    padding: EdgeInsets.only(left: 20, bottom: 20, right: 20),
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(24.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                "Select Date",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14.sp,
                                ),
                              ),
                              SizedBox(height: 4),
                              SizedBox(
                                width: double.infinity,
                                child: CustomFormField(
                                  isRead: true,
                                  borderCOlor: AppColors.textInputBorder,
                                  fillColor: AppColors.textInputFill,
                                  borderRadius: 10.sp,
                                  controller: _dateController,
                                  suffixIcon: GestureDetector(
                                    child: Icon(
                                      Icons.calendar_today,
                                      size: 21.sp,
                                      color: AppColors.c0C89BF,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 16.h),
                              Text(
                                "Research Title",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14.sp,
                                ),
                              ),
                              SizedBox(height: 4),
                              SizedBox(
                                width: double.infinity,
                                child: CustomFormField(
                                  borderRadius: 10.sp,
                                  borderCOlor: AppColors.textInputBorder,
                                  fillColor: AppColors.textInputFill,
                                  textInputAction: TextInputAction.next,
                                  isRead: true,
                                  hintText: datum.nama,
                                ),
                              ),
                              SizedBox(height: 16.h),
                              Text(
                                "Supervisor",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14.sp,
                                ),
                              ),
                              SizedBox(height: 4),
                              SizedBox(
                                width: double.infinity,
                                child: CustomFormField(
                                  borderRadius: 10.sp,
                                  borderCOlor: AppColors.textInputBorder,
                                  fillColor: AppColors.textInputFill,
                                  textInputAction: TextInputAction.next,
                                  isRead: true,
                                  hintText: datum.konsulen.nama,
                                ),
                              ),
                              SizedBox(height: 16.h),
                              Text(
                                "Attachments",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14.sp,
                                ),
                              ),
                              SizedBox(height: 4),
                              SizedBox(
                                width: double.infinity,
                                child: CustomFormField(
                                  borderRadius: 10.sp,
                                  borderCOlor: AppColors.textInputBorder,
                                  fillColor: AppColors.textInputFill,
                                  textInputAction: TextInputAction.next,
                                  isRead: true,
                                  controller: _attachmentController,
                                  suffixIcon: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      IconButton(
                                        icon: Icon(
                                          Icons.attach_file,
                                          size: 21.sp,
                                          color: AppColors.c0C89BF,
                                        ),
                                        onPressed: () async {
                                          FilePickerResult? result =
                                              await FilePicker.platform
                                                  .pickFiles();
                                          if (result != null &&
                                              result.files.isNotEmpty) {
                                            setState(() {
                                              _selectedAttachmentType = 'file';
                                              _attachmentController.text =
                                                  result.files.single.name;
                                            });
                                          }
                                        },
                                      ),
                                      IconButton(
                                        icon: Icon(
                                          Icons.link,
                                          size: 21.sp,
                                          color: AppColors.c0C89BF,
                                        ),
                                        onPressed: () async {
                                          String?
                                          url = await showDialog<String>(
                                            context: context,
                                            builder: (context) {
                                              final urlController =
                                                  TextEditingController();
                                              return AlertDialog(
                                                title: Text('Enter URL'),
                                                content: TextField(
                                                  controller: urlController,
                                                  decoration: InputDecoration(
                                                    hintText:
                                                        'Paste or type URL',
                                                  ),
                                                  autofocus: true,
                                                ),
                                                actions: [
                                                  TextButton(
                                                    onPressed:
                                                        () =>
                                                            Navigator.of(
                                                              context,
                                                            ).pop(),
                                                    child: Text('Cancel'),
                                                  ),
                                                  ElevatedButton(
                                                    onPressed:
                                                        () => Navigator.of(
                                                          context,
                                                        ).pop(
                                                          urlController.text,
                                                        ),
                                                    child: Text('Attach'),
                                                  ),
                                                ],
                                              );
                                            },
                                          );
                                          if (url != null &&
                                              url.trim().isNotEmpty) {
                                            setState(() {
                                              _selectedAttachmentType = 'url';
                                              _attachmentController.text =
                                                  url.trim();
                                            });
                                          }
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(24.0),
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      children:
                          List.generate(datum.history.length, (i) {
                            String dateStr =
                                datum.history[i].tanggalWaktu ?? '';
                            String datePart = '';
                            String timePart = '';
                            if (dateStr.contains(' ')) {
                              final parts = dateStr.split(' ');
                              datePart = parts[0];
                              timePart = parts.length > 1 ? parts[1] : '';
                            } else {
                              datePart = dateStr;
                            }
                            final isChecked = datum.history[i].statusId == '12';
                            Color cardColor;
                            if (datum.history[i].statusId == '13') {
                              cardColor = Colors.yellow[700]!;
                            } else if (datum.history[i].statusId == '12') {
                              cardColor = AppColors.mainBlueColor;
                            } else {
                              cardColor = Colors.grey[200]!;
                            }
                            return GestureDetector(
                              onTap: () async {
                                if (datum.history[i].statusId != '12') {
                                  final descController = TextEditingController(
                                    text: datum.history[i].status.name ?? '',
                                  );
                                  final freeTextController =
                                      TextEditingController();
                                  await showDialog<bool>(
                                    context: context,
                                    barrierDismissible: false,
                                    builder: (context) {
                                      return AlertDialog(
                                        title: const Text(
                                          "Confirmation",
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 19,
                                            height: 1.3,
                                          ),
                                        ),
                                        content: Text(
                                          'Please confirm the action for "${datum.history[i].stateStatus.desc}"',
                                          textAlign: TextAlign.center,
                                        ),

                                        actionsAlignment:
                                            MainAxisAlignment.center,
                                        actions: [
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              SizedBox(
                                                width: 100,
                                                height: 40,
                                                child: OutlinedButton(
                                                  onPressed:
                                                      () => Navigator.of(
                                                        context,
                                                      ).pop(false),
                                                  style: OutlinedButton.styleFrom(
                                                    shape: RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            24,
                                                          ),
                                                    ),
                                                    backgroundColor:
                                                        Colors.grey[300],
                                                    side: BorderSide.none,
                                                    textStyle: const TextStyle(
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontSize: 14,
                                                    ),
                                                  ),
                                                  child: const Text(
                                                    "Back",
                                                    style: TextStyle(
                                                      color: Colors.black,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              const SizedBox(width: 16),
                                              SizedBox(
                                                width: 100,
                                                height: 40,
                                                child: ElevatedButton(
                                                  onPressed: () {
                                                    setState(() {
                                                      datum
                                                          .history[i]
                                                          .statusId = '12';
                                                      datum
                                                              .history[i]
                                                              .tanggalWaktu =
                                                          DateFormat(
                                                            'yyyy-MM-dd HH:mm:ss',
                                                          ).format(
                                                            DateTime.now(),
                                                          );
                                                    });
                                                    Navigator.of(
                                                      context,
                                                    ).pop(true);
                                                  },
                                                  style: ElevatedButton.styleFrom(
                                                    backgroundColor:
                                                        Colors.blue,
                                                    shape: RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            24,
                                                          ),
                                                    ),
                                                    elevation: 0,
                                                    textStyle: const TextStyle(
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontSize: 14,
                                                    ),
                                                  ),
                                                  child: const Text("Approve"),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      );
                                    },
                                  );
                                }
                              },
                              child: Card(
                                elevation: 0,
                                color: cardColor,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                margin: EdgeInsets.only(bottom: 12),
                                child: Padding(
                                  padding: EdgeInsets.symmetric(
                                    vertical: 16,
                                    horizontal: 16,
                                  ),
                                  child: Row(
                                    children: [
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          if (datum.history[i].statusId == '12')
                                            Text(
                                              datePart,
                                              style: TextStyle(
                                                fontSize: 10,
                                                color: Colors.black87,
                                              ),
                                            ),
                                          // Left: Description
                                          Padding(
                                            padding: const EdgeInsets.only(
                                              top: 4.0,
                                            ),
                                            child: Text(
                                              datum.history[i].status.name,
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 12,
                                                color: Colors.black87,
                                              ),
                                            ),
                                          ),

                                          if (datum.history[i].statusId == '12')
                                            Text(
                                              'dr. Andi Nugraha',
                                              style: TextStyle(
                                                fontSize: 10,
                                                color: Colors.black87,
                                              ),
                                            ),
                                        ],
                                      ),
                                      // Right: Checked icon (only if statusId == '12')
                                      Spacer(),
                                      if (datum.history[i].statusId == '12')
                                        Padding(
                                          padding: const EdgeInsets.only(
                                            left: 8.0,
                                          ),
                                          child: Icon(
                                            Icons.check_circle,
                                            color: Colors.green[700],
                                            size: 28,
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar:
          datum.history.every((h) => h.statusId == '12')
              ? Container(
                color: Colors.transparent,
                padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
                child: Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF084287),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        onPressed: () {
                          nav.toHome();
                        },
                        child: const Text('All Steps Completed'),
                      ),
                    ),
                  ],
                ),
              )
              : null,
    );
  }
}
