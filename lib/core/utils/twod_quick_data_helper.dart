class TwodQuickDataHelper {
  static final List<String> brakes = [
    '0 ဘရိတ်', '1 ဘရိတ်', '2 ဘရိတ်', '3 ဘရိတ်', '4 ဘရိတ်',
    '5 ဘရိတ်', '6 ဘရိတ်', '7 ဘရိတ်', '8 ဘရိတ်', '9 ဘရိတ်',
  ];

  static final List<String> specials = [
    'ပါဝါ', 'နက္ခတ်', 'ညီအစ်ကို', 'အပူး', 'မပူး', 'စုံစုံ', 'စုံမ', 'မစုံ', 'မမ',
  ];

  static final List<String> patThees = [
    '0 ပတ်', '1 ပတ်', '2 ပတ်', '3 ပတ်', '4 ပတ်',
    '5 ပတ်', '6 ပတ်', '7 ပတ်', '8 ပတ်', '9 ပတ်',
  ];

  static final List<String> hteiks = [
    '0 ထိပ်', '1 ထိပ်', '2 ထိပ်', '3 ထိပ်', '4 ထိပ်',
    '5 ထိပ်', '6 ထိပ်', '7 ထိပ်', '8 ထိပ်', '9 ထိပ်',
  ];

  static final List<String> nauts = [
    '0 နောက်', '1 နောက်', '2 နောက်', '3 နောက်', '4 နောက်',
    '5 နောက်', '6 နောက်', '7 နောက်', '8 နောက်', '9 နောက်',
  ];

  static List<String> generateNumbers({
    required List<String> selectedBrakes,
    required List<String> selectedSpecials,
    required List<String> selectedPatThees,
    required List<String> selectedHteiks,
    required List<String> selectedNauts,
  }) {
    List<String> results = [];
    
    // ဘာတစ်ခုမှ မရွေးထားရင် အလွတ်ပဲ ပြန်မယ်
    if (selectedBrakes.isEmpty && 
        selectedSpecials.isEmpty && 
        selectedPatThees.isEmpty && 
        selectedHteiks.isEmpty && 
        selectedNauts.isEmpty) {
      return results;
    }

    for (int i = 0; i <= 99; i++) {
      String numStr = i.toString().padLeft(2, '0');
      int d1 = int.parse(numStr[0]);
      int d2 = int.parse(numStr[1]);
      int sum = (d1 + d2) % 10;

      // ၁။ ဘရိတ် စစ်ဆေးခြင်း (ရွေးထားတာ ရှိမှ စစ်မည်)
      bool matchBrake = selectedBrakes.isNotEmpty && selectedBrakes.any((brake) {
        int bVal = int.parse(brake.replaceAll(RegExp(r'[^0-9]'), ''));
        return sum == bVal;
      });

      // ၂။ အထူး စစ်ဆေးခြင်း (ရွေးထားတာ ရှိမှ စစ်မည်)
      bool matchSpecial = selectedSpecials.isNotEmpty && selectedSpecials.any((special) {
        switch (special) {
          case 'ပါဝါ': 
            return (d1 == 0 && d2 == 5) || (d1 == 5 && d2 == 0) ||
                   (d1 == 1 && d2 == 6) || (d1 == 6 && d2 == 1) ||
                   (d1 == 2 && d2 == 7) || (d1 == 7 && d2 == 2) ||
                   (d1 == 3 && d2 == 8) || (d1 == 8 && d2 == 3) ||
                   (d1 == 4 && d2 == 9) || (d1 == 9 && d2 == 4);
          case 'နက္ခတ်': 
            return (d1 == 0 && d2 == 7) || (d1 == 7 && d2 == 0) ||
                   (d1 == 1 && d2 == 8) || (d1 == 8 && d2 == 1) ||
                   (d1 == 2 && d2 == 4) || (d1 == 4 && d2 == 2) ||
                   (d1 == 3 && d2 == 5) || (d1 == 5 && d2 == 3) ||
                   (d1 == 6 && d2 == 9) || (d1 == 9 && d2 == 6);
          case 'ညီအစ်ကို': 
            return (d1 - d2).abs() == 1 || (d1 == 0 && d2 == 9) || (d1 == 9 && d2 == 0);
          case 'အပူး': 
            return d1 == d2;
          case 'မပူး': 
            return d1 != d2;
          case 'စုံစုံ': 
            return d1 % 2 == 0 && d2 % 2 == 0;
          case 'စုံမ': 
            return d1 % 2 == 0 && d2 % 2 != 0;
          case 'မစုံ': 
            return d1 % 2 != 0 && d2 % 2 == 0;
          case 'မမ': 
            return d1 % 2 != 0 && d2 % 2 != 0;
          default:
            return false;
        }
      });

      // ၃။ ပတ်သီး စစ်ဆေးခြင်း (ရွေးထားတာ ရှိမှ စစ်မည်)
      bool matchPatThee = selectedPatThees.isNotEmpty && selectedPatThees.any((patThee) {
        int pVal = int.parse(patThee.replaceAll(RegExp(r'[^0-9]'), ''));
        return d1 == pVal || d2 == pVal;
      });

      // ၄။ ထိပ် စစ်ဆေးခြင်း (ရွေးထားတာ ရှိမှ စစ်မည်)
      bool matchHteik = selectedHteiks.isNotEmpty && selectedHteiks.any((hteik) {
        int hVal = int.parse(hteik.replaceAll(RegExp(r'[^0-9]'), ''));
        return d1 == hVal;
      });

      // ၅။ နောက် စစ်ဆေးခြင်း (ရွေးထားတာ ရှိမှ စစ်မည်)
      bool matchNaut = selectedNauts.isNotEmpty && selectedNauts.any((naut) {
        int nVal = int.parse(naut.replaceAll(RegExp(r'[^0-9]'), ''));
        return d2 == nVal;
      });

      // ပြင်ဆင်လိုက်သော Logic: 
      // Category တွေထဲက တစ်ခုခုနဲ့ ကိုက်ညီတာနဲ့ result ထဲ ထည့်မယ် (OR condition)
      // Loop က တစ်ပတ်ပဲ ပတ်တာဖြစ်လို့ ဂဏန်းတွေ ထပ်နေမှာလည်း ပူစရာမလိုတော့ပါဘူး။
      if (matchBrake || matchSpecial || matchPatThee || matchHteik || matchNaut) {
        results.add(numStr);
      }
    }
    return results;
  }
}