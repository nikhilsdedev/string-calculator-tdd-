import 'package:test/test.dart';
import '../lib/string_calculator.dart';

void main() {
  test('empty string returns 0', () {
    final calculator = StringCalculator();
    expect(calculator.add(''), 0);
  });
  test('single number returns itself', () {
  final calculator = StringCalculator();
  expect(calculator.add('5'), 5);
});
  test('two comma separated numbers return sum', () {
  final calculator = StringCalculator();
  expect(calculator.add('1,2'), 3);
});
test('multiple numbers return sum', () {
  final calculator = StringCalculator();
  expect(calculator.add('1,2,3,4'), 10);
});
test('multiple numbers return sum', () {
  final calculator = StringCalculator();
  expect(calculator.add('1,2,3,4'), 10);
});
test('newline works as delimiter', () {
  final calculator = StringCalculator();
  expect(calculator.add('1\n2,3'), 6);
});
test('custom delimiter is supported', () {
  final calculator = StringCalculator();
  expect(calculator.add('//;\n1;2'), 3);
});
test('negative numbers throw exception', () {
  final calculator = StringCalculator();
  expect(() => calculator.add('-1,2'), throwsException);
});
test('exception lists all negative numbers', () {
  final calculator = StringCalculator();
  expect(
    () => calculator.add('-1,-3'),
    throwsA(predicate((e) =>
        e.toString().contains('negative numbers not allowed -1,-3'))),
  );
});
test('numbers greater than 1000 are ignored', () {
  final calculator = StringCalculator();
  expect(calculator.add('2,1001'), 2);
});




}