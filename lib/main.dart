import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);
  runApp(const StopwatchApp());
}

class StopwatchApp extends StatelessWidget {
  const StopwatchApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Stopwatch',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const StopwatchScreen(),
    );
  }
}

class StopwatchScreen extends StatefulWidget {
  const StopwatchScreen({super.key});

  @override
  State<StopwatchScreen> createState() => _StopwatchScreenState();
}

class _StopwatchScreenState extends State<StopwatchScreen> {
  final Stopwatch _stopwatch = Stopwatch();
  final List<String> _recordedTimes = [];
  String _displayTime = '00:00.00';

  void _updateDisplay() {
    if (!mounted) return;
    setState(() {
      final elapsed = _stopwatch.elapsedMilliseconds;
      final minutes = (elapsed ~/ 60000).toString().padLeft(2, '0');
      final seconds = ((elapsed % 60000) ~/ 1000).toString().padLeft(2, '0');
      final centiseconds = ((elapsed % 1000) ~/ 10).toString().padLeft(2, '0');
      _displayTime = '$minutes:$seconds.$centiseconds';
    });
  }

  void _start() {
    _stopwatch.start();
    _tick();
  }

  void _tick() {
    if (_stopwatch.isRunning) {
      _updateDisplay();
      Future.delayed(const Duration(milliseconds: 10), _tick);
    }
  }

  void _stop() {
    _stopwatch.stop();
    _updateDisplay();
    setState(() {
      _recordedTimes.insert(0, _displayTime);
    });
  }

  void _reset() {
    _stopwatch.reset();
    _updateDisplay();
    setState(() {
      _displayTime = '00:00.00';
    });
  }

  @override
  void dispose() {
    _stopwatch.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(flex: 2),
              // Time display
              Text(
                _displayTime,
                style: Theme.of(context).textTheme.displayLarge?.copyWith(
                      fontFeatures: const [FontFeature.tabularFigures()],
                      fontWeight: FontWeight.w300,
                    ),
              ),
              const SizedBox(height: 48),
              // Start / Stop buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (!_stopwatch.isRunning) ...[
                    ElevatedButton.icon(
                      onPressed: _start,
                      icon: const Icon(Icons.play_arrow),
                      label: const Text('Start'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 32,
                          vertical: 20,
                        ),
                        textStyle: const TextStyle(fontSize: 18),
                      ),
                    ),
                  ] else ...[
                    ElevatedButton.icon(
                      onPressed: _stop,
                      icon: const Icon(Icons.stop),
                      label: const Text('Stop'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red.shade400,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 32,
                          vertical: 20,
                        ),
                        textStyle: const TextStyle(fontSize: 18),
                      ),
                    ),
                  ],
                  const SizedBox(width: 16),
                  OutlinedButton.icon(
                    onPressed: _stopwatch.isRunning ? null : _reset,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Reset'),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 20,
                      ),
                      textStyle: const TextStyle(fontSize: 18),
                    ),
                  ),
                ],
              ),
              const Spacer(flex: 2),
              // Recorded times
              if (_recordedTimes.isNotEmpty) ...[
                Text(
                  'Recorded times',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: Colors.grey.shade600,
                      ),
                ),
                const SizedBox(height: 8),
                Expanded(
                  flex: 2,
                  child: ListView.builder(
                    itemCount: _recordedTimes.length,
                    itemBuilder: (context, index) {
                      return Card(
                        margin: const EdgeInsets.only(bottom: 8),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: Colors.teal.shade100,
                            child: Text('${index + 1}'),
                          ),
                          title: Text(
                            _recordedTimes[index],
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                              fontFeatures: [FontFeature.tabularFigures()],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ] else
                const Spacer(flex: 2),
            ],
          ),
        ),
      ),
    );
  }
}
