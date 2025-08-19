import 'dart:convert';
import 'dart:io';

Future<void> main() async {
  final input = await stdin
      .transform(utf8.decoder)
      .transform(const LineSplitter())
      .toList();

  final list = input[1].split(" ").map(int.parse).toList();
  final x = int.parse(input[2]);

  var nearest = list[0];
  var minDiff = (nearest - x).abs();

  for (int i = 1; i < list.length; i++) {
    final diff = (list[i] - x).abs();
    if (diff < minDiff) {
      nearest = list[i];
      minDiff = diff;
    }
  }

  print(nearest);
}
