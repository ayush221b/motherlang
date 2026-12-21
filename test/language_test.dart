import 'package:motherlang/motherlang.dart';
import 'package:test/test.dart';

final language = LanguageDefinition(
  variableDeclarationKeyword: 'let',
  whileLoopKeyword: 'weekly sprint',
  ifConditionKeyWord: 'if',
  elseIfConditionKeyword: 'else if',
  elseConditionKeyword: 'else',
  printKeyword: 'say',
  trueBooleanKeyword: 'yes',
  falseBooleanKeyword: 'no',
  logicalNotKeyword: 'not',
);

List<Token> scan(String source, [LanguageDefinition? definition]) =>
    Lexer(input: source, languageDefinition: definition ?? language).tokenize();

String run(String program) =>
    Interpreter().interpret(Parser(scan(program)).parse());

void main() {
  test('a keyword can be a prefix of a variable', () {
    expect(run('let letter = 3; say letter;'), '3.00\n');
  });
  test('longest keyword wins and strings support both quotes', () {
    expect(
        run('''if (no) {say "wrong";} else if (yes) {say 'chai';} else {say "none";}'''),
        'chai\n');
  });
  test('a loop runs with a multiword keyword', () {
    expect(run('let n = 0; weekly sprint (n < 2) { say n; let n = n + 1; }'),
        '0.00\n1.00\n');
  });
  test('empty or conflicting keywords fail before scanning', () {
    for (final key in ['', '   ', 'if', '+']) {
      expect(() => scan('let x = 1;', language.copyWith(printKeyword: key)),
          throwsArgumentError);
    }
  });
  test('malformed source gets an error at the point of failure', () {
    for (final source in [
      '@later',
      'say "missing\n;',
      'let n = ',
      'say 4',
      'if (yes) {say 4;'
    ]) {
      expect(() => run(source), throwsFormatException, reason: source);
    }
  });
}
