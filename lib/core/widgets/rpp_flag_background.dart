import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// राष्ट्रिय प्रजातन्त्र पार्टी — कमल बजार नगरपालिका वडा नं. ६ प्रवास सम्पर्क समिति
/// एपका हरेक पेजको पृष्ठभूमि (Background) मा राप्रपाको आधिकारिक झण्डा (रातो, पहेँलो र नीलो)
/// हल्का छाया (Watermark) को रूपमा देखाउने साझा विजेट

class RppFlagBackground extends StatelessWidget {
  final Widget child;
  final double opacity;

  const RppFlagBackground({
    super.key,
    required this.child,
    this.opacity = 0.09, // अक्षर र कार्डहरू स्पष्ट पढ्न सकिने गरी हल्का छाया
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // १. मुख्य सफा पृष्ठभूमि
        Container(color: AppTheme.backgroundLight),

        // २. बीचमा राप्रपाको आधिकारिक झण्डाको हल्का छाया (Watermark)
        Positioned.fill(
          child: IgnorePointer(
            child: Center(
              child: Opacity(
                opacity: opacity,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.asset(
                      'assets/images/rpp_flag.png',
                      fit: BoxFit.contain,
                      // तस्बिर अपलोड नहुन्जेल पनि राप्रपाको तीनरङ्गी झण्डा (रातो-पहेँलो-नीलो) देखिने व्यवस्था
                      errorBuilder: (context, error, stackTrace) {
                        return AspectRatio(
                          aspectRatio: 3 / 2,
                          child: Row(
                            children: [
                              Expanded(
                                child: Container(color: const Color(0xFFC8102E)), // रातो
                              ),
                              Expanded(
                                child: Container(
                                  color: const Color(0xFFF5C400), // पहेँलो
                                  child: const Center(
                                    child: Icon(
                                      Icons.flag_rounded,
                                      size: 48,
                                      color: Colors.black87,
                                    ),
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Container(color: const Color(0xFF1B1F4B)), // गाढा नीलो
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),

        // ३. अगाडिको मुख्य पेज सामग्री (Content)
        child,
      ],
    );
  }
}
