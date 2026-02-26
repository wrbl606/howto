import 'dart:io';

/// Environment information (shell, OS) for the LLM prompt.
class EnvInfo {
  EnvInfo({
    required this.shellName,
    required this.shellVersion,
    required this.osName,
    required this.osVersion,
  });

  final String shellName;
  final String shellVersion;
  final String osName;
  final String osVersion;

  /// One-line string for the system prompt, e.g. "Shell: zsh 5.9, OS: macos 24.6.0"
  String get summary =>
      'Shell: $shellName $shellVersion, OS: $osName $osVersion';

  static const String _unknown = 'unknown';

  /// Gathers current shell and OS info.
  static Future<EnvInfo> gather() async {
    final shellPath = Platform.environment['SHELL'];
    String shellName = _unknown;
    String shellVersion = _unknown;
    if (shellPath != null && shellPath.isNotEmpty) {
      final parts = shellPath.split('/');
      shellName = parts.isNotEmpty ? parts.last : _unknown;
      try {
        final result = await Process.run(shellPath, ['--version']);
        if (result.exitCode == 0 && result.stdout.toString().trim().isNotEmpty) {
          shellVersion = (result.stdout as String).trim();
          // Some shells output "zsh 5.9" or "bash, version 5.2.15(1)-release"
          final firstLine = shellVersion.split('\n').first.trim();
          if (firstLine.length > 80) {
            shellVersion = '${firstLine.substring(0, 77)}...';
          } else {
            shellVersion = firstLine;
          }
        }
      } catch (_) {
        // keep unknown
      }
    }

    final osName = Platform.operatingSystem;
    final osVersion = Platform.operatingSystemVersion;

    return EnvInfo(
      shellName: shellName,
      shellVersion: shellVersion,
      osName: osName,
      osVersion: osVersion,
    );
  }
}
