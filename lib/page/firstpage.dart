import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lab07_005/theme_povider.dart';
import 'package:riverpod/legacy.dart';
import '../theme_provider.dart'; 


final counterProvider = StateProvider<int>((ref) => 0);

class Firstpage extends ConsumerWidget {
  const Firstpage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(counterProvider);
    final currentTheme = ref.watch(themeProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Counter App'),
        actions: [
          
          IconButton(
            icon: Icon(
              currentTheme == ThemeMode.dark ? Icons.dark_mode : Icons.light_mode,
            ),
            onPressed: () {
              ref.read(themeProvider.notifier).toggleTheme();
            },
          ),
        ],
      ),
      body: Center(
        
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              
              Text(
                'Count: $count',
                style: const TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 40),

              
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  
                  _counterButton(
                    icon: Icons.remove,
                    color: Colors.red,
                    onPressed: () {
                      if (ref.read(counterProvider.notifier).state > 0) {
                        ref.read(counterProvider.notifier).state--;
                      }
                    },
                  ),
                  const SizedBox(width: 50),
                  
                  _counterButton(
                    icon: Icons.add,
                    color: Colors.green,
                    onPressed: () {
                      ref.read(counterProvider.notifier).state++;
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  
  Widget _counterButton({
    required IconData icon,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        shape: const CircleBorder(),
        padding: const EdgeInsets.all(20),
        backgroundColor: color,
        foregroundColor: Colors.white,
      ),
      child: Icon(icon, size: 50),
    );
  }
}
