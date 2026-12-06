import 'package:flutter/material.dart';
import 'package:jitsi_meet_flutter_sdk/jitsi_meet_flutter_sdk.dart';
import '../core/widgets/rpp_flag_background.dart';

class _MeetingMinute {
  final String date;
  final String title;
  final String summary;

  _MeetingMinute({
    required this.date,
    required this.title,
    required this.summary,
  });
}

class VirtualMeetingScreen extends StatefulWidget {
  const VirtualMeetingScreen({super.key});

  @override
  State<VirtualMeetingScreen> createState() => _VirtualMeetingScreenState();
}

class _VirtualMeetingScreenState extends State<VirtualMeetingScreen> {
  static const Color primaryRed = Color(0xFFD32F2F);
  static const Color primaryNavy = Color(0xFF0D47A1);

  final _nameCtrl = TextEditingController(text: 'समिति सदस्य');
  final _roomCtrl = TextEditingController(text: 'RPP-Kamalbazar-6-Pravas-Samiti');
  final _jitsiMeet = JitsiMeet();

  bool _audioMuted = false;
  bool _videoMuted = false;
  bool _isJoining = false;

  final List<_MeetingMinute> _minutes = [
    _MeetingMinute(
      date: 'नियमित साप्ताहिक बैठक',
      title: 'प्रवास सम्पर्क समिति संगठन विस्तार तथा सदस्यता अद्यावधिक',
      summary:
          'देश तथा विदेशमा रहनुभएका कमलबजार-६ का सम्पूर्ण राष्ट्रवादी युवा तथा सदस्यहरूलाई डिजिटल मञ्चमा जोड्ने र आपतकालीन कोष सुदृढ बनाउने निर्णय पारित गरियो।',
    ),
  ];

  Future<void> _joinMeeting() async {
    final name = _nameCtrl.text.trim().isEmpty ? 'समिति सदस्य' : _nameCtrl.text.trim();
    final room = _roomCtrl.text.trim().isEmpty
        ? 'RPP-Kamalbazar-6-Pravas-Samiti'
        : _roomCtrl.text.trim().replaceAll(' ', '-');

    setState(() => _isJoining = true);
    try {
      await _jitsiMeet.join(
        JitsiMeetConferenceOptions(
          serverURL: 'https://meet.jit.si',
          room: room,
          configOverrides: {
            'startWithAudioMuted': _audioMuted,
            'startWithVideoMuted': _videoMuted,
            'subject': 'राप्रपा कमलबजार-६ प्रवास सम्पर्क समिति बैठक',
          },
          featureFlags: {
            'unsaferoomwarning.enabled': false,
            'invite.enabled': true,
            'chat.enabled': true,
            'raise-hand.enabled': true,
          },
          userInfo: JitsiMeetUserInfo(displayName: name),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('बैठक कोठा खोल्न समस्या भयो: $e')),
      );
    } finally {
      if (mounted) setState(() => _isJoining = false);
    }
  }

  void _addMinuteDialog() {
    final titleCtrl = TextEditingController();
    final summaryCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('नयाँ बैठक निर्णय (माइन्युट) थप्नुहोस्',
            style: TextStyle(fontSize: 16.5, fontWeight: FontWeight.bold)),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleCtrl,
                decoration: const InputDecoration(
                    labelText: 'बैठकको विषय / एजेन्डा',
                    border: OutlineInputBorder()),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: summaryCtrl,
                maxLines: 4,
                decoration: const InputDecoration(
                    labelText: 'पारित निर्णयको विवरण',
                    border: OutlineInputBorder()),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: const Text('रद्द')),
          ElevatedButton(
            onPressed: () {
              if (titleCtrl.text.trim().isNotEmpty &&
                  summaryCtrl.text.trim().isNotEmpty) {
                setState(() {
                  _minutes.insert(
                    0,
                    _MeetingMinute(
                      date: 'भर्खरै अभिलेख गरिएको',
                      title: titleCtrl.text.trim(),
                      summary: summaryCtrl.text.trim(),
                    ),
                  );
                });
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                      content: Text('बैठकको निर्णय सफलतापूर्वक अभिलेख भयो !')),
                );
              }
            },
            style: ElevatedButton.styleFrom(
                backgroundColor: primaryNavy, foregroundColor: Colors.white),
            child: const Text('अभिलेख गर्नुहोस्'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _roomCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('२४x७ भर्चुअल बैठक कक्ष'),
        backgroundColor: primaryRed,
      ),
      body: RppFlagBackground(
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            Card(
              elevation: 3.5,
              color: Colors.white.withValues(alpha: 0.96),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: const BorderSide(color: primaryRed, width: 1.6),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 26,
                          backgroundColor: primaryRed.withValues(alpha: 0.12),
                          child: const Icon(Icons.video_call_rounded,
                              color: primaryRed, size: 32),
                        ),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('प्रत्यक्ष अडियो / भिडियो बैठक',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 17,
                                      color: primaryNavy)),
                              SizedBox(height: 2),
                              Text('विधानको धारा ५ र २२ बमोजिम २४सै घण्टा खुला',
                                  style: TextStyle(
                                      fontSize: 12, color: Colors.black54)),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const Divider(height: 24),
                    TextField(
                      controller: _nameCtrl,
                      decoration: InputDecoration(
                        labelText: 'बैठकमा देखिने तपाईंको नाम',
                        prefixIcon: const Icon(Icons.person_outline),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _roomCtrl,
                      decoration: InputDecoration(
                        labelText: 'आधिकारिक बैठक कोठाको नाम',
                        prefixIcon: const Icon(Icons.meeting_room_outlined),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: FilterChip(
                            label: Text(_audioMuted ? 'माइक बन्द छ' : 'माइक खुला छ',
                                style: const TextStyle(fontSize: 12.5)),
                            avatar: Icon(_audioMuted ? Icons.mic_off : Icons.mic,
                                size: 18,
                                color: _audioMuted ? Colors.red : primaryNavy),
                            selected: !_audioMuted,
                            onSelected: (val) => setState(() => _audioMuted = !val),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: FilterChip(
                            label: Text(
                                _videoMuted ? 'क्यामेरा बन्द छ' : 'क्यामेरा खुला छ',
                                style: const TextStyle(fontSize: 12.5)),
                            avatar: Icon(
                                _videoMuted ? Icons.videocam_off : Icons.videocam,
                                size: 18,
                                color: _videoMuted ? Colors.red : primaryNavy),
                            selected: !_videoMuted,
                            onSelected: (val) => setState(() => _videoMuted = !val),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton.icon(
                      onPressed: _isJoining ? null : _joinMeeting,
                      icon: const Icon(Icons.call_rounded, size: 24),
                      label: Text(
                        _isJoining
                            ? 'कोठा खुल्दैछ...'
                            : 'प्रत्यक्ष बैठकमा जोडिनुहोस्',
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryRed,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('बैठक निर्णय अभिलेख (माइन्युट)',
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: primaryNavy)),
                TextButton.icon(
                  onPressed: _addMinuteDialog,
                  icon: const Icon(Icons.add_circle_outline, size: 20),
                  label: const Text('निर्णय थप्नुहोस्',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ],
            ),
            const SizedBox(height: 6),
            ..._minutes.map((item) => Card(
                  elevation: 2,
                  color: Colors.white.withValues(alpha: 0.96),
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                    side: BorderSide(color: primaryNavy.withValues(alpha: 0.3)),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(14.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 3),
                          decoration: BoxDecoration(
                            color: primaryNavy.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(item.date,
                              style: const TextStyle(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w600,
                                  color: primaryNavy)),
                        ),
                        const SizedBox(height: 8),
                        Text(item.title,
                            style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                                color: Colors.black87)),
                        const SizedBox(height: 6),
                        Text(item.summary,
                            style: const TextStyle(
                                fontSize: 14,
                                height: 1.45,
                                color: Colors.black87)),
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
