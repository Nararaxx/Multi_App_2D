class BetttingLogic {
  
  // ထိပ်/ပါ Logic
  static List<String> generateHteikNumbers(String input) {
    if (input.isEmpty) return [];
    // တူညီတဲ့ ဂဏန်းတွေကို ဖယ်ထုတ်မယ်
    List<String> uniqueChars = input.split('').toSet().toList();
    List<String> results = [];
    // User ပေးလိုက်တဲ့ ထိပ်စီးဂဏန်းတစ်ခုချင်းစီအတွက်
    for (String hteik in uniqueChars) {
      // ၀ မှ ၉ အထိ နောက်မြီးဂဏန်းတွေနဲ့ တွဲမယ်
      for (int i = 0; i <= 9; i++) {
        results.add("$hteik$i");
      }
    }

    return results;
  }

  // အပူးမပါတဲ့ ခွေ Logic
  static List<String> generateKhwayNumbersWithoutPairs(String input) {
    if (input.isEmpty) return [];
    List<String> uniqueChars = input.split('').toSet().toList();
    List<String> results = [];

    for (String first in uniqueChars) {
      for (String second in uniqueChars) {
        if (first == second) continue; // အပူးတွေကို ဖယ်ထုတ်ခြင်း
        results.add("$first$second");
      }
    }
    return results;
  }

  // (ခွေ/ပူး) Logic
  static List<String> generateKhwayNumbers(String input) {
    if (input.isEmpty) return [];

    // input ထဲမှာ ဂဏန်းတူတာတွေ ပါနေရင် ဖယ်ထုတ်ပစ်ဖို့ (ဥပမာ "112" ဖြစ်နေရင် "12" ပဲ ယူမယ်)
    List<String> uniqueChars = input.split('').toSet().toList();
    List<String> results = [];

    // ပထမဂဏန်း (ဆယ်ဂဏန်းနေရာ) အတွက် ပတ်မယ်
    for (String first in uniqueChars) {
      // ဒုတိယဂဏန်း (ခုဂဏန်းနေရာ) အတွက် ပတ်မယ်
      for (String second in uniqueChars) {
        results.add("$first$second");
      }
    }

    return results;
  }

  static List<String> generate2DPermutations(String number) {
    if (number.length != 2) return [number];

    List<String> permutations = [];
    List<String> chars = number.split('');

    void permute(int index) {
      if (index == chars.length - 1) {
        permutations.add(chars.join());
        return;
      }
      for (int i = index; i < chars.length; i++) {
        _swap(chars, index, i);
        permute(index + 1);
        _swap(chars, index, i);
      }
    }

    permute(0);
    return permutations.toSet().toList();
  }

  static List<String> generatePermutations(String number) {
    if (number.length != 3) return [number];
    
    List<String> permutations = [];
    List<String> chars = number.split('');
    
    void permute(int index) {
      if (index == chars.length - 1) {
        permutations.add(chars.join());
        return;
      }
      for (int i = index; i < chars.length; i++) {
        _swap(chars, index, i);
        permute(index + 1);
        _swap(chars, index, i);
      }
    }
    
    permute(0);
    return permutations.toSet().toList();
  }

  static void _swap(List<String> chars, int i, int j) {
    var temp = chars[i];
    chars[i] = chars[j];
    chars[j] = temp;
  }
}