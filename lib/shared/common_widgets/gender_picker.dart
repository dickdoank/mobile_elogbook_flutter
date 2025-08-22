import 'package:flutter/material.dart';

class Gender {
  final int id;
  final String nama;

  Gender({required this.id, required this.nama});

  factory Gender.fromJson(Map<String, dynamic> json) {
    return Gender(id: json['id'] ?? 0, nama: json['nama'] ?? '');
  }
}

/// Callback sekarang mengembalikan 'L' atau 'P'
typedef GenderSelected = void Function(String genderCode);

class GenderPicker extends StatefulWidget {
  final String title;
  final String? selectedGenderText;
  final GenderSelected onSelect; // <— kirim 'L'/'P'
  final InputDecoration? inputDecoration;
  final FormFieldValidator<String>? validator;
  final bool enabled;

  const GenderPicker({
    super.key,
    required this.onSelect,
    this.title = "Select Gender",
    this.selectedGenderText,
    this.inputDecoration,
    this.validator,
    this.enabled = true,
  });

  @override
  State<GenderPicker> createState() => _GenderPickerState();
}

class _GenderPickerState extends State<GenderPicker> {
  List<Gender> _genders = [];
  bool _loading = true;
  String? _error;
  String _searchValue = '';
  Gender? _selectedGender;

  @override
  void initState() {
    super.initState();
    _fetchGenders();
  }

  Future<void> _fetchGenders() async {
    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      // simulasi fetch
      await Future.delayed(const Duration(seconds: 1));

      // Contoh data; backend kamu boleh tetap hanya id/nama
      final responseData = <Map<String, dynamic>>[
        {'id': 1, 'nama': 'Male'},
        {'id': 2, 'nama': 'Female'},
      ];

      setState(() {
        _genders = responseData.map((e) => Gender.fromJson(e)).toList();
        _loading = false;
      });
    } catch (e) {
      setState(() {
        _error = "Failed to fetch genders! (${e.toString()})";
        _loading = false;
      });
    }
  }

  /// Map Gender -> 'L' / 'P'
  String _genderToCode(Gender g) {
    // Utamakan id jika konsisten (misal 1=L, 2=P)
    if (g.id == 1) return 'L';
    if (g.id == 2) return 'P';

    // Fallback by name
    final n = g.nama.toLowerCase();
    if (n.contains('male') || n.contains('laki')) return 'L';
    if (n.contains('female') || n.contains('perempuan')) return 'P';

    // Default fallback (silakan ubah sesuai kebutuhan)
    return 'L';
    // atau: throw Exception('Unknown gender');
  }

  Future<void> _showPickerDialog() async {
    List<Gender> filtered(String s) =>
        _genders
            .where((g) => g.nama.toLowerCase().contains(s.toLowerCase()))
            .toList();

    await showDialog(
      context: context,
      builder: (ctx) {
        List<Gender> searchList = filtered(_searchValue);
        return StatefulBuilder(
          builder: (ctx, setDialogState) {
            return AlertDialog(
              title: Text(widget.title),
              content: SizedBox(
                width: double.maxFinite,
                child:
                    _loading
                        ? const Center(child: CircularProgressIndicator())
                        : _error != null
                        ? Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              _error!,
                              style: const TextStyle(color: Colors.red),
                            ),
                            const SizedBox(height: 8),
                            ElevatedButton(
                              onPressed: _fetchGenders,
                              child: const Text("Retry"),
                            ),
                          ],
                        )
                        : Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            TextField(
                              decoration: const InputDecoration(
                                hintText: "Search genders...",
                                prefixIcon: Icon(Icons.search),
                              ),
                              onChanged: (value) {
                                setDialogState(() {
                                  _searchValue = value;
                                  searchList = filtered(value);
                                });
                              },
                            ),
                            const SizedBox(height: 14),
                            SizedBox(
                              height: 230,
                              child:
                                  searchList.isEmpty
                                      ? const Center(child: Text("No results"))
                                      : ListView.builder(
                                        itemCount: searchList.length,
                                        itemBuilder: (_, idx) {
                                          final g = searchList[idx];
                                          return ListTile(
                                            title: Text(g.nama),
                                            onTap: () {
                                              final code = _genderToCode(
                                                g,
                                              ); // 'L' / 'P'
                                              setState(
                                                () => _selectedGender = g,
                                              );
                                              widget.onSelect(
                                                code,
                                              ); // <-- kirim ke parent
                                              Navigator.of(context).pop();
                                            },
                                          );
                                        },
                                      ),
                            ),
                          ],
                        ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final valueText = _selectedGender?.nama ?? widget.selectedGenderText ?? '';
    return GestureDetector(
      onTap: widget.enabled ? _showPickerDialog : null,
      child: AbsorbPointer(
        child: TextFormField(
          decoration: (widget.inputDecoration?.copyWith(
                    hintText: widget.title,
                  ) ??
                  const InputDecoration(
                    hintText: "Select Gender",
                    suffixIcon: Icon(Icons.search),
                  ))
              .copyWith(enabled: widget.enabled, filled: !widget.enabled),
          controller: TextEditingController(text: valueText),
          validator: widget.validator,
          enabled: widget.enabled,
        ),
      ),
    );
  }
}
