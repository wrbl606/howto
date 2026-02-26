import 'dart:io';

import 'package:dart_console/dart_console.dart';

/// ANSI: blue foreground + bold
const String _blueBold = '\x1b[34m\x1b[1m';
const String _reset = '\x1b[m';

/// Interactive list: arrow keys to move, "y" to accept. Selected line is
/// prefixed with "> " in blue and bold. Returns the selected command or null
/// if cancelled (Esc/q).
String? selectCommand(List<String> options, {required IOSink stderrSink}) {
  if (options.isEmpty) return null;
  final console = Console();
  final count = options.length;
  var selected = 0;

  void draw(int startRow) {
    for (var i = 0; i < count; i++) {
      console.cursorPosition = Coordinate(startRow + i, 0);
      console.eraseCursorToEnd();
      if (i == selected) {
        stdout.write(_blueBold);
        stdout.write('> ');
        stdout.write(_reset);
        stdout.write(options[i]);
      } else {
        stdout.write('  ');
        stdout.write(options[i]);
      }
    }
    console.cursorPosition = Coordinate(startRow + selected, 0);
  }

  final startRow = console.cursorPosition?.row ?? 0;
  console.hideCursor();
  try {
    draw(startRow);
    while (true) {
      final key = console.readKey();
      if (key.isControl) {
        switch (key.controlChar) {
          case ControlCharacter.arrowUp:
            selected = (selected - 1).clamp(0, count - 1);
            draw(startRow);
            break;
          case ControlCharacter.arrowDown:
            selected = (selected + 1).clamp(0, count - 1);
            draw(startRow);
            break;
          case ControlCharacter.escape:
            return null;
          default:
            break;
        }
      } else {
        final c = key.char.toLowerCase();
        if (c == 'y') {
          return options[selected];
        }
        if (c == 'q') return null;
      }
    }
  } finally {
    console.rawMode = false;
    console.showCursor();
    console.resetColorAttributes();
  }
}
