# Motherlang

I wanted to write code in my mother tongue. Somewhere along the way I realised I could also call a `while` loop a `weekly sprint`. At least this one ends.

![A program that uses weekly sprint as its loop keyword and say to print its counter produces 0.00, 1.00 and 2.00.](https://raw.githubusercontent.com/ayush221b/motherlang/7a0fbecd788a2dc7d85a16fa8bfae23736a3d66c/doc/weekly-sprint.png)

[Try the playground](https://motherlang-playground.web.app/) · [Fibonacci example](https://github.com/ayush221b/motherlang/blob/main/example/motherlang_example.dart) · [pub.dev](https://pub.dev/packages/motherlang)

## Write a language in Dart

```sh
dart pub add motherlang
```

Save this as `bin/sprint.dart`. The first half defines your keywords. The second half is a program written in your new language.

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

  const program = '''
    let n = 0;
    weekly sprint (n < 3) {
      say n;
      let n = n + 1;
    }
  ''';

  final tokens = Lexer(input: program, languageDefinition: language).tokenize();
  Interpreter().interpret(Parser(tokens).parse());
}
```

```sh
dart run bin/sprint.dart
```

```text
0.00
1.00
2.00
```

Now set `printKeyword` to `'बोलो'` and change `say n;` to `बोलो n;`. Run it again. Same numbers, different vocabulary.

## What happens under the hood?

| Stage | What it does |
| --- | --- |
| [Lexer](https://github.com/ayush221b/motherlang/blob/main/lib/src/lexer.dart) | Turns your keywords into tokens. `weekly sprint` becomes one loop token. `let` inside `letter` stays part of the identifier. |
| [Parser](https://github.com/ayush221b/motherlang/blob/main/lib/src/parser.dart) | Builds statements and expressions from those tokens. |
| [Interpreter](https://github.com/ayush221b/motherlang/blob/main/lib/src/interpreter.dart) | Runs the statements, prints each value and returns the output as a string. |

Choose distinct, nonempty keywords that don’t conflict with built-in operators. Spaces in a multiword keyword are literal. Variable names use ASCII letters, digits and underscores and start with a letter or underscore.

Programs run synchronously and a loop can run forever. Use code you control when embedding the interpreter.

## Run the repository example

The [Fibonacci program](https://github.com/ayush221b/motherlang/blob/main/example/motherlang_example.dart) uses `ai will replace` to declare a variable. You can decide what to call a boolean.

```sh
dart pub get
dart run example/motherlang_example.dart
dart test
```

[Language tests](https://github.com/ayush221b/motherlang/blob/main/test/language_test.dart) · [Changelog](https://github.com/ayush221b/motherlang/blob/main/CHANGELOG.md)
