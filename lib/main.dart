import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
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
  final String location;
  final String time;
  final String content;
  final String mediaType;
  final String filePath;
  final String fileName;
  int likes;
  bool isLiked;

  _CommunityPost({
    required this.author,
    required this.location,
    required this.time,
    required this.content,
    required this.mediaType,
    this.filePath = '',
    this.fileName = '',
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
                    childAspectRatio: 0.96,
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
                                radius: 23,
                                backgroundColor:
                                    item.color.withValues(alpha: 0.12),
                                child: Icon(
                                  item.icon,
                                  color: item.color,
                                  size: 26,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                item.title,
                                textAlign: TextAlign.center,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13.5,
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
                                  fontSize: 11,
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
  final ImagePicker _picker = ImagePicker();

  String _memberName = 'समिति सदस्य';
  String _selectedMediaType = 'text';
  String _pickedFilePath = '';
  String _pickedFileName = '';
  String _selectedLocation = 'कमलबजार-६ प्रवास समिति';
  bool _hasInput = false;

  final List _posts = [
    _CommunityPost(
      author: 'प्रवास सम्पर्क समिति',
      location: 'कमलबजार-६, अछाम',
      time: 'अहिले भर्खरै',
      content:
          'जय राष्ट्रवाद ! देश तथा विदेशमा रहनुभएका कमलबजार-६ का सम्पूर्ण सदस्यहरूले यहाँ आफ्ना मनका विचार, ग्यालरीका तस्बिर तथा सर्टदेखि ५ मिनेटसम्मका भिडियोहरू साझा गर्न सक्नुहुनेछ।',
      mediaType: 'text',
      likes: 12,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _textController.addListener(() {
      final bool active =
          _textController.text.trim().isNotEmpty || _pickedFilePath.isNotEmpty;
      if (active != _hasInput) {
        setState(() {
          _hasInput = active;
        });
      }
    });
  }

  void _editMemberNameDialog() {
    final TextEditingController nameCtrl =
        TextEditingController(text: _memberName);
    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: const Text(
            'सदस्यको नाम राख्नुहोस्',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
          ),
          content: TextField(
            controller: nameCtrl,
            decoration: const InputDecoration(
              hintText: 'तपाईंको पूरा नाम लेख्नुहोस्...',
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('रद्द'),
            ),
            ElevatedButton(
              onPressed: () {
                if (nameCtrl.text.trim().isNotEmpty) {
                  setState(() {
                    _memberName = nameCtrl.text.trim();
                  });
                }
                Navigator.pop(ctx);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: RppKamalbazarApp.primaryNavy,
                foregroundColor: Colors.white,
              ),
              child: const Text('सेभ गर्नुहोस्'),
            ),
          ],
        );
      },
    );
  }

  Future _pickImageFromGallery() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
      );
      if (image != null) {
        setState(() {
          _selectedMediaType = 'photo';
          _pickedFilePath = image.path;
          _pickedFileName = image.name;
          _hasInput = true;
        });
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('ग्यालरीबाट तस्बिर छान्न अनुमति आवश्यक छ।'),
        ),
      );
    }
  }

  Future _pickVideoFromGallery() async {
    try {
      final XFile? video = await _picker.pickVideo(
        source: ImageSource.gallery,
        maxDuration: const Duration(minutes: 5),
      );
      if (video != null) {
        setState(() {
          _selectedMediaType = 'video';
          _pickedFilePath = video.path;
          _pickedFileName = video.name;
          _hasInput = true;
        });
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('ग्यालरीबाट भिडियो छान्न सकिएन (अधिकतम ५ मिनेट सीमा)।'),
        ),
      );
    }
  }

  void _pickLocationDialog() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
      ),
      builder: (ctx) {
        final List locations = [
          'कमलबजार-६, अछाम',
          'भारत प्रवास (बेङ्गलोर / मुम्बई / दिल्ली)',
          'खाडी तथा मलेसिया प्रवास',
          'युरोप / अमेरिका / अष्ट्रेलिया प्रवास',
          'काठमाडौं, नेपाल',
        ];
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'आफ्नो स्थान छान्नुहोस्',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: RppKamalbazarApp.primaryNavy,
                ),
              ),
              const SizedBox(height: 8),
              ...locations.map((loc) {
                return ListTile(
                  leading: const Icon(Icons.location_on_rounded,
                      color: RppKamalbazarApp.primaryRed),
                  title: Text(loc.toString()),
                  onTap: () {
                    setState(() {
                      _selectedLocation = loc.toString();
                    });
                    Navigator.pop(ctx);
                  },
                );
              }),
            ],
          ),
        );
      },
    );
  }

  void _clearSelectedMedia() {
    setState(() {
      _selectedMediaType = 'text';
      _pickedFilePath = '';
      _pickedFileName = '';
      _hasInput = _textController.text.trim().isNotEmpty;
    });
  }

  void _publishPost() {
    final String text = _textController.text.trim();
    if (text.isEmpty && _pickedFilePath.isEmpty) return;

    setState(() {
      _posts.insert(
        0,
        _CommunityPost(
          author: _memberName,
          location: _selectedLocation,
          time: 'भर्खरै',
          content: text,
          mediaType: _selectedMediaType,
          filePath: _pickedFilePath,
          fileName: _pickedFileName,
          likes: 1,
          isLiked: true,
        ),
      );
      _textController.clear();
      _selectedMediaType = 'text';
      _pickedFilePath = '';
      _pickedFileName = '';
      _hasInput = false;
    });

    FocusScope.of(context).unfocus();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('तपाईंको पोस्ट सफलतापूर्वक प्रकाशित भयो !'),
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
        leading: IconButton(
          icon: const Icon(Icons.close_rounded, size: 26),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'नयाँ पोस्ट',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 0.8,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12, top: 8, bottom: 8),
            child: ElevatedButton(
              onPressed: _hasInput ? _publishPost : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: RppKamalbazarApp.primaryNavy,
                foregroundColor: Colors.white,
                disabledBackgroundColor: Colors.grey.shade300,
                disabledForegroundColor: Colors.grey.shade600,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text(
                'पोस्ट',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
      body: RppFlagBackground(
        child: ListView(
          padding: const EdgeInsets.all(14.0),
          children: [
            Card(
              elevation: 2.5,
              color: Colors.white.withValues(alpha: 0.96),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(14.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const CircleAvatar(
                          radius: 23,
                          backgroundColor: RppKamalbazarApp.primaryNavy,
                          child: Icon(Icons.person,
                              color: Colors.white, size: 28),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              InkWell(
                                onTap: _editMemberNameDialog,
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Flexible(
                                      child: Text(
                                        _memberName,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16,
                                          color: Colors.black87,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                    const Icon(
                                      Icons.edit_rounded,
                                      size: 16,
                                      color: RppKamalbazarApp.primaryNavy,
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 3),
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 2,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.grey.shade200,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: const Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(Icons.public,
                                            size: 13, color: Colors.black87),
                                        SizedBox(width: 4),
                                        Text(
                                          'सबै सदस्य',
                                          style: TextStyle(
                                            fontSize: 11.5,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  Flexible(
                                    child: Text(
                                      '• $_selectedLocation',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontSize: 11.5,
                                        color: Colors.black54,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    TextField(
                      controller: _textController,
                      maxLines: 5,
                      minLines: 4,
                      style: const TextStyle(fontSize: 17, height: 1.4),
                      decoration: const InputDecoration(
                        hintText: 'तपाईंको मनमा के छ ?',
                        hintStyle: TextStyle(
                          fontSize: 18,
                          color: Colors.black45,
                        ),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                    if (_selectedMediaType == 'photo' &&
                        _pickedFilePath.isNotEmpty) ...[
                      const SizedBox(height: 10),
                      Stack(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.file(
                              File(_pickedFilePath),
                              height: 200,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),
                          Positioned(
                            top: 8,
                            right: 8,
                            child: CircleAvatar(
                              radius: 16,
                              backgroundColor: Colors.black87,
                              child: IconButton(
                                padding: EdgeInsets.zero,
                                icon: const Icon(Icons.close,
                                    size: 18, color: Colors.white),
                                onPressed: _clearSelectedMedia,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                    if (_selectedMediaType == 'video' &&
                        _pickedFilePath.isNotEmpty) ...[
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: RppKamalbazarApp.primaryRed
                              .withValues(alpha: 0.08),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: RppKamalbazarApp.primaryRed,
                          ),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.video_file_rounded,
                              size: 32,
                              color: RppKamalbazarApp.primaryRed,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'भिडियो संलग्न भयो (अधिकतम ५ मिनेट)',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13,
                                      color: RppKamalbazarApp.primaryRed,
                                    ),
                                  ),
                                  Text(
                                    _pickedFileName,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.close),
                              onPressed: _clearSelectedMedia,
                            ),
                          ],
                        ),
                      ),
                    ],
                    const Divider(height: 24),
                    Row(
                      children: [
                        Expanded(
                          child: _ActionTileButton(
                            icon: Icons.photo_library_outlined,
                            label: 'ग्यालरी',
                            color: RppKamalbazarApp.primaryNavy,
                            isSelected: _selectedMediaType == 'photo',
                            onTap: _pickImageFromGallery,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _ActionTileButton(
                            icon: Icons.videocam_outlined,
                            label: 'भिडियो (५ मि.)',
                            color: RppKamalbazarApp.primaryRed,
                            isSelected: _selectedMediaType == 'video',
                            onTap: _pickVideoFromGallery,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _ActionTileButton(
                            icon: Icons.location_on_outlined,
                            label: 'स्थान',
                            color: Colors.green.shade700,
                            isSelected: false,
                            onTap: _pickLocationDialog,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 4.0),
              child: Text(
                'समुदायका पछिल्ला पोस्टहरू',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: RppKamalbazarApp.primaryNavy,
                ),
              ),
            ),
            const SizedBox(height: 8),
            ..._posts.map((post) {
              final _CommunityPost item = post as _CommunityPost;
              return Card(
                elevation: 2,
                color: Colors.white.withValues(alpha: 0.96),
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
                                  '${item.location} • ${item.time}',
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
                      if (item.content.isNotEmpty) ...[
                        const SizedBox(height: 10),
                        Text(
                          item.content,
                          style: const TextStyle(fontSize: 15, height: 1.45),
                        ),
                      ],
                      if (item.mediaType == 'photo' &&
                          item.filePath.isNotEmpty) ...[
                        const SizedBox(height: 10),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.file(
                            File(item.filePath),
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ],
                      if (item.mediaType == 'video' &&
                          item.filePath.isNotEmpty) ...[
                        const SizedBox(height: 10),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: RppKamalbazarApp.primaryRed
                                .withValues(alpha: 0.08),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: RppKamalbazarApp.primaryRed,
                            ),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.videocam_rounded,
                                size: 32,
                                color: RppKamalbazarApp.primaryRed,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'संलग्न भिडियो पोस्ट (५ मिनेट भित्र)',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 13.5,
                                        color: RppKamalbazarApp.primaryRed,
                                      ),
                                    ),
                                    Text(
                                      item.fileName,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(fontSize: 12),
                                    ),
                                  ],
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

class _ActionTileButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final bool isSelected;
  final VoidCallback onTap;

  const _ActionTileButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
        decoration: BoxDecoration(
          color: isSelected ? color.withValues(alpha: 0.12) : Colors.grey.shade50,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? color : Colors.grey.shade300,
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 5),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
                color: isSelected ? color : Colors.black87,
              ),
            ),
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
