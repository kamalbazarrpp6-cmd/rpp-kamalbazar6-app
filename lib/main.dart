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
      title: 'राप्रपा कमलबजार-६',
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
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // जय राष्ट्रवाद ब्याज
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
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

                  // मुख्य परिचय कार्ड (तपाईंको नमुना डिजाइन अनुसार)
                  Card(
                    elevation: 3,
                    color: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                      side: const BorderSide(
                        color: RppKamalbazarApp.primaryNavy,
                        width: 1.8,
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14.0,
                        vertical: 18.0,
                      ),
                      child: Column(
                        children: [
                          // बायाँ झण्डा + बीचमा पार्टीको नाम + दायाँ हलो चिन्ह
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              // बायाँपट्टि राप्रपाको झण्डा
                              Image.asset(
                                'assets/images/rpp_flag.png',
                                width: 62,
                                height: 42,
                                fit: BoxFit.contain,
                              ),
                              const SizedBox(width: 8),

                              // बीचमा पार्टीको नाम
                              const Expanded(
                                child: Text(
                                  'राष्ट्रिय प्रजातन्त्र पार्टी (राप्रपा)',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: RppKamalbazarApp.primaryNavy,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16.5,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),

                              // दायाँपट्टि चुनाव चिन्ह हलो
                              Image.asset(
                                'assets/images/rpp_halo.png.jpg',
                                width: 46,
                                height: 46,
                                fit: BoxFit.contain,
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),

                          // समितिको नाम
                          Text(
                            'कमलबजार नगरपालिका वडा नं. ६ प्रवास सम्पर्क समिति',
                            textAlign: TextAlign.center,
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                  color: RppKamalbazarApp.primaryRed,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                          const Divider(height: 24, thickness: 1),

                          // परिचय विवरण
                          const Text(
                            'देश तथा विदेशमा रहनुभएका सम्पूर्ण राष्ट्रवादी सदस्यहरूबीच निरन्तर सम्पर्क, डिजिटल सदस्यता परिचयपत्र, पारदर्शी मासिक योगदान र मानवीय सहायताको आधिकारिक डिजिटल मञ्च।',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 15,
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
