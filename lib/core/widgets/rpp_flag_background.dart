import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// राष्ट्रिय प्रजातन्त्र पार्टी - कमल बजार नगरपालिका वडा नं. ६ प्रवास सम्पर्क समिति
/// एपका हरेक पेजको पछाडि (Background) मा राप्रपाको गाई अंकित आधिकारिक झण्डा
/// स्पष्ट र सन्तुलित रूपले देखाउने साझा विजेट
class RppFlagBackground extends StatelessWidget {
  final Widget child;
  final double opacity;

  const RppFlagBackground({
    super.key,
    required this.child,
    this.opacity = 0.22,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // १. आधारभूत सफा सेतो पृष्ठभूमि
        Positioned.fill(
          child: Container(color: AppTheme.backgroundLight),
        ),

        // २. पूरै स्क्रिनभरि फैलिएको राप्रपाको गाई अंकित झण्डा
        Positioned.fill(
          child: IgnorePointer(
            child: Opacity(
              opacity: opacity,
              child: Image.asset(
                'assets/images/rpp_flag.png',
                fit: BoxFit.cover,
                alignment: Alignment.center,
                errorBuilder: (context, error, stackTrace) {
                  return Row(
                    children: [
                      Expanded(
                        child: Container(color: const Color(0xFFD32F2F)),
                      ),
                      Expanded(
                        child: Container(
                          color: const Color(0xFFFBC02D),
                          child: const Center(
                            child: Icon(
                              Icons.flag_rounded,
                              size: 64,
                              color: Colors.black87,
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Container(color: const Color(0xFF0D47A1)),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),

        // ३. माथिल्लो मुख्य पेज सामग्री (Content)
        child,
      ],
    );
  }
}
