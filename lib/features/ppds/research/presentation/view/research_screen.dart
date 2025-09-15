import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:urolog/app/router/config/route_extention.dart';
import 'package:urolog/features/konsulen/epa_assessment/model/accept_epa_assesment_konsulen_response_model.dart';
import 'package:urolog/gen/colors.gen.dart';
import 'package:urolog/shared/common_widgets/custom_form_field.dart';
import 'package:intl/intl.dart';
import 'package:urolog/features/ppds/research/model/create_research_response_model.dart';

import '../../../../../app/constants/app_constants.dart';
import '../../../../../database/model/konsulen/konsulen_reqyest_model.dart';
import '../../../../../database/model/research/create_research_request_model.dart';
import '../../../../../utils/di.dart';
import '../../../epa_assessment/data/services/konsulen_api.dart';
import '../../../epa_assessment/presentation/view_model/epa_assesment_view_model.dart';
import '../../../notifikasi/presentation/view_model/notifcation_view_model.dart';
import '../../data/services/create_research_api.dart';

class ResearchScreen extends StatefulWidget {
  const ResearchScreen({super.key});

  @override
  State<ResearchScreen> createState() => _ResearchScreenState();
}

class _ResearchScreenState extends State<ResearchScreen> {
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _attachmentController = TextEditingController();
  final TextEditingController _supervisorSearchController =
      TextEditingController();
  final _formKey = GlobalKey<FormState>();

  int? _selectedKonsulenId;
  DateTime? _selectedDate;
  String? _selectedAttachmentType; // 'file' or 'url'
  List<Map<String, String>> supervisorOptions = [];
  @override
  void dispose() {
    _dateController.dispose();
    _attachmentController.dispose();
    _supervisorSearchController.dispose();
    _titleController.dispose();

    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _loadKonsulen();
  }

  Future<void> _loadKonsulen() async {
    try {
      final resp = await KonsulenApi.instance.call(
        KonsulenRequestModel(
          showRelatedData: false,
          filterData: true,
          keyName: "rumahSakits.id",
          keyOperator: "=",
          keyValue: "2",
          orderBy: "id",
          orderType: "asc",
        ),
      );

      if (!mounted) return;

      setState(() {
        supervisorOptions =
            resp.data
                .map((k) => {"value": k.id.toString(), "label": k.nama})
                .toList();

        // set default selection
        if (supervisorOptions.isNotEmpty) {
          _supervisorSearchController.text = supervisorOptions.first['label']!;
          _selectedKonsulenId = int.tryParse(supervisorOptions.first['value']!);
        }
      });
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Gagal memuat konsulen: $e")));
    }
  }

  Future<void> _submit() async {
    // Validasi form
    if (!(_formKey.currentState?.validate() ?? false)) return;

    // Validasi tanggal
    if (_selectedDate == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Please select a date')));
      return;
    }

    // Validasi supervisor (harus dipilih)
    if (_selectedKonsulenId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a supervisor')),
      );
      return;
    }

    // Validasi attachment (URL)
    final attach = _attachmentController.text.trim();
    if (attach.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Please attach a URL')));
      return;
    }

    // Siapkan payload
    final int konsulenId = _selectedKonsulenId!;
    final String nama = _titleController.text.trim();

    final dateStr = DateFormat(
      'yyyy-MM-dd HH:mm:ss',
    ).format(_selectedDate!.copyWith(hour: 0, minute: 0, second: 0));

    final req = CreateResearchRequestModel(
      konsulenId: konsulenId,
      nama: nama,
      inisiateDate: dateStr,
      fileLink: attach,
    );

    // Tampilkan loading
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(child: CircularProgressIndicator()),
    );

    try {
      final CreateResearchResponseModel res = await CreateResearchApi.instance
          .call(req);

      if (!mounted) return;
      Navigator.of(context).pop(); // tutup loading

      if (res.status == 200 || res.status == 201) {
        await showDialog(
          context: context,
          barrierDismissible: false,
          builder:
              (_) => AlertDialog(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                title: const Text('Success'),
                content: Text(res.statusMessage),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                      nav.toHome();
                      nav.toResearchList();
                    },
                    child: const Text('Close'),
                  ),
                ],
              ),
        );
      } else {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(res.statusMessage)));
      }
    } catch (e) {
      if (!mounted) return;
      Navigator.of(context).pop();
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Failed to submit: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    int? _getSelectedKonsulenUserId() {
      final vm = context.read<EpaAssesmentViewModel>();
      final list = vm.konsulens?.data ?? const [];

      try {
        final kons = list.firstWhere((k) => k.id == _selectedKonsulenId);
        final userIdStr = kons.userId.toString();
        return int.tryParse(userIdStr);
      } catch (_) {
        return null;
      }
    }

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
                      'Add Research',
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
      body: Container(
        decoration: const BoxDecoration(
          color: Color(0xFF084287),
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(30),
            bottomRight: Radius.circular(30),
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(20.0),
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Form(
              key: _formKey,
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
                          hintText: 'Select Date',
                          borderCOlor: AppColors.textInputBorder,
                          fillColor: AppColors.textInputFill,
                          borderRadius: 10.sp,
                          controller: _dateController,
                          suffixIcon: GestureDetector(
                            onTap: () async {
                              DateTime? picked = await showDatePicker(
                                context: context,
                                initialDate: _selectedDate ?? DateTime.now(),
                                firstDate: DateTime(2000),
                                lastDate: DateTime(2100),
                              );
                              if (picked != null) {
                                setState(() {
                                  _selectedDate = picked;
                                  _dateController.text =
                                      '${picked.day}-${picked.month}-${picked.year}';
                                });
                              }
                            },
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
                          controller: _titleController,
                          borderRadius: 10.sp,
                          borderCOlor: AppColors.textInputBorder,
                          fillColor: AppColors.textInputFill,
                          textInputAction: TextInputAction.next,
                          validator:
                              (v) =>
                                  (v == null || v.trim().isEmpty)
                                      ? 'Title required'
                                      : null,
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
                      GestureDetector(
                        onTap:
                            () => _showSearchDialog(
                              title: "Select Supervisor",
                              options:
                                  supervisorOptions, // ✅ sudah keisi dari API
                              controller: _supervisorSearchController,
                              onSelect:
                                  (selected) => setState(
                                    () =>
                                        _supervisorSearchController.text =
                                            selected['label']!,
                                  ),
                            ),
                        child: AbsorbPointer(
                          child: CustomFormField(
                            controller: _supervisorSearchController,
                            borderCOlor: AppColors.textInputBorder,
                            fillColor: AppColors.textInputFill,
                            hintText: 'Search supervisor',
                            validator:
                                (s) =>
                                    (s == null || s.trim().isEmpty)
                                        ? 'Required'
                                        : null,
                            prefixIcon: Icon(Icons.search),
                          ),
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
                          validator:
                              (v) =>
                                  (v == null || v.trim().isEmpty)
                                      ? 'URL required'
                                      : null,
                          suffixIcon: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              // IconButton(
                              //   icon: Icon(
                              //     Icons.attach_file,
                              //     size: 21.sp,
                              //     color: AppColors.c0C89BF,
                              //   ),
                              //   onPressed: () async {
                              //     FilePickerResult? result =
                              //         await FilePicker.platform.pickFiles();
                              //     if (result != null && result.files.isNotEmpty) {
                              //       setState(() {
                              //         _selectedAttachmentType = 'file';
                              //         _attachmentController.text =
                              //             result.files.single.name;
                              //       });
                              //     }
                              //   },
                              // ),
                              IconButton(
                                icon: Icon(
                                  Icons.link,
                                  size: 21.sp,
                                  color: AppColors.c0C89BF,
                                ),
                                onPressed: () async {
                                  String? url = await showDialog<String>(
                                    context: context,
                                    builder: (context) {
                                      final urlController =
                                          TextEditingController();
                                      return AlertDialog(
                                        title: Text('Enter URL'),
                                        content: TextField(
                                          controller: urlController,
                                          decoration: InputDecoration(
                                            hintText: 'Paste or type URL',
                                          ),
                                          autofocus: true,
                                        ),
                                        actions: [
                                          TextButton(
                                            onPressed:
                                                () =>
                                                    Navigator.of(context).pop(),
                                            child: Text('Cancel'),
                                          ),
                                          ElevatedButton(
                                            onPressed:
                                                () => Navigator.of(
                                                  context,
                                                ).pop(urlController.text),
                                            child: Text('Attach'),
                                          ),
                                        ],
                                      );
                                    },
                                  );
                                  if (url != null && url.trim().isNotEmpty) {
                                    setState(() {
                                      _selectedAttachmentType = 'url';
                                      _attachmentController.text = url.trim();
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
      ),
      bottomNavigationBar: Container(
        color: Colors.transparent,
        padding: EdgeInsets.symmetric(
          horizontal: 24.0,
          vertical: 16.0,
        ), // For nice spacing
        child: Row(
          children: [
            Expanded(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black,
                  side: const BorderSide(color: Color(0xFFA7D6FF), width: 1),
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: const Text('Cancel'),
              ),
            ),
            SizedBox(width: 16),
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
                onPressed: () async {
                  final confirmed = await showDialog<bool>(
                    context: context,
                    barrierDismissible: false,
                    builder:
                        (context) => WillPopScope(
                          onWillPop: () async => false,
                          child: AlertDialog(
                            titlePadding: const EdgeInsets.fromLTRB(
                              8,
                              32,
                              8,
                              8,
                            ),
                            contentPadding: const EdgeInsets.fromLTRB(
                              8,
                              0,
                              8,
                              8,
                            ),
                            actionsAlignment: MainAxisAlignment.center,
                            actionsPadding: const EdgeInsets.symmetric(
                              vertical: 20,
                            ),
                            title: const Text(
                              "Confirm Submission",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 19,
                                height: 1.3,
                              ),
                            ),
                            content: const Text(
                              "Are you sure you want to continue?",
                              textAlign: TextAlign.center,
                              style: TextStyle(fontSize: 15, height: 1.5),
                            ),
                            actions: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  SizedBox(
                                    width: 100,
                                    height: 40,
                                    child: OutlinedButton(
                                      onPressed:
                                          () =>
                                              Navigator.of(context).pop(false),
                                      style: OutlinedButton.styleFrom(
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            24,
                                          ),
                                        ),
                                        backgroundColor: Colors.grey[300],
                                        side: BorderSide.none,
                                        textStyle: const TextStyle(
                                          fontWeight: FontWeight.w500,
                                          fontSize: 14,
                                        ),
                                      ),
                                      child: const Text(
                                        "Back",
                                        style: TextStyle(color: Colors.black),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  SizedBox(
                                    width: 100,
                                    height: 40,
                                    child: ElevatedButton(
                                      onPressed: () async {
                                        final notifVm =
                                            context
                                                .read<
                                                  NotificationPushMessageViewModel
                                                >();
                                        final receiverId =
                                            _getSelectedKonsulenUserId();
                                        final studentName =
                                            (appData.read(kKeyName)
                                                as String?) ??
                                            'Mahasiswa';
                                        await notifVm.send(
                                          title: 'Create research mahasiswa',
                                          body:
                                              '$studentName,Telah membuat research kepada anda👋',
                                          userId: receiverId ?? 0,
                                        );
                                        () => Navigator.of(context).pop(true);
                                        await _submit();
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.blue,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            24,
                                          ),
                                        ),
                                        elevation: 0,
                                        textStyle: const TextStyle(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 14,
                                        ),
                                      ),
                                      child: const Text("Send"),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                  );
                  if (confirmed == true) {
                    await showDialog(
                      context: context,
                      barrierDismissible: false,
                      builder:
                          (context) => Dialog(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 32,
                                horizontal: 24,
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  CircleAvatar(
                                    radius: 32,
                                    backgroundColor: Colors.green,
                                    child: Icon(
                                      Icons.check,
                                      color: Colors.white,
                                      size: 40,
                                    ),
                                  ),
                                  const SizedBox(height: 24),
                                  const Text(
                                    "Research Submited",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18,
                                    ),
                                  ),
                                  const SizedBox(height: 24),
                                  SizedBox(
                                    width: double.infinity,
                                    child: ElevatedButton(
                                      onPressed: () {
                                        Navigator.of(context).pop();
                                        nav.toHome();
                                        nav.toResearchList();
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.blue,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            24,
                                          ),
                                        ),
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 12,
                                        ),
                                      ),
                                      child: const Text(
                                        "Close",
                                        style: TextStyle(fontSize: 16),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                    );
                  }
                },
                child: const Text('Send'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showSearchDialog({
    required String title,
    required List<Map<String, String>> options,
    required TextEditingController controller,
    required void Function(Map<String, String>) onSelect,
  }) async {
    String searchValue = '';
    List<Map<String, String>> filtered = [...options];

    await showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (ctx, setState) {
            return AlertDialog(
              title: Text(title),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    autofocus: true,
                    decoration: InputDecoration(
                      hintText: "Find ...",
                      prefixIcon: Icon(Icons.search),
                    ),
                    onChanged: (value) {
                      setState(() {
                        searchValue = value;
                        filtered =
                            options
                                .where(
                                  (e) => (e['label'] ?? '')
                                      .toLowerCase()
                                      .contains(searchValue.toLowerCase()),
                                )
                                .toList();
                      });
                    },
                  ),
                  SizedBox(height: 14),
                  SizedBox(
                    width: double.maxFinite,
                    height: 200,
                    child:
                        filtered.isEmpty
                            ? Center(child: Text("No results"))
                            : ListView.builder(
                              itemCount: filtered.length,
                              itemBuilder: (_, idx) {
                                return ListTile(
                                  title: Text(filtered[idx]['label'] ?? ''),
                                  onTap: () {
                                    onSelect(filtered[idx]);
                                    Navigator.of(context).pop();
                                  },
                                );
                              },
                            ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
