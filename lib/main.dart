
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const BrainBuddyApp());
}

class BrainBuddyApp extends StatelessWidget {
  const BrainBuddyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Brain Buddy',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF7F5EF),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF405C4A),
          brightness: Brightness.light,
        ),
        fontFamily: 'Arial',
      ),
      home: const DashboardScreen(),
    );
  }
}

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  static const Color darkGreen = Color(0xFF315B42);
  static const Color sage = Color(0xFFDCE8DF);
  static const Color ivory = Color(0xFFF7F5EF);
  static const Color darkText = Color(0xFF303832);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 15),

              // Header
              const Text(
                'Hello!',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: darkText,
                ),
              ),

              const SizedBox(height: 6),

              const Text(
                'Welcome to the Brain Buddy dashboard.',
                style: TextStyle(
                  fontSize: 15,
                  color: Color(0xFF625F56),
                ),
              ),

              const SizedBox(height: 28),

              // Device connection card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: sage,
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(
                          Icons.bluetooth_connected,
                          color: darkGreen,
                          size: 27,
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Device Connection',
                            style: TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.bold,
                              color: darkText,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 18),

                    const Row(
                      children: [
                        Icon(
                          Icons.check_circle,
                          color: darkGreen,
                          size: 25,
                        ),
                        SizedBox(width: 10),
                        Text(
                          'Demo connection status',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: darkGreen,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 8),

                    const Text(
                      'Your wearable connection will appear here.',
                      style: TextStyle(
                        fontSize: 14,
                        color: darkText,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 22),

              // Monitoring card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(22),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Monitoring Overview',
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                        color: darkText,
                      ),
                    ),

                    SizedBox(height: 18),

                    Row(
                      children: [
                        Icon(
                          Icons.favorite,
                          color: darkGreen,
                          size: 30,
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Monitoring setup',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: darkText,
                                ),
                              ),
                              Text(
                                'Waiting for wearable integration',
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Color(0xFF625F56),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 22),

              // Information cards
              const Text(
                'Device Information',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  color: darkText,
                ),
              ),

              const SizedBox(height: 14),

              Row(
                children: [
                  Expanded(
                    child: _infoCard(
                      icon: Icons.battery_5_bar,
                      title: 'Battery',
                      value: 'Not connected',
                      background: const Color(0xFFE4EAF0),
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: _infoCard(
                      icon: Icons.notifications_none,
                      title: 'Alerts',
                      value: 'No data yet',
                      background: const Color(0xFFF3E5D8),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              // Accessibility note
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(17),
                decoration: BoxDecoration(
                  color: const Color(0xFFE4EAF0),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.info_outline,
                      color: Color(0xFF294B68),
                      size: 25,
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Brain Buddy will clearly communicate '
                        'device status and important alerts '
                        'using text and icons.',
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xFF294B68),
                          height: 1.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              const Center(
                child: Text(
                  'Brain Buddy',
                  style: TextStyle(
                    fontSize: 13,
                    color: Color(0xFF625F56),
                  ),
                ),
              ),

              const SizedBox(height: 15),
            ],
          ),
        ),
      ),
    );
  }

  static Widget _infoCard({
    required IconData icon,
    required String title,
    required String value,
    required Color background,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: darkGreen, size: 27),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: darkText,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(
              fontSize: 13,
              color: darkText,
            ),
          ),
        ],
      ),
    );
  }
}
