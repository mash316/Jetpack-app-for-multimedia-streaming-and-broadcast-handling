import 'package:flutter/material.dart';
import '../services/broadcast_service.dart';

class BatteryReceiverScreen extends StatefulWidget {
  const BatteryReceiverScreen({super.key});

  @override
  State<BatteryReceiverScreen> createState() => _BatteryReceiverScreenState();
}

class _BatteryReceiverScreenState extends State<BatteryReceiverScreen> {
  int _batteryPercentage = -1; // -1 means loading/unknown

  @override
  void initState() {
    super.initState();
    BroadcastService.initialize();
    _registerReceiver();
  }

  Future<void> _registerReceiver() async {

    BroadcastService.onBatteryChanged = (percentage) {
      if (mounted) {
        setState(() {
          _batteryPercentage = percentage;
        });
      }
    };

    await BroadcastService.registerBatteryReceiver();
  }

  Future<void> _unregisterReceiver() async {
    await BroadcastService.unregisterBatteryReceiver();
  }

  @override
  void dispose() {
    // Crucial: Unregister native broadcast receiver when activity is destroyed
    _unregisterReceiver();
    BroadcastService.onBatteryChanged = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Determine color based on battery level
    Color batteryColor = Colors.green;
    if (_batteryPercentage >= 0 && _batteryPercentage <= 15) {
      batteryColor = Colors.red;
    } else if (_batteryPercentage > 15 && _batteryPercentage <= 50) {
      batteryColor = Colors.orange;
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF212121)),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Battery Broadcast',
          style: TextStyle(
            color: Color(0xFF212121),
            fontSize: 20,
            fontWeight: FontWeight.bold,
            fontFamily: 'sans-serif',
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1.0),
          child: Container(
            color: Colors.grey.withValues(alpha: 0.3),
            height: 1.0,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 20),
            // Status Card
            Card(
              color: Colors.white,
              elevation: 2,
              shadowColor: Colors.black.withValues(alpha: 0.1),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(color: Colors.grey.shade200),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.battery_charging_full, color: Color(0xFF5C6BC0)),
                        SizedBox(width: 10),
                        Text(
                          'System Broadcast Status',
                          style: TextStyle(
                            color: Color(0xFF212121),
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Container(
                          width: 10,
                          height: 10,
                          decoration: const BoxDecoration(
                            color: Colors.green,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Expanded(
                          child: Text(
                            'Listening to android.intent.action.BATTERY_CHANGED',
                            style: TextStyle(
                              color: Color(0xFF666666),
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 40),
            // Visual Battery Indicator Canvas
            Expanded(
              child: Card(
                color: Colors.white,
                elevation: 1,
                shadowColor: Colors.black.withValues(alpha: 0.05),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(color: Colors.grey.shade100),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Battery graphic container
                      Container(
                        width: 100,
                        height: 180,
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          border: Border.all(color: const Color(0xFF212121), width: 4),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Stack(
                          alignment: Alignment.bottomCenter,
                          children: [
                            // Custom level filling
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 500),
                              width: double.infinity,
                              height: _batteryPercentage >= 0
                                  ? (160 * (_batteryPercentage / 100))
                                  : 0,
                              decoration: BoxDecoration(
                                color: batteryColor,
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            // Inside text percentage
                            Center(
                              child: Text(
                                _batteryPercentage >= 0 ? '$_batteryPercentage%' : 'Reading...',
                                style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF212121),
                                  shadows: [
                                    Shadow(
                                      color: Colors.white,
                                      blurRadius: 4,
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      // Small battery nipple at the top
                      Container(
                        width: 30,
                        height: 10,
                        decoration: const BoxDecoration(
                          color: Color(0xFF212121),
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(4),
                            topRight: Radius.circular(4),
                          ),
                        ),
                      ),
                      const SizedBox(height: 32),
                      const Text(
                        'Live Battery Percentage',
                        style: TextStyle(
                          color: Color(0xFF212121),
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'This value is broadcasted by the Android OS whenever the battery status changes and captured dynamically in real-time.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Color(0xFF757575),
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
