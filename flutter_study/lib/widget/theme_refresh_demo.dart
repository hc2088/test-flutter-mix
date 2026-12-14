import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: ThemeRefreshDemo()));

class ThemeRefreshDemo extends StatefulWidget {
  const ThemeRefreshDemo({super.key});

  @override
  State<ThemeRefreshDemo> createState() => _ThemeRefreshDemoState();
}

class _ThemeRefreshDemoState extends State<ThemeRefreshDemo> {
  bool _useOrange = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Theme(//这里的 Theme不能添加const构造，data变化，通过setstate，
              // 让_ThemeRefreshDemoState的build方法调用，然后重新传递了
              //然后调用theme重新build
              data: ThemeData(
                primaryColor: _useOrange ? Colors.orange : Colors.blue,
              ),
              // 复用同一个 widget，方便单独观察 Theme 通知引起的重建。
              child: const HomePage(),
            ),
            ElevatedButton(
              onPressed: () => setState(() => _useOrange = !_useOrange),
              child: const Text('切换主题色'),
            ),
          ],
        ),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).primaryColor;
    final size = MediaQuery.sizeOf(context);
    debugPrint('HomePage.build  element=${identityHashCode(context)} '
        'primaryColor=$color  size=$size');
    return Text('Hello', style: TextStyle(color: color));
  }
}
