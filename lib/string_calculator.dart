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

final values =
    numbersPart.split(RegExp(delimiter)).map(int.parse).toList();
    final filtered = values.where((n) => n <= 1000).toList();
return _sum(filtered);



  //return _sum(values);

}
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