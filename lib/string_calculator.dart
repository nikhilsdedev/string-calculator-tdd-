class StringCalculator {
  //int add(String numbers) => numbers.isEmpty ? 0 : 0;
  int add(String numbers) {
  if (numbers.isEmpty) return 0;
  return int.parse(numbers);
}
}