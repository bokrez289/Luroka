import 'dart:async';

import 'package:flutter/material.dart';
import 'package:qr_code_scanner_plus/qr_code_scanner_plus.dart';

import '../services/cloud_backup_recovery.dart';
import '../services/companion_remote/remote_qr_address.dart';
import '../services/secure_server_pairing_client.dart';
import '../i18n/strings.g.dart';

enum SecureTransferQrKind { pairing, recovery, remote }

/// Validate locally before a scanned capability reaches a pairing/restore flow.
/// Unrelated or oversized QR payloads must never be logged or sent to a server.
bool isSecureTransferQr(String? value, SecureTransferQrKind kind) {
  if (value == null || value.isEmpty || value.length > 512) return false;
  try {
    switch (kind) {
      case SecureTransferQrKind.pairing:
        ServerPairingInvite.parse(Uri.parse(value));
      case SecureTransferQrKind.recovery:
        CloudBackupRecoveryCode.parse(value);
      case SecureTransferQrKind.remote:
        return remoteQrAddress(value) != null;
    }
    return true;
  } on FormatException {
    return false;
  }
}

/// Opens the camera only in response to the user's explicit scan action.
Future<String?> scanSecureTransferQr(BuildContext context, SecureTransferQrKind kind) =>
    Navigator.of(context).push<String>(MaterialPageRoute(builder: (_) => _ScannerScreen(kind: kind)));

class _ScannerScreen extends StatefulWidget {
  const _ScannerScreen({required this.kind});
  final SecureTransferQrKind kind;
  @override
  State<_ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends State<_ScannerScreen> with WidgetsBindingObserver {
  final _qrKey = GlobalKey(debugLabel: 'secure-transfer-scanner');
  QRViewController? _controller;
  StreamSubscription<Barcode>? _subscription;
  bool _accepted = false;
  bool _cameraUnavailable = false;
  bool _unrecognizedCode = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    unawaited(_subscription?.cancel());
    // QRView owns and disposes its controller and native camera.
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    unawaited(_setCameraActive(state == AppLifecycleState.resumed));
  }

  Future<void> _setCameraActive(bool active) async {
    final controller = _controller;
    if (controller == null || controller.disposed) return;
    try {
      if (active && !_accepted) {
        await controller.resumeCamera();
      } else {
        await controller.pauseCamera();
      }
    } on CameraException {
      if (mounted) setState(() => _cameraUnavailable = true);
    }
  }

  void _created(QRViewController controller) {
    unawaited(_subscription?.cancel());
    _controller = controller;
    _subscription = controller.scannedDataStream.listen(_detected);
    if (WidgetsBinding.instance.lifecycleState != AppLifecycleState.resumed) {
      unawaited(_setCameraActive(false));
    }
  }

  void _detected(Barcode barcode) {
    if (_accepted || !mounted || WidgetsBinding.instance.lifecycleState != AppLifecycleState.resumed) return;
    final value = barcode.code;
    if (!isSecureTransferQr(value, widget.kind)) {
      if (!_unrecognizedCode) setState(() => _unrecognizedCode = true);
      return;
    }
    _accepted = true;
    unawaited(_setCameraActive(false));
    Navigator.of(context).pop(value);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text(switch (widget.kind) {
        SecureTransferQrKind.remote => t.mdblistShelves.scanTvCode,
        SecureTransferQrKind.recovery => 'Scan backup recovery code',
        SecureTransferQrKind.pairing => 'Scan TV invitation',
      }),
    ),
    body: LayoutBuilder(
      builder: (context, bounds) => Column(
        children: [
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final cutout = (constraints.biggest.shortestSide * .78).clamp(100.0, 360.0);
                return QRView(
                  key: _qrKey,
                  onQRViewCreated: _created,
                  formatsAllowed: const [BarcodeFormat.qrcode],
                  overlay: QrScannerOverlayShape(
                    borderColor: widget.kind == SecureTransferQrKind.recovery
                        ? Colors.tealAccent
                        : Colors.lightBlueAccent,
                    borderRadius: 16,
                    borderLength: 32,
                    borderWidth: 4,
                    cutOutSize: cutout,
                  ),
                  onPermissionSet: (_, granted) {
                    if (mounted) setState(() => _cameraUnavailable = !granted);
                  },
                );
              },
            ),
          ),
          ConstrainedBox(
            constraints: BoxConstraints(maxHeight: bounds.maxHeight * .5),
            child: SingleChildScrollView(
              child: SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            widget.kind == SecureTransferQrKind.recovery
                                ? Icons.settings_backup_restore
                                : Icons.connected_tv,
                          ),
                          const SizedBox(width: 8),
                          Text(switch (widget.kind) {
                            SecureTransferQrKind.remote => t.companionRemote.title,
                            SecureTransferQrKind.recovery => 'BACKUP RECOVERY',
                            SecureTransferQrKind.pairing => 'TV CONNECTION',
                          }, style: const TextStyle(fontWeight: FontWeight.w700)),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        widget.kind == SecureTransferQrKind.remote
                            ? _cameraUnavailable
                                  ? t.mdblistShelves.cameraUnavailable
                                  : _unrecognizedCode
                                  ? t.mdblistShelves.invalidTvCode
                                  : t.mdblistShelves.scanTvCode
                            : _cameraUnavailable
                            ? 'Camera unavailable. Allow camera access in device settings or enter the code manually.'
                            : _unrecognizedCode
                            ? widget.kind == SecureTransferQrKind.recovery
                                  ? 'This is not a saved backup code. For a TV invitation, use Connect a TV instead.'
                                  : 'This is not a TV invitation. For a saved backup code, use Restore cloud backup instead.'
                            : 'Fit the whole QR and its white border inside the frame. Keep your phone steady; move back slightly if the image is blurry. Avoid reflections on the TV.',
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      TextButton.icon(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.keyboard_outlined),
                        label: Text(
                          widget.kind == SecureTransferQrKind.remote ? t.common.cancel : 'Enter code manually instead',
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
