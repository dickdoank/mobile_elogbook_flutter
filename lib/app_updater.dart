import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:ota_update/ota_update.dart';
import 'package:package_info_plus/package_info_plus.dart';

class AppUpdater {
  static const rcKey = 'app_update_json';

  // Fallback 1: bisa kirim saat build: --dart-define=APP_VERSION=1.4.0
  static const _dfVersion = String.fromEnvironment(
    'APP_VERSION',
    defaultValue: '0.0.0',
  );

  // Fallback 2: konstanta darurat (hampir tidak kepakai kalau di-set via dart-define)
  static const _hardcodedFallback = '0.0.0';

  static Future<String> _getCurrentVersion() async {
    try {
      final info = await PackageInfo.fromPlatform();
      if (info.version.trim().isNotEmpty) return info.version.trim();
    } catch (_) {
      // ignore, we’ll try other fallbacks
    }
    if (_dfVersion.isNotEmpty) return _dfVersion;
    return _hardcodedFallback;
  }

  static int _cmp(String a, String b) {
    List<int> p(String v) =>
        v.split('.').map((e) => int.tryParse(e.trim()) ?? 0).toList();
    final aa = p(a), bb = p(b);
    final maxLen = (aa.length > bb.length) ? aa.length : bb.length;
    for (var i = 0; i < maxLen; i++) {
      final ai = i < aa.length ? aa[i] : 0;
      final bi = i < bb.length ? bb[i] : 0;
      if (ai != bi) return ai - bi;
    }
    return 0;
  }

  static Future<void> checkAndPrompt(BuildContext context) async {
    // Remote Config
    final rc = FirebaseRemoteConfig.instance;
    await rc.setConfigSettings(
      RemoteConfigSettings(
        fetchTimeout: const Duration(seconds: 20),
        minimumFetchInterval: const Duration(minutes: 30),
      ),
    );
    await rc.fetchAndActivate();

    final raw = rc.getString(rcKey);
    if (raw.isEmpty) return;

    final data = jsonDecode(raw) as Map<String, dynamic>;
    final latest = (data['latest_version'] as String? ?? '').trim();
    final minSupported =
        (data['min_supported_version'] as String? ?? '').trim();
    final force = (data['force'] as bool?) ?? false;

    final android = (data['android'] as Map?) ?? {};
    final url = (android['url'] as String? ?? '').trim();
    final fileName = (android['fileName'] as String?)?.trim();
    final sha256 = (android['sha256'] as String?)?.trim();
    final changelog = (data['changelog'] as String?) ?? '';

    final current = (await _getCurrentVersion()).trim();

    final needUpdate = latest.isNotEmpty && _cmp(latest, current) > 0;
    final hardBlock =
        minSupported.isNotEmpty && _cmp(current, minSupported) < 0;
    if (!needUpdate || url.isEmpty) return;

    final must = force || hardBlock;

    await showDialog(
      context: context,
      barrierDismissible: !must,
      builder:
          (_) => _UpdateDialog(
            url: url,
            changelog: changelog,
            force: must,
            version: latest,
            fileNameOverride: fileName,
            sha256: sha256,
          ),
    );
  }
}

class _UpdateDialog extends StatefulWidget {
  final String url;
  final String changelog;
  final bool force;
  final String version;
  final String? fileNameOverride;
  final String? sha256;

  const _UpdateDialog({
    required this.url,
    required this.changelog,
    required this.force,
    required this.version,
    this.fileNameOverride,
    this.sha256,
  });

  @override
  State<_UpdateDialog> createState() => _UpdateDialogState();
}

class _UpdateDialogState extends State<_UpdateDialog> {
  String _status = '';
  double _progress = 0;
  bool _downloading = false;

  Future<void> _startUpdate() async {
    if (_downloading) return;
    setState(() {
      _downloading = true;
      _status = 'Downloading…';
      _progress = 0;
    });

    try {
      final stream = OtaUpdate().execute(
        widget.url,
        destinationFilename: widget.fileNameOverride ?? 'app-release.apk',
        sha256checksum:
            (widget.sha256?.isNotEmpty ?? false) ? widget.sha256 : null,
      );

      await for (final e in stream) {
        if (!mounted) return;
        switch (e.status) {
          case OtaStatus.DOWNLOADING:
            final p = double.tryParse(e.value ?? '') ?? 0;
            setState(() {
              _progress = (p / 100.0).clamp(0.0, 1.0);
              _status = 'Downloading ${p.toStringAsFixed(0)}%';
            });
            break;
          case OtaStatus.INSTALLING:
            setState(() => _status = 'Installing…');
            break;
          case OtaStatus.CHECKSUM_ERROR:
            setState(() {
              _status = 'Checksum validation failed.';
              _downloading = false;
            });
            break;
          case OtaStatus.CANCELED:
            setState(() {
              _status = 'Download canceled.';
              _downloading = false;
              _progress = 0;
            });
            break;
          case OtaStatus.ALREADY_RUNNING_ERROR:
            setState(() {
              _status = 'Another update is already running.';
              _downloading = false;
            });
            break;
          case OtaStatus.PERMISSION_NOT_GRANTED_ERROR:
            setState(() {
              _status = 'Permission not granted.';
              _downloading = false;
            });
            break;
          case OtaStatus.DOWNLOAD_ERROR:
            setState(() {
              _status = 'Download error.';
              _downloading = false;
            });
            break;
          case OtaStatus.INTERNAL_ERROR:
            setState(() {
              _status = 'Internal error: ${e.value ?? ''}';
              _downloading = false;
            });
            break;
        }
      }
    } catch (err) {
      if (!mounted) return;
      setState(() {
        _status = 'Update failed: $err';
        _downloading = false;
      });
    }
  }

  void _cancelDownload() => OtaUpdate().cancel();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        'Update ${widget.version} available'
        '${widget.force ? ' (required)' : ''}',
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.changelog.isNotEmpty) ...[
            const Text(
              'What’s new',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(widget.changelog),
            const SizedBox(height: 12),
          ],
          if (_status.isNotEmpty) Text(_status),
          if (_downloading) ...[
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: (_progress > 0 && _progress < 1) ? _progress : null,
            ),
          ],
        ],
      ),
      actions: [
        if (_downloading)
          TextButton(onPressed: _cancelDownload, child: const Text('Cancel')),
        if (!widget.force && !_downloading)
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Later'),
          ),
        ElevatedButton(
          onPressed: _startUpdate,
          child: Text(_downloading ? 'Updating…' : 'Update now'),
        ),
      ],
    );
  }
}
