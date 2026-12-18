import 'package:publish_tools/src/model/markdown_template.dart';
import 'package:test/test.dart';
import 'package:yaml/yaml.dart';

void main() {
  test('MarkdownTemplate.fromYamlMap parses name and type', () {
    final template = MarkdownTemplate.fromYamlMap(
      loadYaml('name: README.md\ntype: overwrite') as YamlMap,
    );

    expect(template.name, 'README.md');
    expect(template.type, 'overwrite');
  });
}
