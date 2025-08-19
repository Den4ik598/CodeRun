import 'dart:collection';
import 'dart:convert';
import 'dart:io';

Future<void> main() async {
  final input = await stdin.transform(utf8.decoder).join();
  final lines = input
      .split('\n')
      .where((line) => line.trim().isNotEmpty)
      .toList();

  final Map<String, String> synonyms = HashMap();
  final int count = int.parse(lines[0]);

  for (int i = 1; i <= count; i++) {
    final parts = lines[i].split(' ');
    synonyms[parts[0]] = parts[1];
    synonyms[parts[1]] = parts[0];
  }

  final search = lines[count + 1];
  stdout.writeln(synonyms[search]);
}
