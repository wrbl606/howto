import 'dart:io';

import 'package:args/args.dart';
import 'package:howto/config.dart';
import 'package:howto/env_info.dart';
import 'package:howto/help.dart';
import 'package:howto/mistral_client.dart';
import 'package:howto/parse_commands.dart';
import 'package:howto/selector.dart';

void main(List<String> arguments) async {
  final parser = ArgParser()
    ..addFlag('help', abbr: 'h', help: 'Show help and exit.', negatable: false)
    ..addOption('token', abbr: 't', help: 'Mistral API token.')
    ..addOption('model', abbr: 'm', help: 'Model name.')
    ..addOption(
      'base-url',
      abbr: 'b',
      help: 'API base URL (e.g. http://localhost:11434/v1 for Ollama).',
    );

  ArgResults results;
  try {
    results = parser.parse(arguments);
  } on FormatException catch (e) {
    stderr.writeln('howto: ${e.message}');
    exit(2);
  }

  if (results['help'] as bool) {
    stdout.write(helpText);
    exit(0);
  }

  Config config;
  try {
    config = Config.fromOptions(
      tokenOption: results['token'] as String?,
      modelOption: results['model'] as String?,
      baseUrlOption: results['base-url'] as String?,
    );
  } on ConfigException catch (e) {
    stderr.writeln('howto: $e');
    exit(1);
  }

  final promptFromArgs = results.rest.join(' ').trim();
  final String userPrompt;
  if (promptFromArgs.isNotEmpty) {
    userPrompt = promptFromArgs;
  } else {
    final line = stdin.readLineSync();
    userPrompt = line?.trim() ?? '';
  }
  if (userPrompt.isEmpty) {
    stderr.writeln('howto: Provide a prompt as an argument or on stdin.');
    exit(1);
  }

  final env = await EnvInfo.gather();
  final client = MistralClient(apiKey: config.token, baseUrl: config.baseUrl);

  String fullText;
  try {
    fullText = await client.streamCompletion(
      env: env,
      userPrompt: userPrompt,
      model: config.model,
      onProgress: null,
    );
  } catch (e) {
    stderr.writeln('howto: Mistral API error: $e');
    exit(1);
  }

  final proposals = parseCommands(fullText);
  if (proposals.isEmpty) {
    stderr.writeln('howto: No commands could be parsed from the response.');
    exit(1);
  }

  stdout.writeln(proposals.first);
  exit(0);
}
