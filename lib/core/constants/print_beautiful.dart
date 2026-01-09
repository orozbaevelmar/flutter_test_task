import 'dart:convert';
import 'dart:developer';

String _printBeautiful(Object? o) =>
    const JsonEncoder.withIndent('  ').convert(o);

void logBeautiful(Object? o) {
  log(
    '======Log Beautiful Start======= \n ${_printBeautiful(o)} \n ======Log Beautiful End=======',
  );
}
