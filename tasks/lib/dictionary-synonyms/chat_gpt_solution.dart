import 'dart:async';
import 'dart:convert';
import 'dart:io';

Future<void> main() async {
  final lines = await stdin
      .transform(utf8.decoder)
      .transform(const LineSplitter())
      .toList();

  var lineIndex = 0;

  final n = int.parse(lines[lineIndex++]);
  final synonyms = <String, String>{};

  final endOfPairs = lineIndex + n;
  while (lineIndex < endOfPairs) {
    final line = lines[lineIndex++];

    final spaceIndex = line.indexOf(' ');
    final word1 = line.substring(0, spaceIndex);
    final word2 = line.substring(spaceIndex + 1);

    synonyms[word1] = word2;
    synonyms[word2] = word1;
  }

  final searchWord = lines[lineIndex];

  stdout.writeln(synonyms[searchWord]);
}
