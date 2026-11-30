import 'package:flutter/material.dart';
import 'core/widgets/rpp_flag_background.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const RppKamalbazarApp());
}

class RppKamalbazarApp extends StatelessWidget {
  const RppKamalbazarApp({super.key});

  static const Color primaryRed = Color(0xFFD32F2F);
  static const Color primaryNavy = Color(0xFF0D47A1);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'राप्रपा कमलबजार-६ प्रवास सम्पर्क समिति',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryNavy,
          primary: primaryNavy,
          secondary: primaryRed,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: primaryNavy,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      ),
      home: const RppWelcomeHomeScreen(),
    );
  }
}

class RppWelcomeHomeScreen extends StatelessWidget {
  const RppWelcomeHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('राप्रपा कमलबजार-६'),
      ),
      body: RppFlagBackground(
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // पार्टी अभिवादन ब्याच
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: RppKamalbazarApp.primaryRed,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: const Text(
                      'जय राष्ट्रवाद ! 🇳🇵',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // मुख्य समिति कार्ड
                  Card(
                    elevation: 3,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                      side: const BorderSide(
                        color: RppKamalbazarApp.primaryNavy,
                        width: 1.5,
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        children: [
                          Text(
                            'राष्ट्रिय प्रजातन्त्र पार्टी (राप्रपा)',
                            textAlign: TextAlign.center,
                            style: Theme.of(context)
                                .textTheme
                                .headlineSmall
                                ?.copyWith(
                                  color: RppKamalbazarApp.primaryNavy,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'कमलबजार नगरपालिका वडा नं. ६ प्रवास सम्पर्क समिति',
                            textAlign: TextAlign.center,
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                  color: RppKamalbazarApp.primaryRed,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                          const Divider(height: 28, thickness: 1),
                          const Text(
                            'देश तथा विदेशमा रहनुभएका सम्पूर्ण राष्ट्रवादी सदस्यहरूबीच निरन्तर सम्पर्क, डिजिटल सदस्यता परिचयपत्र, पारदर्शी मासिक योगदान र मानवीय सहायताको आधिकारिक डिजिटल मञ्च।',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 14.5,
                              height: 1.5,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
