# Motherlang

I wanted to write code in my mother tongue. Then I realised the same interpreter could also run a language where a while loop is called `weekly sprint`.

[Try the playground](https://motherlang-playground.web.app/) · [Package on pub.dev](https://pub.dev/packages/motherlang) · [Fibonacci example](example/motherlang_example.dart)

## Write a language in Dart

```sh
dart pub add motherlang
```

```dart
import 'package:motherlang/motherlang.dart';

void main() {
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
  final tokens = Lexer(
    input: 'let n = 0; weekly sprint (n < 3) { say n; let n = n + 1; }',
    languageDefinition: language,
  ).tokenize();
  Interpreter().interpret(Parser(tokens).parse());
}
```

The program prints `0.00`, `1.00` and `2.00` on separate lines. Change `printKeyword` to `बोलो` and replace `say` in the program. The lexer maps your vocabulary to tokens, so the parser and interpreter stay the same.

Keywords must be distinct, nonempty and different from the built-in operators. Multiword keywords use literal spaces. Identifiers use ASCII letters, digits and underscores, starting with a letter or underscore.

Motherlang is a small interpreter for experimenting with syntax. Programs run synchronously and can loop indefinitely. Use examples you control.

```sh
dart pub get
dart test
dart run example/motherlang_example.dart
```
