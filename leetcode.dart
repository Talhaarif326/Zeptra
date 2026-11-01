class Solution {
  List<List<String>> groupAnagrams(List<String> strs) {
    Map<String, List<String>> hashMap = {};
    strs.forEach((word) {
      final sortedWord = (word.split("")..sort()).join("");
      if (hashMap.containsKey((sortedWord))) {
        hashMap[sortedWord]!.add(word);
      } else {
        hashMap[sortedWord] = [word];
      }
    });
    return hashMap.values.toList();
  }
}

void main() {
  final instance = Solution();
  final result = instance.groupAnagrams([
    "eat",
    "tea",
    "tan",
    "ate",
    "nat",
    "bat",
  ]);
  print(result);
}
