import 'package:flutter/material.dart';
import 'core/widgets/rpp_flag_background.dart';
import 'features/community/community_forum_screen.dart';
import 'features/virtual_meeting_screen.dart';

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

class _MenuItem {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final String clause;
  final String detail;
  final String routeType;

  const _MenuItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.clause,
    required this.detail,
    this.routeType = 'detail',
  });
}

class RppWelcomeHomeScreen extends StatelessWidget {
  const RppWelcomeHomeScreen({super.key});

  static const List<_MenuItem> _menuItems = [
    _MenuItem(
      title: 'समुदाय मञ्च (पोस्ट)',
      subtitle: 'विचार, तस्बिर र ५ मिनेटसम्मको भिडियो',
      icon: Icons.dynamic_feed_rounded,
      color: RppKamalbazarApp.primaryRed,
      clause: 'सदस्य संवाद तथा सिर्जना मञ्च',
      detail: '',
      routeType: 'forum',
    ),
    _MenuItem(
      title: 'सदस्यता र परिचयपत्र',
      subtitle: 'समितिको संरचना तथा डिजिटल परिचयपत्र',
      icon: Icons.badge_rounded,
      color: RppKamalbazarApp.primaryNavy,
      clause: 'विधानको धारा ६, ७, ८ बमोजिम',
      detail:
          'कमल बजार नगरपालिका वडा नं. ६ प्रवास सम्पर्क समितिका पदाधिकारी (अध्यक्ष, उपाध्यक्ष, सचिव, कोषाध्यक्ष आदि) र साधारण सदस्यहरूको डिजिटल प्रोफाइल, ३ वर्षे कार्यकाल व्यवस्थापन तथा आधिकारिक डिजिटल सदस्यता परिचयपत्र प्रणाली।',
    ),
    _MenuItem(
      title: '२४x७ भर्चुअल बैठक',
      subtitle: 'अडियो/भिडियो कल तथा निर्णय अभिलेख',
      icon: Icons.video_call_rounded,
      color: RppKamalbazarApp.primaryRed,
      clause: 'विधानको धारा ५, २२ बमोजिम',
      detail: '',
      routeType: 'meeting',
    ),
    _MenuItem(
      title: 'मासिक योगदान र लेखा',
      subtitle: 'मासिक भा.रु. २०० र पारदर्शी हिसाब',
      icon: Icons.account_balance_wallet_rounded,
      color: RppKamalbazarApp.primaryNavy,
      clause: 'विधानको धारा १०, २४ बमोजिम',
      detail:
          'प्रत्येक सदस्यको मासिक भारु २०० (INR 200) योगदानको डिजिटल रेकर्ड, रसिद अपलोड तथा सार्वजनिक आय-व्ययको पारदर्शी लेखा विवरण।',
    ),
    _MenuItem(
      title: 'आपतकालीन सहायता',
      subtitle: 'तत्काल स्वास्थ्य र विपद् उद्धार अनुरोध',
      icon: Icons.emergency_rounded,
      color: RppKamalbazarApp.primaryRed,
      clause: 'विधानको धारा १६, २३ बमोजिम',
      detail:
          'प्रवासमा वा गाउँमा आइपर्ने गम्भीर स्वास्थ्य समस्या, दुर्घटना र विपद्मा तुरुन्त सहायता निवेदन (SOS/Emergency Request) र समन्वय प्रणाली।',
    ),
    _MenuItem(
      title: 'स्थानीय उत्पादन प्रवर्द्धन',
      subtitle: 'कमलबजार-६ को कृषि तथा हस्तकला बजार',
      icon: Icons.storefront_rounded,
      color: RppKamalbazarApp.primaryNavy,
      clause: 'विधानको धारा १७ बमोजिम',
      detail:
          'कमल बजार नगरपालिका वडा नं. ६ का स्थानीय कृषि, पशुपालन तथा हस्तकला उत्पादनहरूको प्रवर्द्धन र डिजिटल बजार समन्वय।',
    ),
    _MenuItem(
      title: 'रोजगारी र उद्यमशीलता',
      subtitle: 'प्रवासमा रोजगारी र सीपमूलक परामर्श',
      icon: Icons.work_rounded,
      color: RppKamalbazarApp.primaryRed,
      clause: 'विधानको धारा ९, १६ बमोजिम',
      detail:
          'प्रवासमा रहेका राष्ट्रवादी सदस्यहरूका लागि रोजगारीका अवसर, सूचना आदानप्रदान तथा सीपमूलक उद्यमशीलता परामर्श।',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('राप्रपा कमलबजार-६')),
      body: RppFlagBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 24, vertical: 8),
                    decoration: BoxDecoration(
                      color: RppKamalbazarApp.primaryRed,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: const Text(
                      'जय राष्ट्रवाद ! 🇳🇵',
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Card(
                  elevation: 3,
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: const BorderSide(
                        color: RppKamalbazarApp.primaryNavy, width: 1.8),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14.0, vertical: 16.0),
                    child: Column(
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Image.asset('assets/images/rpp_flag.png',
                                width: 62, height: 42, fit: BoxFit.contain),
                            const SizedBox(width: 8),
                            const Expanded(
                              child: Text(
                                'राष्ट्रिय प्रजातन्त्र पार्टी (राप्रपा)',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    color: RppKamalbazarApp.primaryNavy,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16.5),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Image.asset('assets/images/rpp_halo.png.jpg',
                                width: 46, height: 46, fit: BoxFit.contain),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'कमलबजार नगरपालिका वडा नं. ६ प्रवास सम्पर्क समिति',
                          textAlign: TextAlign.center,
                          style: Theme.of(context)
                              .textTheme
                              .titleMedium
                              ?.copyWith(
                                  color: RppKamalbazarApp.primaryRed,
                                  fontWeight: FontWeight.bold),
                        ),
                        const Divider(height: 20, thickness: 1),
                        const Text(
                          'देश तथा विदेशमा रहनुभएका सम्पूर्ण राष्ट्रवादी सदस्यहरूबीच निरन्तर सम्पर्क, डिजिटल सदस्यता परिचयपत्र, पारदर्शी मासिक योगदान र मानवीय सहायताको आधिकारिक डिजिटल मञ्च।',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              fontSize: 14.5,
                              height: 1.45,
                              color: Colors.black87),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4.0),
                  child: Text(
                    'समितिका मुख्य सेवा तथा खण्डहरू',
                    style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: RppKamalbazarApp.primaryNavy),
                  ),
                ),
                const SizedBox(height: 10),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _menuItems.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.96,
                  ),
                  itemBuilder: (context, index) {
                    final item = _menuItems[index];
                    return InkWell(
                      borderRadius: BorderRadius.circular(14),
                      onTap: () {
                        if (item.routeType == 'forum') {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) =>
                                      const CommunityForumScreen()));
                        } else if (item.routeType == 'meeting') {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) =>
                                      const VirtualMeetingScreen()));
                        } else {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => FeatureDetailScreen(
                                      title: item.title,
                                      clause: item.clause,
                                      detail: item.detail,
                                      icon: item.icon,
                                      accentColor: item.color)));
                        }
                      },
                      child: Card(
                        elevation: 2.5,
                        color: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                          side: BorderSide(
                              color: item.color.withValues(alpha: 0.4),
                              width: 1.2),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              CircleAvatar(
                                radius: 23,
                                backgroundColor:
                                    item.color.withValues(alpha: 0.12),
                                child: Icon(item.icon,
                                    color: item.color, size: 26),
                              ),
                              const SizedBox(height: 8),
                              Text(item.title,
                                  textAlign: TextAlign.center,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13.5,
                                      color: item.color)),
                              const SizedBox(height: 4),
                              Text(item.subtitle,
                                  textAlign: TextAlign.center,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                      fontSize: 11, color: Colors.black54)),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class FeatureDetailScreen extends StatelessWidget {
  final String title;
  final String clause;
  final String detail;
  final IconData icon;
  final Color accentColor;

  const FeatureDetailScreen({
    super.key,
    required this.title,
    required this.clause,
    required this.detail,
    required this.icon,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title), backgroundColor: accentColor),
      body: RppFlagBackground(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Card(
            elevation: 3,
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(color: accentColor, width: 1.5),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircleAvatar(
                    radius: 34,
                    backgroundColor: accentColor.withValues(alpha: 0.12),
                    child: Icon(icon, size: 38, color: accentColor),
                  ),
                  const SizedBox(height: 14),
                  Text(title,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: accentColor)),
                  const SizedBox(height: 6),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: accentColor.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(clause,
                        style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: accentColor)),
                  ),
                  const Divider(height: 28),
                  Text(detail,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          fontSize: 15.5,
                          height: 1.55,
                          color: Colors.black87)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
