import 'dart:async';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';

void main() {
  runApp(const AglBataryaApp());
}

class AglBataryaApp extends StatelessWidget {
  const AglBataryaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AGL Savunma - Batarya Sistemleri',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0A66C2),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}

// -----------------------------------------------------------------------------
// AGL SAVUNMA LOGO BİLEŞENİ
// -----------------------------------------------------------------------------
class AglDefenseLogo extends StatelessWidget {
  final double size;
  const AglDefenseLogo({super.key, this.size = 120});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  const Color(0xFF38BDF8).withValues(alpha: 0.25),
                  const Color(0xFF0A66C2).withValues(alpha: 0.05),
                  Colors.transparent,
                ],
              ),
            ),
          ),
          CustomPaint(
            size: Size(size * 0.95, size * 0.95),
            painter: ShieldPainter(),
          ),
          Center(
            child: SizedBox(
              width: size * 0.52,
              height: size * 0.68,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFF1E293B),
                      borderRadius: BorderRadius.circular(size * 0.08),
                      border: Border.all(
                        color: const Color(0xFF94A3B8),
                        width: size * 0.025,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF38BDF8).withValues(alpha: 0.35),
                          blurRadius: 12,
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                    padding: EdgeInsets.symmetric(
                      horizontal: size * 0.045,
                      vertical: size * 0.05,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: List.generate(5, (index) {
                        return Expanded(
                          child: Container(
                            margin: EdgeInsets.symmetric(vertical: size * 0.008),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(size * 0.015),
                              gradient: const LinearGradient(
                                colors: [
                                  Color(0xFF38BDF8),
                                  Color(0xFF0284C7),
                                ],
                              ),
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                  Positioned(
                    top: 0,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: size * 0.12,
                          height: size * 0.04,
                          decoration: BoxDecoration(
                            color: const Color(0xFF94A3B8),
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(size * 0.02),
                            ),
                          ),
                        ),
                        SizedBox(width: size * 0.05),
                        Container(
                          width: size * 0.12,
                          height: size * 0.04,
                          decoration: BoxDecoration(
                            color: const Color(0xFF94A3B8),
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(size * 0.02),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    Icons.flash_on_rounded,
                    color: Colors.white,
                    size: size * 0.38,
                    shadows: const [
                      Shadow(
                        color: Colors.black54,
                        offset: Offset(1, 1),
                        blurRadius: 4,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ShieldPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF38BDF8).withValues(alpha: 0.65)
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.025
      ..strokeCap = StrokeCap.round;

    final path = Path();
    final w = size.width;
    final h = size.height;

    path.moveTo(w * 0.5, h * 0.06);
    path.quadraticBezierTo(w * 0.72, h * 0.04, w * 0.92, h * 0.15);
    path.quadraticBezierTo(w * 0.94, h * 0.52, w * 0.82, h * 0.76);
    path.quadraticBezierTo(w * 0.5, h * 0.98, w * 0.5, h * 0.98);
    path.quadraticBezierTo(w * 0.5, h * 0.98, w * 0.18, h * 0.76);
    path.quadraticBezierTo(w * 0.06, h * 0.52, w * 0.08, h * 0.15);
    path.quadraticBezierTo(w * 0.28, h * 0.04, w * 0.5, h * 0.06);

    canvas.drawPath(path, paint);

    final innerPaint = Paint()
      ..color = const Color(0xFF0284C7).withValues(alpha: 0.4)
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.012;

    canvas.drawLine(Offset(w * 0.02, h * 0.42), Offset(w * 0.12, h * 0.42), innerPaint);
    canvas.drawCircle(Offset(w * 0.01, h * 0.42), size.width * 0.015, innerPaint);

    canvas.drawLine(Offset(w * 0.98, h * 0.42), Offset(w * 0.88, h * 0.42), innerPaint);
    canvas.drawCircle(Offset(w * 0.99, h * 0.42), size.width * 0.015, innerPaint);

    canvas.drawLine(Offset(w * 0.04, h * 0.32), Offset(w * 0.15, h * 0.35), innerPaint);
    canvas.drawLine(Offset(w * 0.96, h * 0.32), Offset(w * 0.85, h * 0.35), innerPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// -----------------------------------------------------------------------------
// AÇILIŞ EKRANI (SPLASH SCREEN)
// -----------------------------------------------------------------------------
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 2), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const BmsHomePage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1220),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const AglDefenseLogo(size: 150),
            const SizedBox(height: 28),
            const Text(
              'AGL SAVUNMA',
              style: TextStyle(
                fontSize: 34,
                fontWeight: FontWeight.bold,
                letterSpacing: 4,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'BATARYA VE ENERJİ SİSTEMLERİ',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                letterSpacing: 2,
                color: Color(0xFF38BDF8),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: 140,
              child: LinearProgressIndicator(
                backgroundColor: Colors.white10,
                color: const Color(0xFF38BDF8),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// ANA BMS SAYFASI (CANLI BLUETOOTH VERİ OKUMA VE KONTROL)
// -----------------------------------------------------------------------------
class BmsHomePage extends StatefulWidget {
  const BmsHomePage({super.key});

  @override
  State<BmsHomePage> createState() => _BmsHomePageState();
}

class _BmsHomePageState extends State<BmsHomePage> {
  static const String appVersion = 'V1.0';

  int soc = 0; // Şarj Yüzdesi (%)
  double voltageV = 0.0; // Toplam Voltaj (V)
  double currentA = 0.0; // Akım (A)
  double powerW = 0.0; // Güç (W)
  double cellTempC = 0.0; // Hücre Sıcaklığı (Temp sensor 2) (°C)
  double boxTempC = 0.0; // Genel Sıcaklık (Temp sensor 3) (°C)
  int soh = 0; // Batarya Sağlığı (%) - Bağlı değilken %0
  int cycleCount = 0; // Döngü Sayısı
  bool showCycleCount = false; // Batarya sağlığı / Döngü sayısı toggle
  bool powerOutputEnabled = false; // Bağlı değilken kapalı başlar

  bool isScanning = false;
  bool isConnected = false;
  bool isJkBms = false;
  bool _isConnecting = false; // Çift bağlanma / tarama çakışma kilidi
  String connectedDeviceName = 'Bağlı Değil';
  String detectedBmsType = 'Bekleniyor';

  BluetoothDevice? connectedDevice;
  BluetoothCharacteristic? notifyChar;
  BluetoothCharacteristic? writeChar;
  StreamSubscription<List<ScanResult>>? scanSubscription;
  StreamSubscription<bool>? isScanningSubscription;
  StreamSubscription<List<int>>? notifySubscription;
  StreamSubscription<BluetoothConnectionState>? connStateSubscription;
  Timer? pollTimer;

  // JBD/XR paket birleştirme tamponu
  final List<int> _rxBuffer = [];

  @override
  void initState() {
    super.initState();
    isScanningSubscription = FlutterBluePlus.isScanning.listen((scanning) {
      if (mounted && isScanning != scanning && !_isConnecting) {
        setState(() {
          isScanning = scanning;
        });
      }
    });
  }

  @override
  void dispose() {
    pollTimer?.cancel();
    scanSubscription?.cancel();
    isScanningSubscription?.cancel();
    notifySubscription?.cancel();
    connStateSubscription?.cancel();
    connectedDevice?.disconnect();
    super.dispose();
  }

  void _clearTelemetryOnDisconnect({String statusText = 'Bağlantı Kesildi'}) {
    pollTimer?.cancel();
    _rxBuffer.clear();
    if (!mounted) return;
    setState(() {
      isConnected = false;
      isScanning = false;
      _isConnecting = false;
      connectedDevice = null;
      connectedDeviceName = 'Bağlı Değil';
      detectedBmsType = statusText;
      notifyChar = null;
      writeChar = null;
      // Tüm veriler sıfırlanır (temiz ekran)
      soc = 0;
      voltageV = 0.0;
      currentA = 0.0;
      powerW = 0.0;
      cellTempC = 0.0;
      boxTempC = 0.0;
      soh = 0;
      cycleCount = 0;
      showCycleCount = false;
      powerOutputEnabled = false;
    });
  }

  Future<void> _scanAndConnect() async {
    if (isScanning || _isConnecting) return;
    if (isConnected && connectedDevice != null) {
      await connectedDevice!.disconnect();
      return;
    }

    setState(() {
      isScanning = true;
      detectedBmsType = 'Arıyor...';
    });

    try {
      // iOS'un Bluetooth durumunu "on" yapmasını bekle (CBManagerStateUnknown hatasını önler)
      final adapterState = await FlutterBluePlus.adapterState
          .where((s) =>
              s == BluetoothAdapterState.on ||
              s == BluetoothAdapterState.off ||
              s == BluetoothAdapterState.unauthorized)
          .first
          .timeout(
            const Duration(seconds: 5),
            onTimeout: () => BluetoothAdapterState.unknown,
          );

      if (adapterState != BluetoothAdapterState.on) {
        if (mounted) {
          setState(() {
            isScanning = false;
            detectedBmsType = 'Bekleniyor';
          });
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                adapterState == BluetoothAdapterState.unauthorized
                    ? 'Bluetooth izni reddedilmiş. Ayarlar > AGL Savunma bölümünden izin verin.'
                    : 'Bluetooth henüz hazır değil veya kapalı. Lütfen iPhone Bluetooth ayarını açın.',
              ),
            ),
          );
        }
        return;
      }

      // 1. Önce iOS'un zaten bağlı olduğu cihazları kontrol et (FF00 / FFE0)
      final connectedList = await FlutterBluePlus.systemDevices([
        Guid('ff00'),
        Guid('ffe0'),
      ]);
      if (connectedList.isNotEmpty) {
        final dev = connectedList.first;
        final isJk = dev.platformName.toUpperCase().contains('JK');
        await _connectToDevice(dev, isJk);
        return;
      }

      // 2. Eski taramayı ve dinleyiciyi temizle, yeni tarama başlat
      await FlutterBluePlus.stopScan();
      await scanSubscription?.cancel();

      scanSubscription = FlutterBluePlus.scanResults.listen((results) async {
        if (_isConnecting || isConnected) return;
        for (final r in results) {
          final serviceUuids = r.advertisementData.serviceUuids
              .map((u) => u.toString().toLowerCase())
              .toList();

          final hasJbd = serviceUuids.any((u) => u.contains('ff00'));
          final hasJk = serviceUuids.any((u) => u.contains('ffe0'));
          final name = r.device.platformName;

          if (hasJbd ||
              hasJk ||
              name.contains('5733') ||
              name.toUpperCase().contains('JK')) {
            if (mounted) {
              setState(() {
                _isConnecting = true;
                isScanning = true;
                detectedBmsType = 'Bağlanıyor...';
              });
            } else {
              _isConnecting = true;
            }
            await scanSubscription?.cancel();
            await FlutterBluePlus.stopScan();
            await _connectToDevice(r.device, hasJk);
            break;
          }
        }
      });

      await FlutterBluePlus.startScan(timeout: const Duration(seconds: 8));
    } catch (e) {
      if (mounted) {
        setState(() {
          isScanning = false;
          _isConnecting = false;
          detectedBmsType = 'Bağlantı Hatası';
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Tarama hatası: $e')),
        );
      }
    }
  }

  Future<void> _connectToDevice(BluetoothDevice device, bool hintJk) async {
    if (mounted) {
      setState(() {
        _isConnecting = true;
        isScanning = true;
        detectedBmsType = 'Bağlanıyor...';
      });
    } else {
      _isConnecting = true;
    }

    try {
      await device.connect(license: License.free);

      connStateSubscription?.cancel();
      connStateSubscription = device.connectionState.listen((state) {
        if (state == BluetoothConnectionState.disconnected) {
          _clearTelemetryOnDisconnect();
        }
      });

      final services = await device.discoverServices();
      BluetoothCharacteristic? foundNotify;
      BluetoothCharacteristic? foundWrite;
      bool detectedJk = hintJk;

      for (final s in services) {
        final suuid = s.uuid.toString().toLowerCase();
        if (suuid.contains('ff00') || suuid.contains('ffe0')) {
          detectedJk = suuid.contains('ffe0');
          for (final c in s.characteristics) {
            final props = c.properties;
            final cuuid = c.uuid.toString().toLowerCase();

            if (foundNotify == null && (props.notify || props.indicate)) {
              foundNotify = c;
            }
            if (foundWrite == null &&
                (props.write || props.writeWithoutResponse)) {
              foundWrite = c;
            }

            // Eğer özellikler boş gelirse eski UUID eşleşmesine düş
            if (foundNotify == null &&
                (cuuid.contains('ff01') || cuuid.contains('ffe1'))) {
              foundNotify = c;
            }
            if (foundWrite == null &&
                (cuuid.contains('ff02') || cuuid.contains('ffe1'))) {
              foundWrite = c;
            }
          }
        }
      }

      if (foundNotify != null) {
        notifySubscription?.cancel();
        notifySubscription = foundNotify.onValueReceived.listen((data) {
          if (detectedJk) {
            _handleJkData(data);
          } else {
            _handleJbdData(data);
          }
        });
        // iOS'ta apple-code: 10 hatası bağlantıyı koparmasın
        try {
          if (foundNotify.properties.notify ||
              foundNotify.properties.indicate) {
            await foundNotify.setNotifyValue(true);
          }
        } catch (e) {
          debugPrint('setNotifyValue uyarısı (göz ardı edildi): $e');
        }
      }

      if (!mounted) return;
      final rawName =
          device.platformName.isNotEmpty ? device.platformName : '0000';
      final digits = rawName.replaceAll(RegExp(r'[^0-9]'), '');
      final code = digits.length >= 4
          ? digits.substring(digits.length - 4)
          : (digits.isNotEmpty ? digits : rawName.toUpperCase());

      setState(() {
        connectedDevice = device;
        isConnected = true;
        isScanning = false;
        _isConnecting = false;
        isJkBms = detectedJk;
        notifyChar = foundNotify;
        writeChar = foundWrite;
        connectedDeviceName = 'AGLSmartBattPack-$code';
        detectedBmsType = detectedJk ? 'JK BMS' : 'AGL Smart BMS';
      });

      // XR/JBD için 2 saniyede bir canlı veri sorgusu gönder
      pollTimer?.cancel();
      if (!detectedJk && foundWrite != null) {
        _requestJbdBasicInfo();
        pollTimer = Timer.periodic(const Duration(seconds: 2), (_) {
          _requestJbdBasicInfo();
        });
      }
    } catch (e) {
      _isConnecting = false;
      if (mounted) {
        setState(() {
          isScanning = false;
          detectedBmsType = 'Bağlantı Hatası';
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Bağlantı hatası: $e')),
        );
      }
    }
  }

  // JBD/XR: Temel bilgi sorgulama komutu (DD A5 03 00 FF FD 77)
  Future<void> _requestJbdBasicInfo() async {
    if (writeChar == null || !isConnected) return;
    try {
      await writeChar!.write(
        const [0xDD, 0xA5, 0x03, 0x00, 0xFF, 0xFD, 0x77],
        withoutResponse: true,
      );
    } catch (_) {}
  }

  // JBD/XR: FF01 üzerinden gelen baytları birleştir ve çöz
  void _handleJbdData(List<int> chunk) {
    if (chunk.isEmpty) return;
    if (chunk.first == 0xDD) {
      _rxBuffer.clear();
    }
    _rxBuffer.addAll(chunk);

    if (_rxBuffer.length >= 29 && _rxBuffer.first == 0xDD && _rxBuffer.last == 0x77) {
      final bytes = Uint8List.fromList(_rxBuffer);
      final bd = ByteData.sublistView(bytes);

      // Register 0x03 (Basic Info)
      if (bytes[1] == 0x03 && bytes[2] == 0x00) {
        final rawVoltage = bd.getUint16(4, Endian.big); // 10mV biriminde
        final rawCurrent = bd.getInt16(6, Endian.big); // 10mA biriminde (işaretli)
        final rawCycles = bd.getUint16(12, Endian.big); // Döngü sayısı
        final rawSoc = bytes[23];
        final mosByte = bytes[24];
        final ntcCount = bytes[26];

        double tCell = cellTempC;
        double tBox = boxTempC;

        // Temp. sensor 1 -> bytes 27-28 (boş/0°C olduğu için atlanıyor)
        // Temp. sensor 2 -> bytes 29-30 (Hücre Sıcaklığı)
        if (ntcCount >= 2 && bytes.length > 30) {
          tCell = (bd.getUint16(29, Endian.big) - 2731) / 10.0;
        }
        // Temp. sensor 3 -> bytes 31-32 (Genel Sıcaklık)
        if (ntcCount >= 3 && bytes.length > 32) {
          tBox = (bd.getUint16(31, Endian.big) - 2731) / 10.0;
        }

        final v = rawVoltage / 100.0;
        final a = rawCurrent / 100.0;
        final dischargeOn = (mosByte & 0x02) != 0; // Bit 1: Discharge MOS
        final chargeOn = (mosByte & 0x01) != 0; // Bit 0: Charge MOS

        // Batarya sağlığını (SOH) döngü sayısına bağla (500 döngü ≈ %80)
        final calculatedSoh =
            (100 - (rawCycles / 500.0 * 20.0)).round().clamp(0, 100);

        // Şarj akımı varsa (a > 0.2A) ve MOSFET'lerden biri kapalıysa ikisini de aç
        if (a > 0.2 && (!dischargeOn || !chargeOn)) {
          _togglePower(true);
        }

        if (mounted) {
          setState(() {
            voltageV = v;
            currentA = a;
            powerW = v * a; // İşaretli güç (+ şarj / - deşarj)
            soc = rawSoc.clamp(0, 100);
            cycleCount = rawCycles;
            soh = calculatedSoh;
            cellTempC = tCell;
            boxTempC = tBox;
            powerOutputEnabled = dischargeOn && chargeOn;
          });
        }
      }
      _rxBuffer.clear();
    }
  }

  // JK-BD4A8S6P (FFE0/FFE1) gelen veri iskeleti
  void _handleJkData(List<int> chunk) {
    // JK-BD4A8S6P (4E 57 ... veya AA 55 90 EB) geldiğinde eklenecek
    debugPrint('JK RX (${chunk.length} bayt)');
  }

  // Güç Giriş / Çıkış (Charge + Discharge MOS) Aç / Kapat
  Future<void> _togglePower(bool value) async {
    if (!isConnected) return; // Bağlantı yoksa işlem yapma

    setState(() {
      powerOutputEnabled = value;
    });

    if (!isJkBms && writeChar != null) {
      // JBD/XR MOS Kontrol: 0x00 ikisi açık, 0x03 ikisi kapalı (giriş + çıkış)
      final mosValue = value ? 0x00 : 0x03;
      final checksum = (0x10000 - (0xE1 + 0x02 + 0x00 + mosValue)) & 0xFFFF;
      final cmd = [
        0xDD, 0x5A, 0xE1, 0x02, 0x00, mosValue,
        (checksum >> 8) & 0xFF, checksum & 0xFF, 0x77,
      ];
      try {
        await writeChar!.write(cmd, withoutResponse: true);
      } catch (_) {}
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool busy = isScanning || _isConnecting;

    return Scaffold(
      backgroundColor: const Color(0xFF0B1220),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F172A),
        title: const Row(
          children: [
            AglDefenseLogo(size: 38),
            SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'AGL SAVUNMA',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    letterSpacing: 1.5,
                  ),
                ),
                Text(
                  'BATARYA SİSTEMLERİ',
                  style: TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF38BDF8),
                    letterSpacing: 1,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          TextButton.icon(
            onPressed: busy ? null : _scanAndConnect,
            icon: busy
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Icon(
                    isConnected
                        ? Icons.bluetooth_connected
                        : Icons.bluetooth_searching,
                    color: isConnected
                        ? Colors.greenAccent
                        : const Color(0xFF38BDF8),
                  ),
            label: Text(
              isConnected ? 'Bağlı' : (busy ? 'Arıyor...' : 'Bağlan'),
              style: TextStyle(
                color: isConnected ? Colors.greenAccent : Colors.white,
              ),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: const Color(0xFF1E293B),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isConnected
                      ? Colors.greenAccent.withValues(alpha: 0.5)
                      : Colors.white12,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Text(
                      'Cihaz: $connectedDeviceName',
                      style: const TextStyle(color: Colors.white70, fontSize: 13),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    detectedBmsType,
                    style: const TextStyle(
                      color: Color(0xFF38BDF8),
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 24),
              decoration: BoxDecoration(
                color: const Color(0xFF1E293B),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  SizedBox(
                    width: 165,
                    height: 165,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        CircularProgressIndicator(
                          value: soc / 100.0,
                          strokeWidth: 14,
                          backgroundColor: Colors.white10,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            soc > 20
                                ? const Color(0xFF38BDF8)
                                : Colors.redAccent,
                          ),
                        ),
                        Center(
                          child: Text(
                            '%$soc',
                            style: const TextStyle(
                              fontSize: 42,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: 1.45,
              children: [
                _metricCard(
                  title: 'Güç',
                  value: '${powerW.toStringAsFixed(1)} W',
                  icon: Icons.bolt_rounded,
                  color: Colors.amberAccent,
                ),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      showCycleCount = !showCycleCount;
                    });
                  },
                  child: _metricCard(
                    title: showCycleCount ? 'Döngü Sayısı' : 'Batarya Sağlığı',
                    value: showCycleCount ? '$cycleCount' : '%$soh',
                    icon: showCycleCount
                        ? Icons.loop_rounded
                        : Icons.favorite_rounded,
                    color: showCycleCount
                        ? const Color(0xFF38BDF8)
                        : Colors.greenAccent,
                  ),
                ),
                _metricCard(
                  title: 'Hücre Sıcaklığı',
                  value: '${cellTempC.toStringAsFixed(1)} °C',
                  icon: Icons.thermostat_rounded,
                  color: const Color(0xFF38BDF8),
                ),
                _metricCard(
                  title: 'Genel Sıcaklık',
                  value: '${boxTempC.toStringAsFixed(1)} °C',
                  icon: Icons.device_thermostat_rounded,
                  color: Colors.orangeAccent,
                ),
              ],
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
              decoration: BoxDecoration(
                color: const Color(0xFF1E293B),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: !isConnected
                      ? Colors.white12
                      : (powerOutputEnabled
                          ? Colors.greenAccent.withValues(alpha: 0.4)
                          : Colors.redAccent.withValues(alpha: 0.4)),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.power_settings_new_rounded,
                        color: !isConnected
                            ? Colors.white38
                            : (powerOutputEnabled
                                ? Colors.greenAccent
                                : Colors.redAccent),
                        size: 28,
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Güç Giriş / Çıkış',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: isConnected ? Colors.white : Colors.white54,
                            ),
                          ),
                          Text(
                            !isConnected
                                ? 'Bağlantı Yok'
                                : (powerOutputEnabled ? 'Açık' : 'Kapalı'),
                            style: TextStyle(
                              fontSize: 13,
                              color: !isConnected
                                  ? Colors.white38
                                  : (powerOutputEnabled
                                      ? Colors.greenAccent
                                      : Colors.redAccent),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Switch(
                    value: isConnected ? powerOutputEnabled : false,
                    activeColor: Colors.greenAccent,
                    onChanged: isConnected ? _togglePower : null,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'AGL Savunma • $appVersion',
              style: TextStyle(
                color: Colors.white38,
                fontSize: 11,
                letterSpacing: 1,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _metricCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 22),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(color: Colors.white70, fontSize: 12),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}