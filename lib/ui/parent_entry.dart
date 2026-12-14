import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../app/services.dart';
import 'parent/parent_area.dart';

/// Unsichtbare Fläche unten rechts. Langes Drücken öffnet die Elternprüfung:
/// erst eine Rechenaufgabe, dann der vierstellige PIN. Der PIN ist der
/// eigentliche Schutz, die Rechenaufgabe nur eine zusätzliche Hürde.
class ParentEntryHotspot extends StatelessWidget {
  const ParentEntryHotspot({super.key, required this.services, required this.onReturn});

  final AppServices services;
  final Future<void> Function() onReturn;

  Future<void> _open(BuildContext context) async {
    final nav = Navigator.of(context);
    final ok = await nav.push<bool>(
      MaterialPageRoute<bool>(builder: (_) => ParentGate(services: services)),
    );
    if (ok == true) {
      await nav.push(MaterialPageRoute<void>(
        builder: (_) => ParentArea(services: services),
      ));
    }
    await onReturn();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onLongPress: () => _open(context),
      child: const SizedBox(width: 80, height: 80),
    );
  }
}

class ParentGate extends StatefulWidget {
  const ParentGate({super.key, required this.services});

  final AppServices services;

  @override
  State<ParentGate> createState() => _ParentGateState();
}

enum _GateStep { math, pin, createPin, confirmPin }

class _ParentGateState extends State<ParentGate> {
  final _rng = Random();
  late int _a = 3 + _rng.nextInt(7);
  late int _b = 3 + _rng.nextInt(7);
  _GateStep _step = _GateStep.math;
  String _input = '';
  String _firstPin = '';
  String? _error;

  Future<void> _digit(String d) async {
    if (_input.length >= (_step == _GateStep.math ? 2 : 4)) return;
    setState(() {
      _input += d;
      _error = null;
    });
    if (_step == _GateStep.math) {
      if (_input.length == 2 || int.tryParse(_input) == _a + _b) {
        await _submit();
      }
    } else if (_input.length == 4) {
      await _submit();
    }
  }

  Future<void> _submit() async {
    switch (_step) {
      case _GateStep.math:
        if (int.tryParse(_input) == _a + _b) {
          final hasPin = await widget.services.hasPin();
          setState(() {
            _step = hasPin ? _GateStep.pin : _GateStep.createPin;
            _input = '';
          });
        } else {
          setState(() {
            _input = '';
            _error = 'Das stimmt leider nicht.';
            _a = 3 + _rng.nextInt(7);
            _b = 3 + _rng.nextInt(7);
          });
        }
      case _GateStep.pin:
        if (await widget.services.checkPin(_input)) {
          if (mounted) Navigator.of(context).pop(true);
        } else {
          setState(() {
            _input = '';
            _error = 'Falscher PIN.';
          });
        }
      case _GateStep.createPin:
        setState(() {
          _firstPin = _input;
          _input = '';
          _step = _GateStep.confirmPin;
        });
      case _GateStep.confirmPin:
        if (_input == _firstPin) {
          await widget.services.setPin(_input);
          if (mounted) Navigator.of(context).pop(true);
        } else {
          setState(() {
            _input = '';
            _firstPin = '';
            _step = _GateStep.createPin;
            _error = 'Die PINs waren verschieden. Bitte neu festlegen.';
          });
        }
    }
  }

  String get _title => switch (_step) {
        _GateStep.math => 'Elternbereich: Wie viel ist $_a + $_b?',
        _GateStep.pin => 'Bitte PIN eingeben',
        _GateStep.createPin => 'Neuen vierstelligen PIN festlegen',
        _GateStep.confirmPin => 'PIN zur Bestätigung noch einmal eingeben',
      };

  @override
  Widget build(BuildContext context) {
    final masked = _step == _GateStep.math ? _input : '•' * _input.length;
    return Scaffold(
      appBar: AppBar(title: const Text('Elternbereich')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(_title, style: const TextStyle(fontSize: 24), textAlign: TextAlign.center),
              const SizedBox(height: 16),
              Text(masked.isEmpty ? ' ' : masked,
                  key: const Key('gate-input'),
                  style: const TextStyle(fontSize: 40, letterSpacing: 8)),
              SizedBox(
                height: 28,
                child: Text(_error ?? '', style: const TextStyle(color: Colors.red)),
              ),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 12,
                runSpacing: 12,
                children: [
                  for (final d in ['1', '2', '3', '4', '5', '6', '7', '8', '9', '0'])
                    SizedBox(
                      width: 80,
                      height: 64,
                      child: FilledButton.tonal(
                        onPressed: () => _digit(d),
                        child: Text(d, style: const TextStyle(fontSize: 28)),
                      ),
                    ),
                  SizedBox(
                    width: 80,
                    height: 64,
                    child: OutlinedButton(
                      onPressed: () => setState(() {
                        if (_input.isNotEmpty) _input = _input.substring(0, _input.length - 1);
                      }),
                      child: const Icon(Icons.backspace_outlined),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: const Text('Abbrechen'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
