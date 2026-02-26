import 'package:howto/parse_commands.dart';
import 'package:test/test.dart';

void main() {
  group('parseCommands', () {
    test('parses one command per line', () {
      expect(
        parseCommands('ls -la\ncat foo.txt'),
        ['ls -la', 'cat foo.txt'],
      );
    });
    test('strips numbered list prefix', () {
      expect(
        parseCommands('1. ls -la\n2. cat foo'),
        ['ls -la', 'cat foo'],
      );
    });
    test('strips markdown bullet', () {
      expect(parseCommands('- ls -la\n* cat foo'), ['ls -la', 'cat foo']);
    });
    test('returns empty for empty input', () {
      expect(parseCommands(''), []);
      expect(parseCommands('   \n\n'), []);
    });
  });
}
