class StringCalculator {
  //int add(String numbers) => numbers.isEmpty ? 0 : 0;
int add(String numbers) {
  if (numbers.isEmpty) return 0;
//   final parts = numbers.split(',');
//  final values = parts.map(int.parse).toList();
 //return values.reduce((a, b) => a + b);
final normalized = numbers.replaceAll('\n', ',');
final values = normalized.split(',').map(int.parse).toList();
return _sum(values);

  //return _sum(values);

}
}
List<String> _split(String input) =>
    input.replaceAll('\n', ',').split(',');
int _sum(List<int> values) =>
    values.fold(0, (sum, n) => sum + n);