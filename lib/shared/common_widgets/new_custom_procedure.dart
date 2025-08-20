// new_custom_procedure.dart
import 'package:flutter/material.dart';

class Procedure {
  final int id;
  final String nama;
  const Procedure({required this.id, required this.nama});
}

typedef ProcedureSelected = void Function(Procedure p);

class NewCustomProcedure extends StatefulWidget {
  final String title;
  final List<Procedure> items; // ✅ terima dari parent
  final Procedure? value; // ✅ nilai terpilih dari parent
  final String? selectedProcedureText;
  final ProcedureSelected onSelect;
  final InputDecoration? inputDecoration;
  final FormFieldValidator<String>? validator;

  const NewCustomProcedure({
    super.key,
    required this.items,
    required this.onSelect,
    this.value,
    this.title = 'Select Procedure',
    this.selectedProcedureText,
    this.inputDecoration,
    this.validator,
  });

  @override
  State<NewCustomProcedure> createState() => _NewCustomProcedureState();
}

class _NewCustomProcedureState extends State<NewCustomProcedure> {
  String _search = '';
  Procedure? _selected;

  @override
  void initState() {
    super.initState();
    _selected = widget.value;
  }

  // ✅ sangat penting: respons saat items/value berubah dari parent
  @override
  void didUpdateWidget(covariant NewCustomProcedure oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.items != widget.items || oldWidget.value != widget.value) {
      _selected = widget.value;
      _search = '';
    }
  }

  Future<void> _openDialog() async {
    List<Procedure> _filter(String s) =>
        widget.items
            .where((e) => e.nama.toLowerCase().contains(s.toLowerCase()))
            .toList();

    await showDialog(
      context: context,
      builder: (ctx) {
        var list = _filter(_search);
        return StatefulBuilder(
          builder: (ctx, setDialog) {
            return AlertDialog(
              title: Text(widget.title),
              content: SizedBox(
                width: double.maxFinite,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      decoration: const InputDecoration(
                        hintText: 'Cari prosedur…',
                        prefixIcon: Icon(Icons.search),
                      ),
                      onChanged: (v) {
                        setDialog(() {
                          _search = v;
                          list = _filter(v);
                        });
                      },
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.maxFinite,
                      height: 260,
                      child:
                          list.isEmpty
                              ? const Center(child: Text('No results'))
                              : ListView.builder(
                                itemCount: list.length,
                                itemBuilder: (_, i) {
                                  final p = list[i];
                                  return ListTile(
                                    title: Text(p.nama),
                                    onTap: () {
                                      setState(() => _selected = p);
                                      widget.onSelect(p);
                                      Navigator.of(ctx).pop();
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
    final text = _selected?.nama ?? widget.selectedProcedureText ?? '';

    return GestureDetector(
      onTap: _openDialog,
      child: AbsorbPointer(
        // AbsorbPointer DI SINI ok, supaya RASA-nya textfield
        child: TextFormField(
          controller: TextEditingController(text: text),
          decoration:
              widget.inputDecoration?.copyWith(hintText: widget.title) ??
              const InputDecoration(hintText: 'Select Procedure'),
          validator: widget.validator,
        ),
      ),
    );
  }
}
