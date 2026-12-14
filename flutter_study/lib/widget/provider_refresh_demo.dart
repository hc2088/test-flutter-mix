import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() => runApp(const ProviderRefreshDemo());

class Counter extends ChangeNotifier {
  int _count = 0;
  int get count => _count;

  void increment() {
    _count++;
    debugPrint('Counter.increment → notifyListeners，count = $_count');
    notifyListeners();
  }
}

class ProviderRefreshDemo extends StatelessWidget {
  const ProviderRefreshDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => Counter(),
      child: const MaterialApp(
        home: Scaffold(
          body: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [CounterText(), IncrementButton()],
            ),
          ),
        ),
      ),
    );
  }
}

class CounterText extends StatelessWidget {
  const CounterText({super.key});

  @override
  Widget build(BuildContext context) {
    //Provider.of(context,listen: false);
    final count = context.watch<Counter>().count;
    debugPrint('CounterText.build，count = $count');
    return Text('计数：$count');
  }
}

class IncrementButton extends StatelessWidget {
  const IncrementButton({super.key});

  @override
  Widget build(BuildContext context) {
    debugPrint('IncrementButton.build');
    return ElevatedButton(
      onPressed: () {
        debugPrint('IncrementButton.onPressed');
        context.read<Counter>().increment();
      },
      child: const Text('+1'),
    );
  }
}
