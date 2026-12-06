import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../core/widgets/rpp_flag_background.dart';
import 'post_models.dart';
import 'post_media_widgets.dart';
import 'comment_bottom_sheet.dart';

class CommunityForumScreen extends StatefulWidget {
  const CommunityForumScreen({super.key});

  @override
  State<CommunityForumScreen> createState() => _CommunityForumScreenState();
}

class _CommunityForumScreenState extends State<CommunityForumScreen> {
  static const Color primaryRed = Color(0xFFD32F2F);
  static const Color primaryNavy = Color(0xFF0D47A1);

  final TextEditingController _textController = TextEditingController();
  final ImagePicker _picker = ImagePicker();

  String _memberName = 'समिति सदस्य';
  String _selectedMediaType = 'text';
  String _pickedFilePath = '';
  String _selectedLocation = 'कमलबजार-६ प्रवास समिति';
  bool _hasInput = false;

  final List<CommunityPost> _posts = [
    CommunityPost(
      author: 'प्रवास सम्पर्क समिति',
      location: 'कमलबजार-६, अछाम',
      time: 'अहिले भर्खरै',
      content:
          'जय राष्ट्रवाद ! देश तथा विदेशमा रहनुभएका कमलबजार-६ का सम्पूर्ण सदस्यहरूले यहाँ आफ्ना मनका विचार, ग्यालरीका तस्बिर तथा सर्टदेखि ५ मिनेटसम्मका भिडियोहरू साझा गर्न र टिप्पणी (कमेन्ट) गर्न सक्नुहुनेछ।',
      mediaType: 'text',
      supportCount: 8,
      loveCount: 5,
      prideCount: 4,
      clapCount: 3,
      comments: [
        PostComment(
          author: 'समिति सदस्य',
          text: 'जय राष्ट्रवाद ! यो मञ्चले हामी सबै प्रवासीलाई एउटै सूत्रमा जोडेको छ।',
          time: 'भर्खरै',
        ),
      ],
    ),
  ];

  @override
  void initState() {
    super.initState();
    _textController.addListener(() {
      final bool active =
          _textController.text.trim().isNotEmpty || _pickedFilePath.isNotEmpty;
      if (active != _hasInput) {
        setState(() => _hasInput = active);
      }
    });
  }

  void _editMemberNameDialog() {
    final nameCtrl = TextEditingController(text: _memberName);
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('सदस्यको नाम राख्नुहोस्',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
        content: TextField(
          controller: nameCtrl,
          decoration: const InputDecoration(
              hintText: 'तपाईंको पूरा नाम लेख्नुहोस्...',
              border: OutlineInputBorder()),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: const Text('रद्द')),
          ElevatedButton(
            onPressed: () {
              if (nameCtrl.text.trim().isNotEmpty) {
                setState(() => _memberName = nameCtrl.text.trim());
              }
              Navigator.pop(ctx);
            },
            style: ElevatedButton.styleFrom(
                backgroundColor: primaryNavy, foregroundColor: Colors.white),
            child: const Text('सेभ गर्नुहोस्'),
          ),
        ],
      ),
    );
  }

  Future<void> _pickImageFromGallery() async {
    try {
      final image = await _picker.pickImage(
          source: ImageSource.gallery, imageQuality: 85);
      if (image != null) {
        setState(() {
          _selectedMediaType = 'photo';
          _pickedFilePath = image.path;
          _hasInput = true;
        });
      }
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('ग्यालरीबाट तस्बिर छान्न अनुमति आवश्यक छ।')),
      );
    }
  }

  Future<void> _pickVideoFromGallery() async {
    try {
      final video = await _picker.pickVideo(
          source: ImageSource.gallery, maxDuration: const Duration(minutes: 5));
      if (video != null) {
        setState(() {
          _selectedMediaType = 'video';
          _pickedFilePath = video.path;
          _hasInput = true;
        });
      }
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('ग्यालरीबाट भिडियो छान्न सकिएन (अधिकतम ५ मिनेट सीमा)।')),
      );
    }
  }

  void _pickLocationDialog() {
    const locations = [
      'कमलबजार-६, अछाम',
      'भारत प्रवास (बेङ्गलोर / मुम्बई / दिल्ली)',
      'खाडी तथा मलेसिया प्रवास',
      'युरोप / अमेरिका / अष्ट्रेलिया प्रवास',
      'काठमाडौं, नेपाल',
    ];
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(18))),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('आफ्नो स्थान छान्नुहोस्',
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: primaryNavy)),
            const SizedBox(height: 8),
            ...locations.map((loc) => ListTile(
                  leading:
                      const Icon(Icons.location_on_rounded, color: primaryRed),
                  title: Text(loc),
                  onTap: () {
                    setState(() => _selectedLocation = loc);
                    Navigator.pop(ctx);
                  },
                )),
          ],
        ),
      ),
    );
  }

  void _clearSelectedMedia() {
    setState(() {
      _selectedMediaType = 'text';
      _pickedFilePath = '';
      _hasInput = _textController.text.trim().isNotEmpty;
    });
  }

  void _publishPost() {
    final text = _textController.text.trim();
    if (text.isEmpty && _pickedFilePath.isEmpty) return;

    setState(() {
      _posts.insert(
        0,
        CommunityPost(
          author: _memberName,
          location: _selectedLocation,
          time: 'भर्खरै',
          content: text,
          mediaType: _selectedMediaType,
          filePath: _pickedFilePath,
          supportCount: 1,
          userReaction: 'support',
          comments: [],
        ),
      );
      _textController.clear();
      _selectedMediaType = 'text';
      _pickedFilePath = '';
      _hasInput = false;
    });

    FocusScope.of(context).unfocus();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('तपाईंको पोस्ट सफलतापूर्वक प्रकाशित भयो !')),
    );
  }

  void _toggleReaction(CommunityPost item, String type) {
    setState(() {
      if (item.userReaction == 'support') item.supportCount--;
      if (item.userReaction == 'love') item.loveCount--;
      if (item.userReaction == 'pride') item.prideCount--;
      if (item.userReaction == 'clap') item.clapCount--;

      if (item.userReaction == type) {
        item.userReaction = '';
      } else {
        item.userReaction = type;
        if (type == 'support') item.supportCount++;
        if (type == 'love') item.loveCount++;
        if (type == 'pride') item.prideCount++;
        if (type == 'clap') item.clapCount++;
      }
    });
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
        title: const Text('नयाँ पोस्ट',
            style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 0.8,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12, top: 8, bottom: 8),
            child: ElevatedButton(
              onPressed: _hasInput ? _publishPost : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryNavy,
                foregroundColor: Colors.white,
                disabledBackgroundColor: Colors.grey.shade300,
                disabledForegroundColor: Colors.grey.shade600,
                elevation: 0,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
              ),
              child: const Text('पोस्ट',
                  style: TextStyle(fontWeight: FontWeight.bold)),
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
                  borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(14.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const CircleAvatar(
                          radius: 23,
                          backgroundColor: primaryNavy,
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
                                            color: Colors.black87),
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                    const Icon(Icons.edit_rounded,
                                        size: 16, color: primaryNavy),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 3),
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 2),
                                    decoration: BoxDecoration(
                                        color: Colors.grey.shade200,
                                        borderRadius:
                                            BorderRadius.circular(12)),
                                    child: const Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(Icons.public,
                                            size: 13, color: Colors.black87),
                                        SizedBox(width: 4),
                                        Text('सबै सदस्य',
                                            style: TextStyle(
                                                fontSize: 11.5,
                                                fontWeight: FontWeight.w600)),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  Flexible(
                                    child: Text('• $_selectedLocation',
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                            fontSize: 11.5,
                                            color: Colors.black54)),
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
                      maxLines: 4,
                      minLines: 3,
                      style: const TextStyle(fontSize: 17, height: 1.4),
                      decoration: const InputDecoration(
                        hintText: 'तपाईंको मनमा के छ ?',
                        hintStyle:
                            TextStyle(fontSize: 18, color: Colors.black45),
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
                            child: Image.file(File(_pickedFilePath),
                                height: 200,
                                width: double.infinity,
                                fit: BoxFit.cover),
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
                      Stack(
                        children: [
                          InlineVideoPost(
                              key: ValueKey(_pickedFilePath),
                              filePath: _pickedFilePath),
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
                    const Divider(height: 24),
                    Row(
                      children: [
                        Expanded(
                          child: ActionTileButton(
                            icon: Icons.photo_library_outlined,
                            label: 'ग्यालरी',
                            color: primaryNavy,
                            isSelected: _selectedMediaType == 'photo',
                            onTap: _pickImageFromGallery,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: ActionTileButton(
                            icon: Icons.videocam_outlined,
                            label: 'भिडियो (५ मि.)',
                            color: primaryRed,
                            isSelected: _selectedMediaType == 'video',
                            onTap: _pickVideoFromGallery,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: ActionTileButton(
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
              child: Text('समुदायका पछिल्ला पोस्टहरू',
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: primaryNavy)),
            ),
            const SizedBox(height: 8),
            ..._posts.map((item) => Card(
                  elevation: 2,
                  color: Colors.white.withValues(alpha: 0.96),
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                  child: Padding(
                    padding: const EdgeInsets.all(14.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const CircleAvatar(
                                backgroundColor: primaryNavy,
                                child: Icon(Icons.person, color: Colors.white)),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(item.author,
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 14.5)),
                                  Text('${item.location} • ${item.time}',
                                      style: const TextStyle(
                                          fontSize: 12,
                                          color: Colors.black54)),
                                ],
                              ),
                            ),
                          ],
                        ),
                        if (item.content.isNotEmpty) ...[
                          const SizedBox(height: 10),
                          Text(item.content,
                              style:
                                  const TextStyle(fontSize: 15, height: 1.45)),
                        ],
                        if (item.mediaType == 'photo' &&
                            item.filePath.isNotEmpty) ...[
                          const SizedBox(height: 10),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.file(File(item.filePath),
                                width: double.infinity, fit: BoxFit.cover),
                          ),
                        ],
                        if (item.mediaType == 'video' &&
                            item.filePath.isNotEmpty) ...[
                          const SizedBox(height: 10),
                          InlineVideoPost(
                              key:
                                  ValueKey('post_${item.filePath}_${item.time}'),
                              filePath: item.filePath),
                        ],
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                                '👍 ${item.supportCount}  ❤️ ${item.loveCount}  🇳🇵 ${item.prideCount}  👏 ${item.clapCount}',
                                style: const TextStyle(
                                    fontSize: 12.5, color: Colors.black54)),
                            InkWell(
                              onTap: () => showPostCommentsSheet(
                                context: context,
                                post: item,
                                currentMemberName: _memberName,
                                onCommentAdded: () => setState(() {}),
                              ),
                              child: Text('${item.comments.length} कमेन्ट',
                                  style: const TextStyle(
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.black54)),
                            ),
                          ],
                        ),
                        const Divider(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            ReactionChip(
                                emoji: '👍',
                                label: 'समर्थन',
                                isSelected: item.userReaction == 'support',
                                onTap: () => _toggleReaction(item, 'support')),
                            ReactionChip(
                                emoji: '❤️',
                                label: 'माया',
                                isSelected: item.userReaction == 'love',
                                onTap: () => _toggleReaction(item, 'love')),
                            ReactionChip(
                                emoji: '🇳🇵',
                                label: 'गर्व',
                                isSelected: item.userReaction == 'pride',
                                onTap: () => _toggleReaction(item, 'pride')),
                            ReactionChip(
                                emoji: '👏',
                                label: 'हौसला',
                                isSelected: item.userReaction == 'clap',
                                onTap: () => _toggleReaction(item, 'clap')),
                          ],
                        ),
                        const SizedBox(height: 8),
                        SizedBox(
                          width: double.infinity,
                          child: OutlinedButton.icon(
                            onPressed: () => showPostCommentsSheet(
                              context: context,
                              post: item,
                              currentMemberName: _memberName,
                              onCommentAdded: () => setState(() {}),
                            ),
                            icon: const Icon(Icons.comment_outlined, size: 18),
                            label: Text(
                                'कमेन्ट गर्नुहोस् (${item.comments.length})',
                                style: const TextStyle(
                                    fontWeight: FontWeight.w600)),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: primaryNavy,
                              side: BorderSide(
                                  color: primaryNavy.withValues(alpha: 0.35)),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10)),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                )),
          ],
        ),
      ),
    );
  }
}
