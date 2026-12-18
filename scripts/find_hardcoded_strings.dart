import 'dart:io';
import 'package:analyzer/dart/analysis/utilities.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/source/line_info.dart';

// Named parameters whose string values are usually user-facing.
const uiParams = {
  'text',
  'title',
  'subtitle',
  'label',
  'labelText',
  'hintText',
  'hint',
  'helperText',
  'errorText',
  'tooltip',
  'semanticLabel',
  'content',
  'message',
  'msg',
  'description',
  'buttonText',
};

// Widgets/functions whose FIRST positional argument is user-facing.
const uiCalls = {'Text', 'SelectableText', 'Tab', 'showToast', 'AutoSizeText'};

final letters = RegExp(r'\p{L}', unicode: true);

class Finder extends RecursiveAstVisitor<void> {
  Finder(this.file, this.lines);
  final String file;
  final LineInfo lines;
  int count = 0;

  @override
  void visitSimpleStringLiteral(SimpleStringLiteral node) {
    if (letters.hasMatch(node.value)) _check(node);
  }

  @override
  void visitStringInterpolation(StringInterpolation node) {
    final hasText = node.elements.whereType<InterpolationString>().any(
      (e) => letters.hasMatch(e.value),
    );
    if (hasText) _check(node);
    super.visitStringInterpolation(node);
  }

  void _check(StringLiteral node) {
    final parent = node.parent;
    String? reason;

    if (parent is NamedExpression &&
        uiParams.contains(parent.name.label.name)) {
      reason = '${parent.name.label.name}:';
    } else if (parent is ArgumentList &&
        parent.arguments.isNotEmpty &&
        identical(parent.arguments.first, node)) {
      final call = parent.parent;
      final name = call is MethodInvocation
          ? call.methodName.name
          : call is InstanceCreationExpression
          ? call.constructorName.type.toSource()
          : null;
      if (name != null && uiCalls.contains(name)) reason = '$name(...)';
    }

    if (reason != null) {
      final line = lines.getLocation(node.offset).lineNumber;
      print('$file:$line  [$reason]  ${node.toSource()}');
      count++;
    }
  }
}

void main(List<String> args) {
  final root = Directory(args.isEmpty ? 'lib' : args.first);
  var total = 0;

  for (final f in root.listSync(recursive: true).whereType<File>()) {
    final p = f.path;
    if (!p.endsWith('.dart')) continue;
    if (p.endsWith('.g.dart') ||
        p.endsWith('.freezed.dart') ||
        p.contains('home_page') ||
        p.contains('test_widget_page') ||
        p.contains('widget_showcase') ||
        p.contains('app_localizations') ||
        p.contains('l10n'))
      continue;

    final result = parseString(
      content: f.readAsStringSync(),
      path: p,
      throwIfDiagnostics: false,
    );
    final finder = Finder(p, result.lineInfo);
    result.unit.accept(finder);
    total += finder.count;
  }

  print('\n$total hardcoded string(s) found');
  exit(total == 0 ? 0 : 1); // non-zero exit lets you use it in CI
}
