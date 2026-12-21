import 'package:motherlang/src/language_definition.dart';

enum TokenType {
  variableDeclaration,
  number,
  string,
  identifier,
  whileLoop,
  ifCondition,
  elseIfCondition,
  elseCondition,
  print,
  trueBoolean,
  falseBoolean,
  logicalNot,
  logicalOr,
  logicalAnd,
  greaterThan,
  lessThan,
  greaterThanOrEqual,
  lessThanOrEqual,
  equals,
  plus,
  minus,
  multiply,
  divide,
  modulo,
  equal,
  leftBrace,
  rightBrace,
  leftParen,
  rightParen,
  semicolon
}

class Token {
  final TokenType type;
  final String value;

  Token(this.type, this.value);
}

class Lexer {
  final String input;
  final LanguageDefinition languageDefinition;

  int _position = 0;
  int _start = 0;

  List<Token> tokens = [];

  Lexer({
    required this.input,
    required this.languageDefinition,
  });

  List<Token> tokenize() {
    _skipWhitespace();

    while (_position < input.length) {
      _start = _position;

      if (_matchKeyword()) {
        // Keyword matching - already implemented
      } else if (_matchNumber()) {
        tokens.add(Token(TokenType.number, _extractString()));
      } else if (_matchString()) {
        tokens.add(Token(TokenType.string, _extractString()));
      } else if (_matchIdentifier()) {
        tokens.add(Token(TokenType.identifier, _extractString()));
      } else {
        throw FormatException('Unexpected character', input, _position);
      }

      _skipWhitespace();
    }

    return tokens;
  }

  late final _keywords = _buildKeywords();
  static final _identifier = RegExp(r'[a-zA-Z_][a-zA-Z0-9_]*');
  static final _word = RegExp(r'[a-zA-Z0-9_]');

  List<MapEntry<String, TokenType>> _buildKeywords() {
    final keywords = {
      languageDefinition.variableDeclarationKeyword:
          TokenType.variableDeclaration,
      languageDefinition.whileLoopKeyword: TokenType.whileLoop,
      languageDefinition.ifConditionKeyWord: TokenType.ifCondition,
      languageDefinition.elseIfConditionKeyword: TokenType.elseIfCondition,
      languageDefinition.elseConditionKeyword: TokenType.elseCondition,
      languageDefinition.printKeyword: TokenType.print,
      languageDefinition.trueBooleanKeyword: TokenType.trueBoolean,
      languageDefinition.falseBooleanKeyword: TokenType.falseBoolean,
      languageDefinition.logicalNotKeyword: TokenType.logicalNot,
      "||": TokenType.logicalOr,
      "&&": TokenType.logicalAnd,
      ">=": TokenType.greaterThanOrEqual,
      "<=": TokenType.lessThanOrEqual,
      "==": TokenType.equals,
      ">": TokenType.greaterThan,
      "<": TokenType.lessThan,
      "+": TokenType.plus,
      "-": TokenType.minus,
      "*": TokenType.multiply,
      "/": TokenType.divide,
      "%": TokenType.modulo,
      "=": TokenType.equal,
      "{": TokenType.leftBrace,
      "}": TokenType.rightBrace,
      "(": TokenType.leftParen,
      ")": TokenType.rightParen,
      ";": TokenType.semicolon,
      // ... Add more keywords in the future, or make more customisable
    };

    if (keywords.keys.any((word) => word.trim().isEmpty)) {
      throw ArgumentError(
          'Keywords must contain at least one visible character.');
    }
    if (keywords.length != TokenType.values.length - 3) {
      throw ArgumentError(
          'Keywords must be distinct from each other and operators.');
    }
    // Prefer "else if" over "else" and ">=" over ">".
    return keywords.entries.toList()
      ..sort((a, b) => b.key.length.compareTo(a.key.length));
  }

  bool _matchKeyword() {
    for (final entry in _keywords) {
      if (_tryMatch(entry.key)) {
        tokens.add(Token(entry.value, entry.key));
        return true;
      }
    }
    return false;
  }

  bool _tryMatch(String pattern) {
    if (input.startsWith(pattern, _position)) {
      final end = _position + pattern.length;
      if (end < input.length &&
          _word.hasMatch(pattern[pattern.length - 1]) &&
          _word.hasMatch(input[end])) {
        return false;
      }
      _position = end;
      return true;
    }
    return false;
  }

  bool _matchNumber() {
    int start = _position; // Store starting position

    while (_position < input.length && _isDigit(input.codeUnitAt(_position))) {
      _position++;
    }

    // Optional decimal part
    if ((_position) < input.length && (input[_position] == '.')) {
      _position++;
      while (
          _position < input.length && _isDigit(input.codeUnitAt(_position))) {
        _position++;
      }
    }

    if (_position > start) {
      // Did we match any digits?
      return true;
    }

    return false;
  }

  // Helper function to check for a digit character
  bool _isDigit(int charCode) => charCode >= 48 && charCode <= 57;

  bool _matchString() {
    if (input.codeUnitAt(_position) == 34 ||
        input.codeUnitAt(_position) == 39) {
      final quoteChar = input.codeUnitAt(_position);
      _position++;

      while (_position < input.length &&
          input.codeUnitAt(_position) != quoteChar &&
          input.codeUnitAt(_position) != 10) {
        // Check for newline (\n)
        _position++;
      }

      // Check for unterminated string
      if (_position >= input.length ||
          input.codeUnitAt(_position) != quoteChar) {
        throw FormatException('Unterminated string', input, _start);
      }

      _position++; // Move past the closing quote
      return true;
    }
    return false;
  }

  bool _matchIdentifier() {
    final match = _identifier.matchAsPrefix(input, _position);
    if (match != null) {
      _position += match.group(0)!.length;
      return true;
    }
    return false;
  }

  void _skipWhitespace() {
    while (_position < input.length && input[_position].codeUnitAt(0) <= 32) {
      _position++;
    }
  }

  String _extractString() {
    var stringValue = input.substring(_start, _position);
    if (stringValue.startsWith('"') || stringValue.startsWith("'")) {
      stringValue = stringValue.substring(1, stringValue.length - 1);
    }
    return stringValue;
  }
}
