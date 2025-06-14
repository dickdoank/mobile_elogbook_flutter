import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;

import '../../../../utils/logger.dart' show AppLogger;

import 'package:flutter/material.dart';
import 'package:flutter_sound/flutter_sound.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';

FlutterSoundRecorder _recorder = FlutterSoundRecorder();
FlutterSoundPlayer _player = FlutterSoundPlayer();
bool _isRecorderInitialized = false;
bool _isRecording = false;
String? _filePath;

class EthicalViolationScreen extends StatefulWidget {
  const EthicalViolationScreen({super.key});
  @override
  _EthicalViolationScreenState createState() => _EthicalViolationScreenState();
}

class _EthicalViolationScreenState extends State<EthicalViolationScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _noteController = TextEditingController();
  DateTime? selectedDate;

  // Speech to Text
  late stt.SpeechToText _speech;
  bool _isListening = false;

  final List<Map<String, String>> ppdsList = [
    {
      'name': 'Reno Pino Putra',
      'semester': '1',
      'department': 'Urology',
      'year': '2025',
      'image': 'https://randomuser.me/api/portraits/men/32.jpg',
    },
    {
      'name': 'Naomi Marbun',
      'semester': '1',
      'department': 'Urology',
      'year': '2025',
      'image': 'https://randomuser.me/api/portraits/women/44.jpg',
    },
    {
      'name': 'Sidik Mochtar',
      'semester': '1',
      'department': 'Urology',
      'year': '2025',
      'image': 'https://randomuser.me/api/portraits/men/65.jpg',
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _initRecorder();
    _player.openPlayer();
  }

  Future<void> _initRecorder() async {
    final status = await Permission.microphone.request();
    if (status != PermissionStatus.granted) {
      throw RecordingPermissionException('Microphone permission not granted');
    }

    await _recorder.openRecorder();
    _isRecorderInitialized = true;
  }

/*  void _listenVoice(Function setState) async {
    if (!_isListening) {
      bool available = await _speech.initialize();
      if (available) {
        setState(() => _isListening = true);
        _speech.listen(onResult: (result) {
          setState(() {
            AppLogger.i("✅ sidik TEST RECORD",result.recognizedWords);
            _noteController.text = result.recognizedWords;
          });
        });
      }
    } else {
      setState(() => _isListening = false);
      _speech.stop();
    }
  }*/

  void _showViolationDialog(BuildContext context, String name) {
    selectedDate = DateTime.now();
    _noteController.text = '';

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        contentPadding: EdgeInsets.all(20),
        content: StatefulBuilder(
          builder: (context, setState) => Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Ethical Violation',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              SizedBox(height: 20),
              Align(
                  alignment: Alignment.centerLeft,
                  child: Text('Select Date',
                      style: TextStyle(fontWeight: FontWeight.w500))),
              SizedBox(height: 8),
              GestureDetector(
                onTap: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: selectedDate!,
                    firstDate: DateTime(2020),
                    lastDate: DateTime(2030),
                  );
                  if (picked != null) {
                    setState(() => selectedDate = picked);
                  }
                },
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                  decoration: BoxDecoration(
                    color: Color(0xFFEAF5FF),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          "${selectedDate!.day.toString().padLeft(2, '0')}-${selectedDate!.month.toString().padLeft(2, '0')}-${selectedDate!.year}",
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                      Icon(Icons.calendar_today_outlined, size: 20),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20),
              Align(
                  alignment: Alignment.centerLeft,
                  child: Text('Note',
                      style: TextStyle(fontWeight: FontWeight.w500))),
              SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _noteController,
                      decoration: InputDecoration(
                        hintText: 'Lorem Ipsum sit dolor amet',
                        fillColor: Color(0xFFEAF5FF),
                        filled: true,
                        contentPadding:
                        EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 8),
                  GestureDetector(
                    onTap: () =>_showVoiceDialog(context),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Color(0xFFEAF5FF),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: EdgeInsets.all(12),
                      child: Icon(
                        _isListening ? Icons.mic : Icons.mic_none,
                        color: Colors.blue,
                      ),
                    ),
                  )
                ],
              ),
              SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        _speech.stop();
                        Navigator.pop(context);
                      },
                      child: Text("Back"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey.shade400,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        print('Date: $selectedDate');
                        print('Note: ${_noteController.text}');
                        _speech.stop();
                        Navigator.pop(context);
                      },
                      child: Text("Submit"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF003366),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _recorder.closeRecorder();
    _player.closePlayer();
    super.dispose();
  }

  Future<void> _startRecording() async {
    final dir = await getApplicationDocumentsDirectory();
    _filePath = '${dir.path}/voice_note.aac';
    await _recorder.startRecorder(toFile: _filePath);
    setState(() => _isRecording = true);
  }

  Future<void> _stopRecording() async {
    await _recorder.stopRecorder();
    setState(() => _isRecording = false);
  }

  void _playRecording() async {
    if (_filePath != null) {
      await _player.startPlayer(fromURI: _filePath);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(color: Colors.black),
        backgroundColor: Colors.white,
        title: Text('Ethical Violation', style: TextStyle(color: Colors.black)),
        elevation: 0,
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          SizedBox(height: 10),
          TabBar(
            controller: _tabController,
            tabs: [
              Tab(text: 'Selects PPDS'),
              Tab(text: 'History'),
            ],
            labelColor: Colors.blue,
            unselectedLabelColor: Colors.black,
            indicatorColor: Colors.blue,
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                ListView.builder(
                  itemCount: ppdsList.length,
                  itemBuilder: (context, index) {
                    final ppds = ppdsList[index];
                    return Padding(
                      padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      child: GestureDetector(
                        onTap: () =>
                            _showViolationDialog(context, ppds['name']!),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Color(0xFFCCE5FF),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundImage: NetworkImage(ppds['image']!),
                              radius: 25,
                            ),
                            title: Text(ppds['name']!,
                                style: TextStyle(fontWeight: FontWeight.bold)),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Semester ${ppds['semester']}'),
                                Text('${ppds['department']}'),
                                Text('Year of Entry ${ppds['year']}'),
                              ],
                            ),
                            trailing: Icon(Icons.warning_amber_rounded,
                                color: Colors.orange),
                            contentPadding: EdgeInsets.all(12),
                          ),
                        ),
                      ),
                    );
                  },
                ),
                Center(child: Text("History tab content")),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showVoiceDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        contentPadding: EdgeInsets.all(20),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Feedback', style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            _buildRow('Date', '20–04–2025'),
            _buildRow('Time', '15:20'),
            _buildRow('Assessed by', 'dr. Sanjaya Sp.U'),
            _buildRow('Notes', 'Reno needs learn Bla, Bla, Bla, ...'),
            SizedBox(height: 15),
            if (_filePath != null)
              Row(
                children: [
                  IconButton(
                    icon: Icon(Icons.play_arrow),
                    onPressed: _playRecording,
                  ),
                  Text("0:35") // Static duration for UI
                ],
              ),
            ElevatedButton(
              onPressed: _isRecording ? _stopRecording : _startRecording,
              style: ElevatedButton.styleFrom(
                backgroundColor: _isRecording ? Colors.red : Colors.blue,
              ),
              child: Text(_isRecording ? 'Stop Recording' : 'Start Recording'),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                shape: StadiumBorder(),
              ),
              child: Text('Close'),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label),
        Text(value, style: TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }

}
