import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:urolog/app/constants/text_font_style.dart';
import '../../gen/colors.gen.dart';

class Division {
  final int id;
  final String nama;

  Division({required this.id, required this.nama});

  factory Division.fromJson(Map<String, dynamic> json) {
    return Division(id: json['id'] ?? 0, nama: json['nama'] ?? '');
  }
}

typedef DivisionSelected = void Function(Division division);

class DivisionPicker extends StatefulWidget {
  final String title;
  final String? selectedDivisionText;
  final DivisionSelected onSelect;
  final InputDecoration? inputDecoration;
  final FormFieldValidator<String>? validator;
  final bool enabled;

  const DivisionPicker({
    super.key,
    required this.onSelect,
    this.title = "Select Division",
    this.selectedDivisionText,
    this.inputDecoration,
    this.validator,
    this.enabled = true,
  });

  @override
  State<DivisionPicker> createState() => _DivisionPickerState();
}

class _DivisionPickerState extends State<DivisionPicker> {
  List<Division> _divisions = [];
  bool _loading = true;
  String? _error;
  String _searchValue = '';
  Division? _selectedDivision;

  @override
  void initState() {
    super.initState();
    _fetchDivisions();
  }

  Future<void> _fetchDivisions() async {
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
        {'id': 1, 'nama': 'Division A'},
        {'id': 2, 'nama': 'Division B'},
        {'id': 3, 'nama': 'Division C'},
      ];

      setState(() {
        _divisions = responseData.map((e) => Division.fromJson(e)).toList();
        _loading = false;
      });
    } catch (e) {
      setState(() {
        _error = "Failed to fetch divisions! (${e.toString()})";
        _loading = false;
      });
    }
  }

  InputDecoration _defaultInputDecoration(String title) {
    return InputDecoration(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: AppColors.textInputBorder),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: AppColors.textInputBorder),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: AppColors.textInputBorder),
      ),

      fillColor: AppColors.textInputFill,
      filled: true,
      contentPadding: EdgeInsets.all(16.sp),
      suffixIcon: const Icon(
        Icons.arrow_drop_down_sharp,
        color: AppColors.c202020,
      ),
      hintText: title,
      hintStyle: TextFontStyle.headline12w400cF1F1F1styleLexend.copyWith(
        fontSize: 14.sp,
        color: AppColors.c202020.withValues(alpha: .6),
      ),
      labelStyle: TextFontStyle.headline12w400cF1F1F1styleLexend.copyWith(
        fontSize: 14.sp,
        color: AppColors.c202020.withValues(alpha: .6),
      ),
      errorStyle: TextStyle(fontSize: 10.sp, fontWeight: FontWeight.w400),
      disabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(
          color: AppColors.textInputBorder.withValues(alpha: 0.19),
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: Colors.red),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: AppColors.textInputBorder),
      ),
      isDense: true,
    );
  }

  Future<void> _showPickerDialog() async {
    List<Division> filtered(String s) =>
        _divisions
            .where((div) => div.nama.toLowerCase().contains(s.toLowerCase()))
            .toList();

    await showDialog(
      context: context,
      builder: (ctx) {
        List<Division> searchList = filtered(_searchValue);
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
                              onPressed: _fetchDivisions,
                              child: const Text("Retry"),
                            ),
                          ],
                        )
                        : Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            TextField(
                              decoration: InputDecoration(
                                hintText: "Search divisions...",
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
                            ConstrainedBox(
                              constraints: BoxConstraints(maxHeight: 230),
                              child:
                                  searchList.isEmpty
                                      ? const Center(child: Text("No results"))
                                      : ListView.builder(
                                        shrinkWrap: true,
                                        itemCount: searchList.length,
                                        itemBuilder: (_, idx) {
                                          final div = searchList[idx];
                                          return ListTile(
                                            title: Text(div.nama),
                                            onTap: () {
                                              setState(() {
                                                _selectedDivision = div;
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
    final valueText =
        _selectedDivision?.nama ?? widget.selectedDivisionText ?? '';
    return GestureDetector(
      onTap: widget.enabled ? _showPickerDialog : null,
      child: AbsorbPointer(
        child: TextFormField(
          cursorHeight: 20.h,
          decoration: (widget.inputDecoration ??
                  _defaultInputDecoration(widget.title))
              .copyWith(
                hintText: widget.title,
                enabled: widget.enabled,
                // fillColor: widget.enabled ? null : Colors.grey.shade200,
                filled: !widget.enabled,
              ),
          controller: TextEditingController(text: valueText),
          validator: widget.validator,
          style: TextFontStyle.headline12w400cF1F1F1styleLexend.copyWith(
            fontSize: 14.sp,
            color: AppColors.c202020,
          ),
          readOnly: true,
          enabled: widget.enabled,
        ),
      ),
    );
  }
}
