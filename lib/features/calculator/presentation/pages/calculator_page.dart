import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/operation.dart';
import '../providers/calculator_providers.dart';
import '../widgets/calculator_button.dart';
import '../widgets/display_formatter.dart';

class CalculatorPage extends ConsumerWidget {
  const CalculatorPage({super.key});

  static const double _gap = 12;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(calculatorProvider);
    final n = ref.read(calculatorProvider.notifier);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
          child: LayoutBuilder(builder: (context, c) {
            final displayHeight = math.min(120.0, c.maxHeight * 0.25);
            final gap = math.min(
              _gap,
              math.min(
                c.maxWidth / 3,
                math.max(0.0, c.maxHeight - displayHeight) / 4,
              ),
            );
            final size = math.max(
              0.0,
              math.min(
                (c.maxWidth - gap * 3) / 4,
                (c.maxHeight - displayHeight - gap * 4) / 5,
              ),
            );

            Widget digit(String d, {bool wide = false}) => CalculatorButton(
                  label: d,
                  kind: ButtonKind.digit,
                  size: size,
                  wide: wide,
                  gap: gap,
                  onTap: () => n.digit(d),
                );

            Widget func(String l, VoidCallback f) => CalculatorButton(
                  label: l,
                  kind: ButtonKind.function,
                  size: size,
                  gap: gap,
                  onTap: f,
                );

            Widget op(Operation o) => CalculatorButton(
                  label: o.symbol,
                  kind: ButtonKind.operator,
                  size: size,
                  gap: gap,
                  selected: s.pendingOperation == o && s.overwrite,
                  onTap: () => n.operation(o),
                );

            Widget row(List<Widget> children, {bool addGap = true}) => Padding(
                  padding: EdgeInsets.only(bottom: addGap ? gap : 0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: children,
                  ),
                );

            final showC = !s.isError && (s.display != '0' || !s.overwrite);

            return Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Expanded(
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 8, horizontal: 8),
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          formatForDisplay(s.display),
                          maxLines: 1,
                          style: const TextStyle(
                            fontSize: 88,
                            fontWeight: FontWeight.w300,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                row([
                  func(showC ? 'C' : 'AC', n.clear),
                  func('+/−', n.toggleSign),
                  func('%', n.percent),
                  op(Operation.divide),
                ]),
                row([
                  digit('7'),
                  digit('8'),
                  digit('9'),
                  op(Operation.multiply)
                ]),
                row([
                  digit('4'),
                  digit('5'),
                  digit('6'),
                  op(Operation.subtract)
                ]),
                row([digit('1'), digit('2'), digit('3'), op(Operation.add)]),
                row([
                  digit('0', wide: true),
                  CalculatorButton(
                    label: ',',
                    kind: ButtonKind.digit,
                    size: size,
                    gap: gap,
                    onTap: n.decimal,
                  ),
                  CalculatorButton(
                    label: '=',
                    kind: ButtonKind.operator,
                    size: size,
                    gap: gap,
                    onTap: n.equals,
                  ),
                ], addGap: false),
              ],
            );
          }),
        ),
      ),
    );
  }
}
