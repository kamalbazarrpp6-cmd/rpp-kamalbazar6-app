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

class _MenuItem {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final String clause;
  final String detail;
  final bool isCommunityForum;

  const _MenuItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.clause,
    required this.detail,
    this.isCommunityForum = false,
  });
}

class _CommunityPost {
  final String author;
  final String role;
  final String time;
  final String content;
  final String mediaType;
  final String mediaLabel;
  int likes;
  bool isLiked;

  _CommunityPost({
    required this.author,
    required this.role,
    required this.time,
    required this.content,
    required this.mediaType,
    required this.mediaLabel,
    this.likes = 0,
    this.isLiked = false,
  });
}

class RppWelcomeHomeScreen extends StatelessWidget {
  const RppWelcomeHomeScreen({super.key});

  static const List _menuItems = [
    _MenuItem(
      title: 'समुदाय मञ्च (पोस्ट)',
      subtitle: 'विचार, तस्बिर र ५ मिनेटसम्मको भिडियो',
      icon: Icons.dynamic_feed_rounded,
      color: RppKamalbazarApp.primaryRed,
      clause: 'सदस्य संवाद तथा सिर्जना मञ्च',
      detail: '',
      isCommunityForum: true,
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
      detail:
          'देश तथा विदेशमा रहनुभएका समितिका सदस्यहरूबीच २४सै घण्टा निःशुल्क अडियो/भिडियो कल, नियमित भर्चुअल बैठक, डिजिटल उपस्थिति र निर्णय (माइन्युट) अभिलेख प्रणाली।',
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
      appBar: AppBar(
        title: const Text('राप्रपा कमलबजार-६'),
      ),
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
                ),
                const SizedBox(height: 16),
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
                      vertical: 16.0,
                    ),
                    child: Column(
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Image.asset(
                              'assets/images/rpp_flag.png',
                              width: 62,
                              height: 42,
                              fit: BoxFit.contain,
                            ),
                            const SizedBox(width: 8),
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
                            Image.asset(
                              'assets/images/rpp_halo.png.jpg',
                              width: 46,
                              height: 46,
                              fit: BoxFit.contain,
                            ),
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
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        const Divider(height: 20, thickness: 1),
                        const Text(
                          'देश तथा विदेशमा रहनुभएका सम्पूर्ण राष्ट्रवादी सदस्यहरूबीच निरन्तर सम्पर्क, डिजिटल सदस्यता परिचयपत्र, पारदर्शी मासिक योगदान र मानवीय सहायताको आधिकारिक डिजिटल मञ्च।',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14.5,
                            height: 1.45,
                            color: Colors.black87,
                          ),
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
                      color: RppKamalbazarApp.primaryNavy,
                    ),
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
                    childAspectRatio: 1.05,
                  ),
                  itemBuilder: (context, index) {
                    final _MenuItem item = _menuItems[index];
                    return InkWell(
                      borderRadius: BorderRadius.circular(14),
                      onTap: () {
                        if (item.isCommunityForum) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const CommunityForumScreen(),
                            ),
                          );
                        } else {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => FeatureDetailScreen(
                                title: item.title,
                                clause: item.clause,
                                detail: item.detail,
                                icon: item.icon,
                                accentColor: item.color,
                              ),
                            ),
                          );
                        }
                      },
                      child: Card(
                        elevation: 2.5,
                        color: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                          side: BorderSide(
                            color: item.color.withValues(alpha: 0.4),
                            width: 1.2,
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              CircleAvatar(
                                radius: 24,
                                backgroundColor:
                                    item.color.withValues(alpha: 0.12),
                                child: Icon(
                                  item.icon,
                                  color: item.color,
                                  size: 28,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                item.title,
                                textAlign: TextAlign.center,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                  color: item.color,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                item.subtitle,
                                textAlign: TextAlign.center,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 11.5,
                                  color: Colors.black54,
                                ),
                              ),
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

class CommunityForumScreen extends StatefulWidget {
  const CommunityForumScreen({super.key});

  @override
  State<CommunityForumScreen> createState() => _CommunityForumScreenState();
}

class _CommunityForumScreenState extends State<CommunityForumScreen> {
  final TextEditingController _textController = TextEditingController();
  String _selectedMediaType = 'text';
  String _selectedDuration = '१ मिनेट (सर्ट भिडियो)';

  final List _posts = [
    _CommunityPost(
      author: 'प्रवास सम्पर्क समिति',
      role: 'आधिकारिक सूचना',
      time: 'अहिले भर्खरै',
      content:
          'जय राष्ट्रवाद ! देश तथा विदेशमा रहनुभएका कमलबजार-६ का सम्पूर्ण सदस्यहरूले यहाँ आफ्ना विचार, तस्बिर तथा ५ मिनेटसम्मका सन्देशमूलक भिडियोहरू साझा गर्न सक्नुहुनेछ।',
      mediaType: 'text',
      mediaLabel: '',
      likes: 12,
    ),
  ];

  void _publishPost() {
    final String text = _textController.text.trim();
    if (text.isEmpty && _selectedMediaType == 'text') {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('कृपया पहिले केही विचार लेख्नुहोस् वा फोटो/भिडियो छान्नुहोस्।'),
        ),
      );
      return;
    }

    String label = '';
    if (_selectedMediaType == 'photo') {
      label = 'संलग्न तस्बिर (Photo Attachment)';
    } else if (_selectedMediaType == 'video') {
      label = 'संलग्न भिडियो ($_selectedDuration — अधिकतम ५ मिनेट सीमा)';
    }

    setState(() {
      _posts.insert(
        0,
        _CommunityPost(
          author: 'समिति सदस्य',
          role: 'कमलबजार-६ प्रवास समिति',
          time: 'भर्खरै',
          content: text.isEmpty ? 'नयाँ मिडिया पोस्ट साझा गरिएको छ।' : text,
          mediaType: _selectedMediaType,
          mediaLabel: label,
          likes: 1,
          isLiked: true,
        ),
      );
      _textController.clear();
      _selectedMediaType = 'text';
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('तपाईंको पोस्ट सफलतापूर्वक समुदाय मञ्चमा प्रकाशित भयो !'),
      ),
    );
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('समुदाय मञ्च (पोस्ट / भिडियो)'),
        backgroundColor: RppKamalbazarApp.primaryRed,
      ),
      body: RppFlagBackground(
        child: ListView(
          padding: const EdgeInsets.all(14.0),
          children: [
            // एउटै बक्समा लेख्ने, फोटो र ५ मिनेटसम्मको भिडियो छान्ने व्यवस्था
            Card(
              elevation: 3,
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: const BorderSide(
                  color: RppKamalbazarApp.primaryNavy,
                  width: 1.5,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(14.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text(
                      'आफ्नो मनको कुरा, तस्बिर वा भिडियो साझा गर्नुहोस्',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15.5,
                        color: RppKamalbazarApp.primaryNavy,
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: _textController,
                      maxLines: 3,
                      decoration: InputDecoration(
                        hintText: 'तपाईंको मनमा लागेको कुरा यहाँ लेख्नुहोस्...',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        filled: true,
                        fillColor: Colors.grey.shade50,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () {
                              setState(() {
                                _selectedMediaType =
                                    _selectedMediaType == 'photo'
                                        ? 'text'
                                        : 'photo';
                              });
                            },
                            icon: const Icon(Icons.photo_library_rounded),
                            label: const Text('तस्बिर'),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: _selectedMediaType == 'photo'
                                  ? Colors.white
                                  : RppKamalbazarApp.primaryNavy,
                              backgroundColor: _selectedMediaType == 'photo'
                                  ? RppKamalbazarApp.primaryNavy
                                  : null,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () {
                              setState(() {
                                _selectedMediaType =
                                    _selectedMediaType == 'video'
                                        ? 'text'
                                        : 'video';
                              });
                            },
                            icon: const Icon(Icons.videocam_rounded),
                            label: const Text('भिडियो (५ मि.)'),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: _selectedMediaType == 'video'
                                  ? Colors.white
                                  : RppKamalbazarApp.primaryRed,
                              backgroundColor: _selectedMediaType == 'video'
                                  ? RppKamalbazarApp.primaryRed
                                  : null,
                            ),
                          ),
                        ),
                      ],
                    ),
                    if (_selectedMediaType == 'photo') ...[
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: RppKamalbazarApp.primaryNavy
                              .withValues(alpha: 0.08),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Row(
                          children: [
                            Icon(Icons.image,
                                color: RppKamalbazarApp.primaryNavy),
                            SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                'तस्बिर मोड छानिएको छ (ग्यालरीबाट फोटो संलग्न गर्न तयार)',
                                style: TextStyle(fontSize: 13),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                    if (_selectedMediaType == 'video') ...[
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: RppKamalbazarApp.primaryRed
                              .withValues(alpha: 0.08),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'भिडियो लम्बाइ छान्नुहोस् (अधिकतम ५ मिनेट मात्र):',
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Wrap(
                              spacing: 8,
                              children: [
                                '३० सेकेन्ड (सर्ट)',
                                '१ मिनेट',
                                '३ मिनेट',
                                '५ मिनेट (अधिकतम)',
                              ].map((dur) {
                                final bool selected = _selectedDuration == dur;
                                return ChoiceChip(
                                  label: Text(dur,
                                      style: const TextStyle(fontSize: 12)),
                                  selected: selected,
                                  onSelected: (_) {
                                    setState(() {
                                      _selectedDuration = dur;
                                    });
                                  },
                                );
                              }).toList(),
                            ),
                          ],
                        ),
                      ),
                    ],
                    const SizedBox(height: 12),
                    ElevatedButton.icon(
                      onPressed: _publishPost,
                      icon: const Icon(Icons.send_rounded),
                      label: const Text(
                        'पोस्ट प्रकाशित गर्नुहोस्',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: RppKamalbazarApp.primaryNavy,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'समुदायका पछिल्ला पोस्टहरू',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: RppKamalbazarApp.primaryNavy,
              ),
            ),
            const SizedBox(height: 8),
            ..._posts.map((post) {
              final _CommunityPost item = post as _CommunityPost;
              return Card(
                elevation: 2,
                color: Colors.white,
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(14.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const CircleAvatar(
                            backgroundColor: RppKamalbazarApp.primaryNavy,
                            child: Icon(Icons.person, color: Colors.white),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.author,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14.5,
                                  ),
                                ),
                                Text(
                                  '${item.role} • ${item.time}',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Colors.black54,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        item.content,
                        style: const TextStyle(fontSize: 14.5, height: 1.45),
                      ),
                      if (item.mediaType != 'text') ...[
                        const SizedBox(height: 10),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: item.mediaType == 'video'
                                ? RppKamalbazarApp.primaryRed
                                    .withValues(alpha: 0.1)
                                : RppKamalbazarApp.primaryNavy
                                    .withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: item.mediaType == 'video'
                                  ? RppKamalbazarApp.primaryRed
                                  : RppKamalbazarApp.primaryNavy,
                            ),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                item.mediaType == 'video'
                                    ? Icons.play_circle_fill_rounded
                                    : Icons.photo_rounded,
                                size: 32,
                                color: item.mediaType == 'video'
                                    ? RppKamalbazarApp.primaryRed
                                    : RppKamalbazarApp.primaryNavy,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  item.mediaLabel,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13.5,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                      const Divider(height: 20),
                      InkWell(
                        onTap: () {
                          setState(() {
                            item.isLiked = !item.isLiked;
                            item.likes += item.isLiked ? 1 : -1;
                          });
                        },
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              item.isLiked
                                  ? Icons.favorite_rounded
                                  : Icons.favorite_border_rounded,
                              color: RppKamalbazarApp.primaryRed,
                              size: 20,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              'समर्थन (${item.likes})',
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ],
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
      appBar: AppBar(
        title: Text(title),
        backgroundColor: accentColor,
      ),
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
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: accentColor,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: accentColor.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      clause,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: accentColor,
                      ),
                    ),
                  ),
                  const Divider(height: 28),
                  Text(
                    detail,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 15.5,
                      height: 1.55,
                      color: Colors.black87,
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
