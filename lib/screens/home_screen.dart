import 'package:flutter/material.dart';
import 'custom_broadcast_input_screen.dart';
import 'battery_receiver_screen.dart';
import 'image_scale_screen.dart';
import 'video_screen.dart';
import 'audio_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Navigation State: 'broadcast', 'image', 'video', 'audio'
  String _currentScreen = 'broadcast';

  // Dropdown selection state
  String _selectedBroadcastType = 'Custom broadcast receiver';

  final List<String> _broadcastOptions = [
    'Custom broadcast receiver',
    'System battery notification receiver',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu, color: Color(0xFF212121), size: 28),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        title: const Text(
          'App',
          style: TextStyle(
            color: Color(0xFF212121),
            fontSize: 24,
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
      drawer: _buildDrawer(),
      body: _buildBody(),
    );
  }

  Widget _buildDrawer() {
    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.78,
      child: Drawer(
        elevation: 16,
        backgroundColor: Colors.white,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(24),
            bottomRight: Radius.circular(24),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Drawer Header with nice margin
            Container(
              padding: const EdgeInsets.only(top: 60, left: 24, bottom: 20),
              child: const Text(
                'Navigation',
                style: TextStyle(
                  color: Color(0xFF212121),
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const Divider(color: Color(0xFFE0E0E0), height: 1),
            const SizedBox(height: 16),
            _buildDrawerItem(
              title: 'Broadcast Receiver',
              isSelected: _currentScreen == 'broadcast',
              onTap: () {
                setState(() {
                  _currentScreen = 'broadcast';
                });
                Navigator.pop(context);
              },
            ),
            _buildDrawerItem(
              title: 'Image Scale',
              isSelected: _currentScreen == 'image',
              onTap: () {
                setState(() {
                  _currentScreen = 'image';
                });
                Navigator.pop(context);
              },
            ),
            _buildDrawerItem(
              title: 'Video',
              isSelected: _currentScreen == 'video',
              onTap: () {
                setState(() {
                  _currentScreen = 'video';
                });
                Navigator.pop(context);
              },
            ),
            _buildDrawerItem(
              title: 'Audio',
              isSelected: _currentScreen == 'audio',
              onTap: () {
                setState(() {
                  _currentScreen = 'audio';
                });
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerItem({
    required String title,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: ListTile(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        tileColor: isSelected ? const Color(0xFFE8EAF6) : Colors.transparent,
        title: Text(
          title,
          style: TextStyle(
            color: isSelected ? const Color(0xFF5C6BC0) : const Color(0xFF212121),
            fontSize: 16,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            fontFamily: 'sans-serif',
          ),
        ),
        onTap: onTap,
      ),
    );
  }

  Widget _buildBody() {
    switch (_currentScreen) {
      case 'broadcast':
        return _buildBroadcastReceiverTab();
      case 'image':
        return const ImageScaleScreen();
      case 'video':
        return const VideoScreen();
      case 'audio':
        return const AudioScreen();
      default:
        return _buildBroadcastReceiverTab();
    }
  }

  Widget _buildBroadcastReceiverTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Top section with selections
        Container(
          color: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
          child: Column(
            children: [
              const Text(
                'Select a broadcast type',
                style: TextStyle(
                  color: Color(0xFF666666),
                  fontSize: 14,
                  fontFamily: 'sans-serif',
                ),
              ),
              const SizedBox(height: 12),
              // Dropdown
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: _selectedBroadcastType,
                    isExpanded: true,
                    icon: const Icon(Icons.arrow_drop_down, color: Color(0xFF212121)),
                    style: const TextStyle(
                      color: Color(0xFF212121),
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      fontFamily: 'sans-serif',
                    ),
                    items: _broadcastOptions.map((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    }).toList(),
                    onChanged: (newValue) {
                      if (newValue != null) {
                        setState(() {
                          _selectedBroadcastType = newValue;
                        });
                      }
                    },
                  ),
                ),
              ),
              const SizedBox(height: 20),
              // Proceed Action Button - Stadium shaped
              ElevatedButton(
                onPressed: _handleProceed,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: const Color(0xFF5C6BC0), // Muted purple/blue color
                  elevation: 2,
                  shadowColor: Colors.black.withValues(alpha: 0.2),
                  shape: const StadiumBorder(),
                  side: BorderSide(color: Colors.grey.shade300, width: 1),
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                ),
                child: const Text(
                  'Proceed',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'sans-serif',
                  ),
                ),
              ),
            ],
          ),
        ),
        // Thin divider between top and main body canvas
        Container(
          color: Colors.grey.withValues(alpha: 0.3),
          height: 1.0,
        ),
        // Bottom half canvas
        Expanded(
          child: Container(
            color: Colors.white,
            child: Center(
              child: Text(
                'Empty Canvas',
                style: TextStyle(
                  color: Color(0xFFBDBDBD),
                  fontSize: 16,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  void _handleProceed() {
    if (_selectedBroadcastType == 'Custom broadcast receiver') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const CustomBroadcastInputScreen(),
        ),
      );
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const BatteryReceiverScreen(),
        ),
      );
    }
  }
}
