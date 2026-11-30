/// राष्ट्रिय प्रजातन्त्र पार्टी — कमल बजार नगरपालिका वडा नं. ६ प्रवास सम्पर्क समिति
/// प्रस्तावित विधानका मुख्य धारा र आधिकारिक विवरणहरू समेटिएको कोर कन्स्ट्यान्ट फाइल

class AppConstants {
  AppConstants._();

  // १. संस्थाको आधिकारिक परिचय (धारा १ र २)
  static const String greeting = 'जय राष्ट्रवाद ! 🇳🇵';
  static const String partyName = 'राष्ट्रिय प्रजातन्त्र पार्टी';
  static const String committeeName =
      'कमल बजार नगरपालिका वडा नं. ६ प्रवास सम्पर्क समिति';
  static const String appTitle = 'राप्रपा प्रवास समिति — कमल बजार ६';

  // २. सांगठनिक तथा कार्यकाल सम्बन्धी व्यवस्था (धारा ६ र २८)
  static const int committeeTenureYears = 3; // ३ वर्षे कार्यकाल
  static const List<String> officialDesignations = [
    'अध्यक्ष',
    'उपाध्यक्ष',
    'सचिव',
    'संयुक्त सचिव',
    'कोषाध्यक्ष',
    'प्रवक्ता',
    'विभागीय प्रमुख',
    'सदस्य',
  ];

  // ३. आर्थिक, योगदान तथा निर्वाचन सहयोग नियम (धारा १०, २०, २४)
  static const double monthlyContributionINR = 200.0; // मासिक भारु २००
  static const String currencySymbol = 'भारु (INR)';
  static const int maxElectionSupportPercent = 80; // अधिकतम ८०% सहयोग सीमा

  // ४. भर्चुअल बैठक तथा २४x७ अडियो/भिडियो कलिङ (धारा ५ र २२)
  static const String jitsiServerUrl = 'https://meet.jit.si';
  static const String weeklyMeetingRoomPrefix = 'RPP_Kamalbazar6_Saturday_Meeting';
  static const String open24x7AudioRoom = 'RPP_Kamalbazar6_24x7_Pravas_Chautari';

  // ५. आधिकारिक सम्पर्क तथा बैंक विवरण (पछि आधिकारिक जानकारी आएपछि यहाँ अपडेट गर्न सकिने)
  static const String officialPhone = 'आधिकारिक नम्बर छिट्टै अद्यावधिक गरिनेछ';
  static const String emergencyHelpline = 'आपत्कालीन सम्पर्क छिट्टै अद्यावधिक गरिनेछ';
  static const String officialEmail = 'kamalbazarrpp6@gmail.com';
  static const String officialBankDetails = 'कोषको आधिकारिक बैंक विवरण अद्यावधिक हुँदैछ';

  // ६. स्थानीय उत्पादन प्रवर्द्धन क्षेत्रहरू (धारा १७)
  static const List<String> localProductCategories = [
    'कृषि उत्पादन',
    'पशुपालन तथा दुग्धजन्य',
    'स्थानीय हस्तकला',
    'अन्य घरेलु उद्यम',
  ];
}
