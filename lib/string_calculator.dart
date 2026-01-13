class StringCalculator {
  //int add(String numbers) => numbers.isEmpty ? 0 : 0;
int add(String numbers) {
  if (numbers.isEmpty) return 0;
  final parts = numbers.split(',');
 final values = parts.map(int.parse).toList();
 //return values.reduce((a, b) => a + b);
  return _sum(values);

}
}
int _sum(List<int> values) =>
    values.fold(0, (sum, n) => sum + n);