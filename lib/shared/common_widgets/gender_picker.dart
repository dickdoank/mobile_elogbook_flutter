import 'package:flutter/material.dart';

class Gender {
  final int id;
  final String nama;

  Gender({required this.id, required this.nama});

  factory Gender.fromJson(Map<String, dynamic> json) {
    return Gender(id: json['id'] ?? 0, nama: json['nama'] ?? '');
  }
}

typedef GenderSelected = void Function(Gender Gender);

class GenderPicker extends StatefulWidget {
  final String title;
  final String? selectedGenderText;
  final GenderSelected onSelect;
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
  List<Gender> _Genders = [];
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
      // TODO: Replace with your actual API call
      // Simulating a response delay
      await Future.delayed(Duration(seconds: 1));

      // Replace this mock list with real API data
      List<Map<String, dynamic>> responseData = [
        {'id': 1, 'nama': 'Male'},
        {'id': 2, 'nama': 'Female'},
      ];

      setState(() {
        _Genders = responseData.map((e) => Gender.fromJson(e)).toList();
        _loading = false;
      });
    } catch (e) {
      setState(() {
        _error = "Failed to fetch Genders! (${e.toString()})";
        _loading = false;
      });
    }
  }

  Future<void> _showPickerDialog() async {
    List<Gender> filtered(String s) =>
        _Genders.where(
          (div) => div.nama.toLowerCase().contains(s.toLowerCase()),
        ).toList();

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
                                hintText: "Search Genders...",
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
                                          final div = searchList[idx];
                                          return ListTile(
                                            title: Text(div.nama),
                                            onTap: () {
                                              setState(() {
                                                _selectedGender = div;
                                              });
                                              widget.onSelect(div);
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
                  InputDecoration(
                    hintText: widget.title,
                    suffixIcon: const Icon(Icons.search),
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
