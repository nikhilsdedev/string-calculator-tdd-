class StringCalculator {
  //int add(String numbers) => numbers.isEmpty ? 0 : 0;
int add(String numbers) {
  if (numbers.isEmpty) return 0;
String delimiter = ',|\n';
String numbersPart = numbers;

if (numbers.startsWith('//')) {
  delimiter = RegExp.escape(numbers[2]);
  numbersPart = numbers.substring(4);
}

final values = _extractNumbers(numbers, delimiter);
_validateNegatives(values);

    final filtered = values.where((n) => n <= 1000).toList();
return _sum(filtered);



  //return _sum(values);

}
}
List<int> _extractNumbers(String input, String delimiter) {
  final numbersPart = input.startsWith('//')
      ? input.substring(input.indexOf('\n') + 1)
      : input;

  return numbersPart
      .split(RegExp(delimiter))
      .where((s) => s.isNotEmpty)
      .map(int.parse)
      .toList();
}
List<String> _split(String input) =>
    input.replaceAll('\n', ',').split(',');
int _sum(List<int> values) =>
    values.fold(0, (sum, n) => sum + n);
    String _extractDelimiter(String input) {
  if (input.startsWith('//')) {
    return RegExp.escape(input[2]); 
  }
  return ',|\n';
}
void _validateNegatives(List<int> values) {
  final negatives = values.where((n) => n < 0).toList();
  if (negatives.isNotEmpty) {
    throw Exception(
      'negative numbers not allowed ${negatives.join(',')}',
    );
  }
}