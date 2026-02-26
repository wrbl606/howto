/// Parses LLM completion text into a list of command strings.
/// Handles numbered lists, markdown bullets, and plain one-command-per-line.
List<String> parseCommands(String text) {
  if (text.trim().isEmpty) return [];
  final lines = text.split(RegExp(r'\r?\n'));
  final result = <String>[];
  for (final line in lines) {
    var s = line.trim();
    // Strip markdown code fence
    if (s.startsWith('```')) continue;
    // Strip leading numbering: "1. ", "2) ", "1) "
    s = s.replaceFirst(RegExp(r'^\s*\d+[.)]\s*'), '');
    // Strip leading markdown bullet
    s = s.replaceFirst(RegExp(r'^\s*[-*]\s*'), '');
    s = s.trim();
    if (s.isEmpty) continue;
    result.add(s);
  }
  return result;
}
