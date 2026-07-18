import 'package:flutter/material.dart';
import '../services/broadcast_service.dart';

class CustomBroadcastReceiverScreen extends StatefulWidget {
  final String messageToSend;

  const CustomBroadcastReceiverScreen({
    super.key,
    required this.messageToSend,
  });

  @override
  State<CustomBroadcastReceiverScreen> createState() => _CustomBroadcastReceiverScreenState();
}

class _CustomBroadcastReceiverScreenState extends State<CustomBroadcastReceiverScreen> {
  String? _receivedMessage;
  bool _isListening = false;

  @override
  void initState() {
    super.initState();
    // Initialize platform channel listeners
    BroadcastService.initialize();
    _startListening();
  }

  void _startListening() {
    setState(() {
      _isListening = true;
    });

    BroadcastService.onCustomBroadcastReceived = (message) {
      if (mounted) {
        setState(() {
          _receivedMessage = message;
        });
        
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Broadcast Receiver: Captured message '$message'"),
            backgroundColor: const Color(0xFF5C6BC0),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    };
  }

  @override
  void dispose() {
    // Clear callback to avoid leaks
    BroadcastService.onCustomBroadcastReceived = null;
    super.dispose();
  }

  Future<void> _triggerBroadcast() async {
    setState(() {
      _receivedMessage = null;
    });

    await Future.delayed(const Duration(milliseconds: 300));
    await BroadcastService.sendCustomBroadcast(widget.messageToSend);
  }

  @override
  Widget build(BuildContext context) {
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
          'Broadcast Receiver',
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
            // Info Card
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
                        Icon(Icons.settings_suggest, color: Color(0xFF5C6BC0)),
                        SizedBox(width: 10),
                        Text(
                          'Receiver Status',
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
                          decoration: BoxDecoration(
                            color: _isListening ? Colors.green : Colors.grey,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          _isListening
                              ? 'Active (Registered receiver for com.example.assignment2.CUSTOM_BROADCAST)'
                              : 'Inactive',
                          style: const TextStyle(
                            color: Color(0xFF666666),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Prepared Message to Broadcast:',
                      style: TextStyle(
                        color: Color(0xFF666666),
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '"${widget.messageToSend}"',
                      style: const TextStyle(
                        color: Color(0xFF212121),
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),
            // Receiver Canvas Display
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
                      const Icon(
                        Icons.settings_remote,
                        size: 64,
                        color: Color(0xFFE0E0E0),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        _receivedMessage == null
                            ? 'Waiting for broadcast intent...'
                            : 'Broadcast Received!',
                        style: TextStyle(
                          color: _receivedMessage == null
                              ? const Color(0xFF9E9E9E)
                              : Colors.green.shade700,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      if (_receivedMessage != null)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                          decoration: BoxDecoration(
                            color: Colors.green.shade50,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.green.shade200),
                          ),
                          child: Text(
                            _receivedMessage!,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Color(0xFF1B5E20),
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'monospace',
                            ),
                          ),
                        )
                      else
                        const Text(
                          'Press the button below to send the native broadcast intent from Kotlin, which will be intercepted by the registered receiver.',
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
            const SizedBox(height: 24),
            // Send Broadcast Intent Button
            Center(
              child: ElevatedButton.icon(
                onPressed: _triggerBroadcast,
                icon: const Icon(Icons.send_rounded, size: 18),
                label: const Text('Send Broadcast Intent'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: const Color(0xFF5C6BC0),
                  elevation: 2,
                  shadowColor: Colors.black.withValues(alpha: 0.2),
                  shape: const StadiumBorder(),
                  side: BorderSide(color: Colors.grey.shade300, width: 1),
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
