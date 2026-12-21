import 'dart:convert';
import 'dart:io';
import 'package:analyzer/dart/analysis/utilities.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/token.dart';
import 'package:analyzer/dart/ast/visitor.dart';

// ---- Tune these -----------------------------------------------------------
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
const uiCalls = {'Text', 'SelectableText', 'Tab', 'AutoSizeText', 'showToast'};

// Files to leave alone (substring match on the path).
const skipFiles = [
  'branch_list_page', 'product_list_page', 'tag_list_page', 'tag_page',
  '.g.dart', '.freezed.dart', 'l10n', 'app_localizations',
  'home_page', 'test_widget_page', 'widget_showcase',
  // add legacy folders here, e.g. r'ingredient\presentation',
];
// Strings that should stay hardcoded.
const skipTexts = {
  'English',
  'Tiếng Việt',
  'VN PAY',
  'COD',
  'This doesnt suppose to happen',
};

const arbPath = 'lib/l10n/app_en.arb';
const importLine = "l10n_ext.dart"; // file name of the extension from step 1
// ---------------------------------------------------------------------------

const reserved = {
  'continue',
  'default',
  'new',
  'null',
  'true',
  'false',
  'this',
  'is',
  'in',
  'do',
  'if',
  'else',
  'for',
  'switch',
  'case',
  'class',
  'final',
  'var',
  'void',
  'with',
  'return',
  'static',
  'const',
  'enum',
  'try',
  'while',
};
final letters = RegExp(r'\p{L}', unicode: true);

class Edit {
  Edit(this.start, this.end, this.text);
  final int start, end;
  final String text;
}

class Converted {
  Converted(this.icu, this.names, this.args);
  final String icu;
  final List<String> names, args;
}

final arb = <String, dynamic>{};
final keyByText = <String, String>{};
final manual = <String>[];

bool isUi(Expression node) {
  final p = node.parent;
  if (p is NamedExpression) return uiParams.contains(p.name.label.name);
  if (p is ArgumentList &&
      p.arguments.isNotEmpty &&
      identical(p.arguments.first, node)) {
    final c = p.parent;
    final name = c is MethodInvocation
        ? c.methodName.name
        : c is InstanceCreationExpression
        ? c.constructorName.type.toSource()
        : null;
    return name != null && uiCalls.contains(name);
  }
  return false;
}

class Finder extends RecursiveAstVisitor<void> {
  final nodes = <StringLiteral>[];
  @override
  void visitSimpleStringLiteral(SimpleStringLiteral node) {
    if (letters.hasMatch(node.value) && isUi(node)) nodes.add(node);
  }

  @override
  void visitStringInterpolation(StringInterpolation node) {
    final hasText = node.elements.whereType<InterpolationString>().any(
      (e) => letters.hasMatch(e.value),
    );
    if (hasText && isUi(node)) nodes.add(node);
    super.visitStringInterpolation(node);
  }
}

String placeholderName(Expression e, Set<String> used) {
  Expression x = e;
  if (x is MethodInvocation && x.argumentList.arguments.isNotEmpty) {
    final a = x.argumentList.arguments.first;
    x = a is NamedExpression ? a.expression : a;
  }
  String? n;
  if (x is SimpleIdentifier) {
    n = x.name;
  } else if (x is PrefixedIdentifier) {
    n = x.identifier.name;
  } else if (x is PropertyAccess) {
    n = x.propertyName.name;
  } else if (x is MethodInvocation) {
    n = x.methodName.name;
  }
  n = (n ?? 'value').replaceAll(RegExp(r'^_+'), '');
  if (n.isEmpty || reserved.contains(n)) n = 'value';
  n = n[0].toLowerCase() + n.substring(1);
  var u = n, i = 2;
  while (used.contains(u)) {
    u = '$n${i++}';
  }
  used.add(u);
  return u;
}

Converted? convert(StringLiteral n) {
  if (n is SimpleStringLiteral) {
    if (n.value.contains('{') || n.value.contains('}')) return null;
    return Converted(n.value, [], []);
  }
  if (n is StringInterpolation) {
    final b = StringBuffer();
    final names = <String>[], args = <String>[], used = <String>{};
    for (final el in n.elements) {
      if (el is InterpolationString) {
        if (el.value.contains('{') || el.value.contains('}')) return null;
        b.write(el.value);
      } else if (el is InterpolationExpression) {
        final name = placeholderName(el.expression, used);
        names.add(name);
        args.add("'\${${el.expression.toSource()}}'");
        b.write('{$name}');
      }
    }
    return Converted(b.toString(), names, args);
  }
  return null;
}

String makeKey(String text) {
  final words = text
      .replaceAll(RegExp(r'\{\w+\}'), ' ')
      .split(RegExp(r'[^A-Za-z0-9]+'))
      .where((w) => w.isNotEmpty)
      .take(4)
      .toList();
  if (words.isEmpty) return 'text';
  var k =
      words.first.toLowerCase() +
      words
          .skip(1)
          .map((w) => w[0].toUpperCase() + w.substring(1).toLowerCase())
          .join();
  if (RegExp(r'^[0-9]').hasMatch(k)) k = 'k$k';
  if (reserved.contains(k)) k = '${k}Text';
  var u = k, i = 2;
  while (arb.containsKey(u)) {
    u = '$k${i++}';
  }
  return u;
}

String keyFor(Converted c) {
  final existing = keyByText[c.icu];
  if (existing != null) return existing;
  final key = makeKey(c.icu);
  arb[key] = c.icu;
  if (c.names.isNotEmpty) {
    arb['@$key'] = {
      'placeholders': {
        for (final n in c.names) n: {'type': 'String'},
      },
    };
  }
  keyByText[c.icu] = key;
  return key;
}

bool hasContext(AstNode node) {
  for (AstNode? p = node.parent; p != null; p = p.parent) {
    FormalParameterList? ps;
    if (p is FunctionExpression) ps = p.parameters;
    if (p is MethodDeclaration) {
      ps = p.parameters;
      final cls = p.thisOrAncestorOfType<ClassDeclaration>();
      if (cls != null && !p.isStatic) {
        final sup = cls.extendsClause?.superclass.toSource() ?? '';
        if (RegExp(r'^(Consumer|HookConsumer)?State<').hasMatch(sup)) {
          return true;
        }
      }
    }
    if (ps != null && ps.parameters.any((x) => x.name?.lexeme == 'context')) {
      return true;
    }
  }
  return false;
}

/// Returns the `const` tokens to remove, or null if a const can't be fixed.
List<Token>? constTokens(AstNode node) {
  final out = <Token>[];
  for (AstNode? p = node.parent; p != null; p = p.parent) {
    Token? kw;
    if (p is InstanceCreationExpression) kw = p.keyword;
    if (p is ListLiteral) kw = p.constKeyword;
    if (p is SetOrMapLiteral) kw = p.constKeyword;
    if (p is VariableDeclarationList && p.keyword?.lexeme == 'const') {
      return null;
    }
    if (kw != null && kw.lexeme == 'const') out.add(kw);
  }
  return out;
}

void main(List<String> args) {
  final apply = args.contains('--apply');
  final dir = args.firstWhere((a) => !a.startsWith('--'), orElse: () => 'lib');
  final pkg = RegExp(
    r'^name:\s*(\S+)',
    multiLine: true,
  ).firstMatch(File('pubspec.yaml').readAsStringSync())!.group(1)!;

  final arbFile = File(arbPath);
  if (arbFile.existsSync()) {
    arb.addAll(jsonDecode(arbFile.readAsStringSync()) as Map<String, dynamic>);
    arb.forEach((k, v) {
      if (!k.startsWith('@') && v is String) keyByText.putIfAbsent(v, () => k);
    });
  } else {
    arb['@@locale'] = 'en';
  }

  var files = 0, replaced = 0;
  for (final f in Directory(dir).listSync(recursive: true).whereType<File>()) {
    final p = f.path;
    if (!p.endsWith('.dart') || skipFiles.any(p.contains)) continue;

    final src = f.readAsStringSync();
    final res = parseString(content: src, path: p, throwIfDiagnostics: false);
    final finder = Finder();
    res.unit.accept(finder);

    final edits = <Edit>[];
    final constDone = <int>{};
    var n = 0;
    for (final node in finder.nodes) {
      final line = res.lineInfo.getLocation(node.offset).lineNumber;
      final c = convert(node);
      if (c == null) {
        manual.add('$p:$line  (contains braces)  ${node.toSource()}');
        continue;
      }
      if (skipTexts.contains(c.icu)) continue;
      if (!hasContext(node)) {
        manual.add('$p:$line  (no context in scope)  ${node.toSource()}');
        continue;
      }
      final consts = constTokens(node);
      if (consts == null) {
        manual.add('$p:$line  (inside const variable)  ${node.toSource()}');
        continue;
      }
      for (final t in consts) {
        if (constDone.add(t.offset)) {
          final end = t.end < src.length && src[t.end] == ' '
              ? t.end + 1
              : t.end;
          edits.add(Edit(t.offset, end, ''));
        }
      }
      final key = keyFor(c);
      final call = c.names.isEmpty
          ? 'context.l10n.$key'
          : 'context.l10n.$key(${c.args.join(', ')})';
      edits.add(Edit(node.offset, node.end, call));
      n++;
    }
    if (edits.isEmpty) continue;

    if (!src.contains(importLine)) {
      final imports = res.unit.directives.whereType<ImportDirective>();
      final at = imports.isEmpty ? 0 : imports.last.end;
      edits.add(Edit(at, at, "\nimport 'package:$pkg/l10n/$importLine';"));
    }
    edits.sort((a, b) => b.start.compareTo(a.start));
    var out = src;
    for (final e in edits) {
      out = out.replaceRange(e.start, e.end, e.text);
    }
    if (apply) f.writeAsStringSync(out);
    files++;
    replaced += n;
    print('${apply ? "updated" : "would update"} $p ($n)');
  }

  if (apply) {
    arbFile.parent.createSync(recursive: true);
    arbFile.writeAsStringSync(
      '${const JsonEncoder.withIndent('  ').convert(arb)}\n',
    );
  }

  print(
    '\n$replaced string(s) in $files file(s), '
    '${arb.keys.where((k) => !k.startsWith('@')).length} ARB keys',
  );
  if (manual.isNotEmpty) {
    print('\nNeeds manual work (${manual.length}):');
    manual.forEach(print);
  }
  if (!apply) print('\nDry run only. Re-run with --apply to write changes.');
}
