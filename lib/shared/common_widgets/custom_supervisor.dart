import 'package:flutter/material.dart';
import 'package:rxdart/subjects.dart';

import 'package:urolog/features/ppds/epa_assessment/data/repositories/procedure_rx.dart';
import 'package:urolog/features/ppds/epa_assessment/model/procedure_response_model.dart';

class Supervisor {
  final int id;
  final String nama;

  Supervisor({required this.id, required this.nama});

  factory Supervisor.fromJson(Map<String, dynamic> json) {
    return Supervisor(id: json['id'], nama: json['nama']);
  }
}

typedef ProcedureSelected = void Function(Supervisor procedure);

class ProcedurePicker extends StatefulWidget {
  final String title;
  final String? selectedProcedureText;
  final ProcedureSelected onSelect;
  final InputDecoration? inputDecoration;
  final FormFieldValidator<String>? validator;

  const ProcedurePicker({
    super.key,
    required this.onSelect,
    this.title = "Select Supervisor",
    this.selectedProcedureText,
    this.inputDecoration,
    this.validator,
  });

  @override
  State<ProcedurePicker> createState() => _ProcedurePickerState();
}

class _ProcedurePickerState extends State<ProcedurePicker> {
  List<Supervisor> _procedures = [];
  bool _loading = true;
  String? _error;
  String _searchValue = '';
  Supervisor? _selectedProcedure;

  @override
  void initState() {
    super.initState();
    _fetchProcedures();
  }

  Future<void> _fetchProcedures() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final procedureRx = ProcedureRx(
        empty: ProcedureResponseModel(),
        dataFetcher: BehaviorSubject<ProcedureResponseModel>(),
      );

      ProcedureResponseModel response = await procedureRx.call();
      if (response.status == 200 && response.data != null) {
        // Map your app UI model if necessary
        _procedures =
            response.data!
                .map((e) => Supervisor(id: e.id ?? 0, nama: e.nama ?? ''))
                .toList();
        setState(() {
          _loading = false;
        });
      } else {
        setState(() {
          _error = "API error: ${response.statusMessage ?? 'Unknown error'}";
          _loading = false;
        });
      }
    } catch (e) {
      setState(() {
        _error = "Failed to fetch procedures! (${e.toString()})";
        _loading = false;
      });
    }
  }

  Future<void> _showPickerDialog() async {
    List<Supervisor> filtered(String s) =>
        _procedures
            .where((proc) => proc.nama.toLowerCase().contains(s.toLowerCase()))
            .toList();

    await showDialog(
      context: context,
      builder: (ctx) {
        List<Supervisor> searchList = filtered(_searchValue);
        return StatefulBuilder(
          builder: (ctx, setDialogState) {
            return AlertDialog(
              title: Text(widget.title),
              content: SizedBox(
                width: double.maxFinite,
                child:
                    _loading
                        ? Center(child: CircularProgressIndicator())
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
                              onPressed: _fetchProcedures,
                              child: const Text("Retry"),
                            ),
                          ],
                        )
                        : Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            TextField(
                              decoration: InputDecoration(
                                hintText: "Cari nama/deskripsi...",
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
                              width: double.maxFinite,
                              height: 230,
                              child:
                                  searchList.isEmpty
                                      ? Center(child: Text("No results"))
                                      : ListView.builder(
                                        itemCount: searchList.length,
                                        itemBuilder: (_, idx) {
                                          final proc = searchList[idx];
                                          return ListTile(
                                            title: Text(proc.nama),
                                            subtitle: Text(proc.nama),
                                            onTap: () {
                                              setState(() {
                                                _selectedProcedure = proc;
                                              });
                                              widget.onSelect(proc);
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
        _selectedProcedure?.nama ?? widget.selectedProcedureText ?? '';
    return GestureDetector(
      onTap: _showPickerDialog,
      child: AbsorbPointer(
        child: TextFormField(
          decoration:
              widget.inputDecoration?.copyWith(hintText: widget.title) ??
              InputDecoration(
                hintText: widget.title,
                suffixIcon: Icon(Icons.search),
              ),
          controller: TextEditingController(text: valueText),
          validator: widget.validator,
        ),
      ),
    );
  }
}
