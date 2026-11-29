class AppStrings {
  // ==========================================
  // १. भाषेचे इंजिन (Multi-Language Engine)
  // ==========================================
  static String currentLanguage = 'en'; // डिफॉल्ट English

  static final Map<String, Map<String, String>> _localizedValues = {
    'en': {
      'buyLocal': 'Buy Local',
      'sellLocal': 'Sell Local',
      'earnRewards': 'Earn Rewards',
      'winLucky': 'Win Lucky Draw',
      'chooseLanguage': 'Choose Language',
      'continueText': 'Continue',
      'buyer': 'Buyer / Customer',
      'seller': 'Seller / Shop Owner',
      'welcomeToAmole': 'Welcome to AMOLE!',
      'english': 'English',
      'hindi': 'हिंदी',
      'marathi': 'मराठी',
      'tamil': 'தமிழ்',
      'kannada': 'ಕನ್ನಡ',
      'malayalam': 'മലയാളം',
      'gujarati': 'ગુજરાતી',
      'bengali': 'বাংলা',
    },
    'hi': {
      'buyLocal': 'स्थानिक खरेदी करें',
      'sellLocal': 'स्थानिक बेचें',
      'earnRewards': 'इनाम कमाएं',
      'winLucky': 'लकी ड्रॉ जीतें',
      'chooseLanguage': 'भाषा चुनें',
      'continueText': 'जारी रखें',
      'buyer': 'खरीदार / ग्राहक',
      'seller': 'विक्रेता / दुकान मालिक',
      'welcomeToAmole': 'AMOLE में आपका स्वागत है!',
      'english': 'English',
      'hindi': 'हिंदी',
      'marathi': 'मराठी',
      'tamil': 'தமிழ்',
      'kannada': 'ಕನ್ನಡ',
      'malayalam': 'മലയാളം',
      'gujarati': 'ગુજરાતી',
      'bengali': 'বাংলা',
    },
    'mr': {
      'buyLocal': 'लोकल खरेदी करा',
      'sellLocal': 'लोकल विक्री करा',
      'earnRewards': 'रिवॉर्ड्स मिळवा',
      'winLucky': 'लकी ड्रॉ जिंका',
      'chooseLanguage': 'भाषा निवडा',
      'continueText': 'पुढे जा',
      'buyer': 'खरेदीदार / ग्राहक',
      'seller': 'विक्रेता / दुकानदार',
      'welcomeToAmole': 'AMOLE मध्ये आपले स्वागत आहे!',
      'english': 'English',
      'hindi': 'हिंदी',
      'marathi': 'मराठी',
      'tamil': 'தமிழ்',
      'kannada': 'ಕನ್ನಡ',
      'malayalam': 'മലയാളം',
      'gujarati': 'ગુજરાતી',
      'bengali': 'বাংলা',
    },
    'ta': {
      'buyLocal': 'உள்ளூர் வாங்க',
      'sellLocal': 'உள்ளூர் விற்க',
      'earnRewards': 'பரிசுகளைப் பெறுங்கள்',
      'winLucky': 'லக்கி டிரா வெல்லுங்கள்',
      'chooseLanguage': 'மொழியைத் தேர்ந்தெடுக்கவும்',
      'continueText': 'தொடரவும்',
      'buyer': 'வாங்குபவர் / வாடிக்கையாளர்',
      'seller': 'விற்பனையாளர் / கடை உரிமையாளர்',
      'welcomeToAmole': 'AMOLE க்கு வருக!',
      'english': 'English',
      'hindi': 'हिंदी',
      'marathi': 'मराठी',
      'tamil': 'தமிழ்',
      'kannada': 'ಕನ್ನಡ',
      'malayalam': 'മലയാളം',
      'gujarati': 'ગુજરાતી',
      'bengali': 'বাংলা',
    },
    'kn': {
      'buyLocal': 'ಸ್ಥಳೀಯ ಖರೀದಿಸಿ',
      'sellLocal': 'ಸ್ಥಳೀಯ ಮಾರಾಟ ಮಾಡಿ',
      'earnRewards': 'ಬಹುಮಾನಗಳನ್ನು ಗಳಿಸಿ',
      'winLucky': 'ಲಕ್ಕಿ ಡ್ರಾ ಗೆಲ್ಲಿ',
      'chooseLanguage': 'ಭಾಷೆ ಆಯ್ಕೆಮಾಡಿ',
      'continueText': 'ಮುಂದುವರಿಸಿ',
      'buyer': 'ಖರೀದಿದಾರ / ಗ್ರಾಹಕ',
      'seller': 'ಮಾರಾಟಗಾರ / ಅಂಗಡಿ ಮಾಲೀಕರು',
      'welcomeToAmole': 'AMOLE ಗೆ ಸ್ವಾಗತ!',
      'english': 'English',
      'hindi': 'हिंदी',
      'marathi': 'मराठी',
      'tamil': 'தமிழ்',
      'kannada': 'ಕನ್ನಡ',
      'malayalam': 'മലയാളം',
      'gujarati': 'ગુજરાતી',
      'bengali': 'বাংলা',
    },
    'ml': {
      'buyLocal': 'പ്രാദേശികമായി വാങ്ങുക',
      'sellLocal': 'പ്രാദേശികമായി വിൽക്കുക',
      'earnRewards': 'സമ്മാനങ്ങൾ നേടുക',
      'winLucky': 'ലക്കി ഡ്രോ നേടുക',
      'chooseLanguage': 'ഭാഷ തിരഞ്ഞെടുക്കുക',
      'continueText': 'തുടരുക',
      'buyer': 'വാങ്ങുന്നയാൾ / ഉപഭോക്താവ്',
      'seller': 'വിൽപ്പനക്കാരൻ / കട ഉടമ',
      'welcomeToAmole': 'AMOLE ലേക്ക് സ്വാഗതം!',
      'english': 'English',
      'hindi': 'हिंदी',
      'marathi': 'मराठी',
      'tamil': 'தமிழ்',
      'kannada': 'ಕನ್ನಡ',
      'malayalam': 'മലയാളം',
      'gujarati': 'ગુજરાતી',
      'bengali': 'বাংলা',
    },
    'gu': {
      'buyLocal': 'સ્થાનિક ખરીદો',
      'sellLocal': 'સ્થાનિક વેચો',
      'earnRewards': 'ઈનામ મેળવો',
      'winLucky': 'લકી ડ્રો જીતો',
      'chooseLanguage': 'ભાષા પસંદ કરો',
      'continueText': 'આગળ વધો',
      'buyer': 'ખરીદનાર / ગ્રાહક',
      'seller': 'વિક્રેતા / દુકાન માલિક',
      'welcomeToAmole': 'AMOLE માં આપનું સ્વાગત છે!',
      'english': 'English',
      'hindi': 'हिंदी',
      'marathi': 'मराठी',
      'tamil': 'தமிழ்',
      'kannada': 'ಕನ್ನಡ',
      'malayalam': 'മലയാളം',
      'gujarati': 'ગુજરાતી',
      'bengali': 'বাংলা',
    },
    'bn': {
      'buyLocal': 'স্থানীয় কিনুন',
      'sellLocal': 'স্থানীয় বিক্রি করুন',
      'earnRewards': 'পুরষ্কার অর্জন করুন',
      'winLucky': 'লাকি ড্র জিতুন',
      'chooseLanguage': 'ভাষা চয়ন করুন',
      'continueText': 'এগিয়ে যান',
      'buyer': 'ক্রেতা / গ্রাহক',
      'seller': 'বিক্রেতা / দোকান মালিক',
      'welcomeToAmole': 'AMOLE-এ আপনাকে স্বাগতম!',
      'english': 'English',
      'hindi': 'हिंदी',
      'marathi': 'मराठी',
      'tamil': 'தமிழ்',
      'kannada': 'ಕನ್ನಡ',
      'malayalam': 'മലയാളം',
      'gujarati': 'ગુજરાતી',
      'bengali': 'বাংলা',
    },
  };

  // हे फंक्शन सध्याच्या भाषेनुसार शब्द देईल
  static String get(String key) {
    return _localizedValues[currentLanguage]?[key] ?? _localizedValues['en']![key] ?? key;
  }

  // ==========================================
  // २. तुझे जुने कोड (जेणेकरून इतर स्क्रीन्स खराब होणार नाहीत)
  // ==========================================
  static const String appName = 'AMOLE';
  static const String tagline = 'माझा पैसा माझ्या खिशात,\nआपल्या लोकांचा आपला बाजार';

  static const String buyLocal = 'Buy Local';
  static const String buyLocalSub = 'Support Local Business';
  static const String sellLocal = 'Sell Local';
  static const String sellLocalSub = 'Grow Your Business';
  static const String earnRewards = 'Earn Rewards';
  static const String earnRewardsSub = 'Get Loyalty & Cashback';
  static const String winLucky = 'Win Lucky Draw';
  static const String winLuckySub = 'Exciting Prizes';

  static const String welcomeTo = 'Welcome to';
  static const String chooseLanguage = 'Choose Language';
  static const String marathi = 'मराठी';
  static const String hindi = 'हिंदी';
  static const String english = 'English';
  static const String continueText = 'Continue';
  static const String nextText = 'Next';
  static const String skipText = 'Skip';
  static const String mobileNumber = 'Mobile Number';
  static const String sendOTP = 'Send OTP';
  static const String verifyOTP = 'Verify OTP';
  static const String verifyAndContinue = 'Verify & Continue';
  static const String enterOTP = 'Enter OTP';
  static const String resendOTP = 'Resend OTP';
  static const String orContinueWith = 'Continue with';

  static const String selectRole = 'Select Your Role';
  static const String buyer = 'Buyer / Customer';
  static const String buyerSub = 'खरेदी करा आणि पैसे वाचवा';
  static const String seller = 'Seller / Shop Owner';
  static const String sellerSub = 'आपले दुकान डिजिटल करा';
  static const String franchise = 'Franchise';
  static const String franchiseSub = 'फ्रँचाइजी घ्या आणि कमवा';
  static const String channelPartner = 'Channel Partner';
  static const String channelPartnerSub = 'विस्तार करा आणि कमवा';

  static const String welcomeToAmole = 'Welcome to AMOLE!';
  static const String accountReady = 'तुमचे खाते यशस्वीरित्या तयार झाले. चला, सुरू करूया!';
  static const String goToHome = 'Go to Home';

  static const String termsAndConditions = 'Terms & Conditions';
  static const String agreeTerms = 'I agree to the Terms & Conditions';
  static const String agreePrivacy = 'I agree to the Privacy Policy';
  static const String agreeUpdates = 'I agree to receive Updates and Notifications';
  static const String agreeAndContinue = 'Agree & Continue';

  static const String stayUpdated = 'Stay Updated';
  static const String notificationDesc = 'Allow notifications to get order updates, offers, and important alerts.';
  static const String allowNotifications = 'Allow Notifications';
  static const String notNow = 'Not Now';
}