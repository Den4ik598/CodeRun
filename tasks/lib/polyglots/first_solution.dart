import 'dart:convert';
import 'dart:io';

void main() async {
  final lines = await stdin
      .transform(utf8.decoder)
      .transform(const LineSplitter())
      .toList();

  var index = 0;

  final groupsCount = int.parse(lines[index++]);

  final groups = <Set<String>>[];

  for (int i = 0; i < groupsCount; i++) {
    final size = int.parse(lines[index++]);
    final group = <String>{};
    for (int j = 0; j < size; j++) {
      group.add(lines[index++]);
    }
    groups.add(group);
  }

  Set<String> common = groups.first.toSet();
  for (final group in groups.skip(1)) {
    common = common.intersection(group);
  }

  Set<String> all = {};
  for (final group in groups) {
    all = all.union(group);
  }

  print(common.length);
  for (final lang in common) {
    print(lang);
  }

  print(all.length);
  for (final lang in all) {
    print(lang);
  }
}
