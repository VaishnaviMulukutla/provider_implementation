import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/counter_provider.dart';

class CounterText extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final counter = context.watch<CounterProvider>();

    return Text(
      "Count: ${counter.count}",
      style: Theme.of(context).textTheme.titleLarge,
    );
  }
}
