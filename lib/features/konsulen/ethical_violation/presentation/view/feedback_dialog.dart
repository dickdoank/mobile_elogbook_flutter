import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

class FeedbackDialog extends StatefulWidget {
  final String date;
  final String time;
  final String assesedby;
  final String notes;
  final String audioUrl; // url atau path audio

  const FeedbackDialog({
    super.key,
    required this.date,
    required this.time,
    required this.assesedby,
    required this.notes,
    required this.audioUrl,
  });

  @override
  State<FeedbackDialog> createState() => _FeedbackDialogState();
}

class _FeedbackDialogState extends State<FeedbackDialog> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  bool _isPlaying = false;
  Duration _duration = Duration.zero;
  Duration _position = Duration.zero;

  @override
  void initState() {
    super.initState();

    _audioPlayer.onDurationChanged.listen((d) {
      setState(() => _duration = d);
    });

    _audioPlayer.onPositionChanged.listen((p) {
      setState(() => _position = p);
    });

    _audioPlayer.onPlayerComplete.listen((_) {
      setState(() {
        _isPlaying = false;
        _position = Duration.zero;
      });
    });
  }

  Future<void> _togglePlay() async {
    if (_isPlaying) {
      await _audioPlayer.pause();
      setState(() => _isPlaying = false);
    } else {
      await _audioPlayer.play(UrlSource(widget.audioUrl));
      setState(() => _isPlaying = true);
    }
  }

  String _formatTime(Duration d) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(d.inMinutes.remainder(60));
    final seconds = twoDigits(d.inSeconds.remainder(60));
    return "$minutes:$seconds";
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Container(
        width: 320,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFFE6F2FF), // sama seperti contoh gambar
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Feedback",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 8),
            _rowText("Date", widget.date),
            _rowText("Time", widget.time),
            _rowText("Assessed by", widget.assesedby, bold: true),
            const SizedBox(height: 8),
            const Text("Notes", style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Text(widget.notes),
            ),
            const SizedBox(height: 12),
            // Audio player sederhana (pakai Slider + IconButton)
            Row(
              children: [
                IconButton(
                  icon: Icon(_isPlaying ? Icons.pause : Icons.play_arrow),
                  onPressed: _togglePlay,
                ),
                Expanded(
                  child: Slider(
                    value: _position.inSeconds.toDouble(),
                    min: 0,
                    max:
                        _duration.inSeconds.toDouble() > 0
                            ? _duration.inSeconds.toDouble()
                            : 1,
                    onChanged: (value) async {
                      final position = Duration(seconds: value.toInt());
                      await _audioPlayer.seek(position);
                      setState(() => _position = position);
                    },
                  ),
                ),
                Text(_formatTime(_position)),
              ],
            ),
            const SizedBox(height: 12),
            Center(
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Close"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _rowText(String label, String value, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
          Text(
            value,
            style: TextStyle(
              fontWeight: bold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}

// import 'package:flutter/material.dart';

// class FeedbackDialog extends StatelessWidget {
//   final String date;
//   final String time;
//   final String assesedby;
//   final String notes;
//   final String audioUrl; // url atau path audio

//   const FeedbackDialog({
//     super.key,
//     required this.date,
//     required this.time,
//     required this.assesedby,
//     required this.notes,
//     required this.audioUrl,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Dialog(
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       child: Container(
//         width: 320,
//         padding: const EdgeInsets.all(16),
//         decoration: BoxDecoration(
//           color: const Color(0xFFE6F2FF), // sama seperti contoh gambar
//           borderRadius: BorderRadius.circular(12),
//         ),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const Text(
//               "Feedback",
//               style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
//             ),
//             const SizedBox(height: 8),
//             _rowText("Date", date),
//             _rowText("Time", time),
//             _rowText("Assessed by", assesedby, bold: true),
//             const SizedBox(height: 8),
//             const Text("Notes", style: TextStyle(fontWeight: FontWeight.bold)),
//             const SizedBox(height: 4),
//             Container(
//               padding: const EdgeInsets.all(8),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(6),
//                 border: Border.all(color: Colors.grey.shade300),
//               ),
//               child: Text(notes),
//             ),
//             const SizedBox(height: 12),
//             // Audio player sederhana (pakai Slider + IconButton)
//             Row(
//               children: [
//                 IconButton(
//                   icon: const Icon(Icons.play_arrow),
//                   onPressed: () {
//                     // TODO: integrasikan dengan audio_player package
//                   },
//                 ),
//                 Expanded(
//                   child: Slider(value: 0, min: 0, max: 35, onChanged: (_) {}),
//                 ),
//                 const Text("0:35"),
//               ],
//             ),
//             const SizedBox(height: 12),
//             Center(
//               child: ElevatedButton(
//                 onPressed: () => Navigator.pop(context),
//                 child: const Text("Close"),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _rowText(String label, String value, {bool bold = false}) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 2),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
//           Text(
//             value,
//             style: TextStyle(
//               fontWeight: bold ? FontWeight.bold : FontWeight.normal,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
