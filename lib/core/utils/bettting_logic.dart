class BetttingLogic {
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