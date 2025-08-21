import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:urolog/app/constants/text_font_style.dart';
import '../../gen/colors.gen.dart';

class CustomPickerApi {
  final int id;
  final String nama;

  CustomPickerApi({required this.id, required this.nama});

  factory CustomPickerApi.fromJson(Map<String, dynamic> json) {
    return CustomPickerApi(id: json['id'] ?? 0, nama: json['nama'] ?? '');
  }
}

typedef CustomPickerSelected = void Function(CustomPickerApi item);

class CustomPickerWidget extends StatefulWidget {
  final String title;
  final String? selectedText;
  final CustomPickerSelected onSelect;
  final InputDecoration? inputDecoration;
  final FormFieldValidator<String>? validator;

  final List<CustomPickerApi> items;
  final bool isLoading;
  final String? error;
  final VoidCallback onRetry;
  final bool enabled;

  const CustomPickerWidget({
    super.key,
    required this.items,
    required this.onSelect,
    required this.isLoading,
    required this.onRetry,
    this.error,
    this.title = "Select Item",
    this.selectedText,
    this.inputDecoration,
    this.validator,
    this.enabled = true,
  });

  @override
  State<CustomPickerWidget> createState() => _CustomPickerWidgetState();
}

class _CustomPickerWidgetState extends State<CustomPickerWidget> {
  String _searchValue = '';
  CustomPickerApi? _selectedItem;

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
    List<CustomPickerApi> filtered(String s) =>
        widget.items
            .where((item) => item.nama.toLowerCase().contains(s.toLowerCase()))
            .toList();

    await showDialog(
      context: context,
      builder: (ctx) {
        List<CustomPickerApi> searchList = filtered(_searchValue);
        return StatefulBuilder(
          builder: (ctx, setDialogState) {
            return AlertDialog(
              title: Text(widget.title),
              content: SizedBox(
                width: double.maxFinite,
                child:
                    widget.isLoading
                        ? const Center(child: CircularProgressIndicator())
                        : widget.error != null
                        ? Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              widget.error!,
                              style: const TextStyle(color: Colors.red),
                            ),
                            const SizedBox(height: 8),
                            ElevatedButton(
                              onPressed: widget.onRetry,
                              child: const Text("Retry"),
                            ),
                          ],
                        )
                        : Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            TextField(
                              decoration: const InputDecoration(
                                hintText: "Search...",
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
                              constraints: const BoxConstraints(maxHeight: 230),
                              child:
                                  searchList.isEmpty
                                      ? const Center(child: Text("No results"))
                                      : ListView.builder(
                                        shrinkWrap: true,
                                        itemCount: searchList.length,
                                        itemBuilder: (_, idx) {
                                          final item = searchList[idx];
                                          return ListTile(
                                            title: Text(item.nama),
                                            onTap: () {
                                              setState(() {
                                                _selectedItem = item;
                                              });
                                              widget.onSelect(item);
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
    final valueText = _selectedItem?.nama ?? widget.selectedText ?? '';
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
