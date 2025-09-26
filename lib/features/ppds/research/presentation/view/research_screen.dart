// lib/features/ppds/research/presentation/view/research_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:urolog/app/router/config/route_extention.dart';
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
import '../view/research_list.dart'; // << untuk pushReplacement setelah submit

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

  /// Validasi URL yang “benar-benar URL”
  /// - Harus absolute
  /// - Skema http/https
  /// - Host tidak kosong
  bool _isValidHttpUrl(String input) {
    final s = input.trim();
    if (s.isEmpty) return false;

    Uri? uri;
    try {
      uri = Uri.tryParse(s);
    } catch (_) {
      return false;
    }
    if (uri == null) return false;

    final schemeOk =
        uri.scheme.toLowerCase() == 'http' ||
        uri.scheme.toLowerCase() == 'https';
    final hostOk = (uri.host.isNotEmpty);
    return uri.hasAbsolutePath && schemeOk && hostOk;
  }

  Future<void> _submit() async {
    // Validasi form dasar
    if (!(_formKey.currentState?.validate() ?? false)) return;

    // Validasi tanggal
    if (_selectedDate == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Please select a date')));
      return;
    }

    // Validasi supervisor
    if (_selectedKonsulenId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a supervisor')),
      );
      return;
    }

    // Attachment OPSIONAL: boleh kosong, tapi jika ada harus URL valid
    final attach = _attachmentController.text.trim();
    if (attach.isNotEmpty && !_isValidHttpUrl(attach)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid URL (http/https)')),
      );
      return;
    }

    // Payload
    final int konsulenId = _selectedKonsulenId!;
    final String nama = _titleController.text.trim();

    final dateStr = DateFormat(
      'yyyy-MM-dd HH:mm:ss',
    ).format(_selectedDate!.copyWith(hour: 0, minute: 0, second: 0));

    final req = CreateResearchRequestModel(
      konsulenId: konsulenId,
      nama: nama,
      inisiateDate: dateStr,
      fileLink: attach.isEmpty ? null : attach,
    );

    // Loading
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
        // langsung replace ke ResearchList (biar “fresh” dan tidak double page)
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const ResearchList()),
        );

        // Kirim notifikasi (opsional, tetap dikerjakan setelah navigasi)
        final notifVm = context.read<NotificationPushMessageViewModel>();
        final receiverId = _getSelectedKonsulenUserId();
        final studentName = (appData.read(kKeyName) as String?) ?? 'Mahasiswa';
        await notifVm.send(
          title: 'Create research mahasiswa',
          body: '$studentName, telah membuat research kepada Anda 👋',
          userId: receiverId ?? 0,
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
                  Positioned(
                    left: 0,
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                    ),
                  ),
                  const Center(
                    child: Text(
                      'Add Research',
                      style: TextStyle(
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
          padding: const EdgeInsets.all(20.0),
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Form(
              key: _formKey,
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Date
                      Text(
                        "Select Date",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14.sp,
                        ),
                      ),
                      const SizedBox(height: 4),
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
                              FocusScope.of(context).unfocus();
                              final picked = await showDatePicker(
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

                      const SizedBox(height: 16),
                      // Title
                      Text(
                        "Research Title",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14.sp,
                        ),
                      ),
                      const SizedBox(height: 4),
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

                      const SizedBox(height: 16),
                      // Supervisor
                      Text(
                        "Supervisor",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14.sp,
                        ),
                      ),
                      const SizedBox(height: 4),
                      GestureDetector(
                        onTap: () {
                          FocusScope.of(context).unfocus();
                          _showSearchDialog(
                            title: "Select Supervisor",
                            options: supervisorOptions,
                            controller: _supervisorSearchController,
                            onSelect:
                                (selected) => setState(() {
                                  _supervisorSearchController.text =
                                      selected['label'] ?? '';
                                  _selectedKonsulenId = int.tryParse(
                                    selected['value'] ?? '',
                                  );
                                }),
                          );
                        },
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
                            prefixIcon: const Icon(Icons.search),
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),
                      // Attachment (OPSIONAL)
                      Text(
                        "Attachments (Optional)",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14.sp,
                        ),
                      ),
                      const SizedBox(height: 4),
                      SizedBox(
                        width: double.infinity,
                        child: CustomFormField(
                          borderRadius: 10.sp,
                          borderCOlor: AppColors.textInputBorder,
                          fillColor: AppColors.textInputFill,
                          isRead: true,
                          controller: _attachmentController,
                          suffixIcon: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: Icon(
                                  Icons.link,
                                  size: 21.sp,
                                  color: AppColors.c0C89BF,
                                ),
                                onPressed: () async {
                                  FocusScope.of(context).unfocus();

                                  final url = await showDialog<String>(
                                    context: context,
                                    builder: (context) {
                                      final urlController =
                                          TextEditingController(
                                            text: _attachmentController.text,
                                          );
                                      return AlertDialog(
                                        title: const Text('Enter URL'),
                                        content: TextField(
                                          controller: urlController,
                                          decoration: const InputDecoration(
                                            hintText: 'Paste or type URL',
                                          ),
                                          autofocus: true,
                                          keyboardType: TextInputType.url,
                                        ),
                                        actions: [
                                          TextButton(
                                            onPressed:
                                                () =>
                                                    Navigator.of(context).pop(),
                                            child: const Text('Cancel'),
                                          ),
                                          ElevatedButton(
                                            onPressed: () {
                                              final candidate =
                                                  urlController.text.trim();
                                              if (candidate.isEmpty ||
                                                  _isValidHttpUrl(candidate)) {
                                                Navigator.of(
                                                  context,
                                                ).pop(candidate);
                                              } else {
                                                // tampilkan error ringan di dialog
                                                ScaffoldMessenger.of(
                                                  context,
                                                ).showSnackBar(
                                                  const SnackBar(
                                                    content: Text(
                                                      'URL tidak valid. Gunakan http/https.',
                                                    ),
                                                  ),
                                                );
                                              }
                                            },
                                            child: const Text('Attach'),
                                          ),
                                        ],
                                      );
                                    },
                                  );

                                  if (!mounted) return;

                                  if (url != null) {
                                    // jika kosong, berarti user menghapus URL
                                    setState(() {
                                      _selectedAttachmentType =
                                          url.isEmpty ? null : 'url';
                                      _attachmentController.text = url;
                                    });
                                  }
                                  FocusScope.of(context).unfocus();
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
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
        child: Row(
          children: [
            // Cancel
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
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Cancel'),
              ),
            ),
            const SizedBox(width: 16),
            // Send
            Expanded(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF084287),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: _submit,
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
    FocusScope.of(context).unfocus();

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
                    decoration: const InputDecoration(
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
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.maxFinite,
                    height: 200,
                    child:
                        filtered.isEmpty
                            ? const Center(child: Text("No results"))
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
