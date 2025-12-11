import 'package:flutter/material.dart';
import 'package:snack_utils/snack_utils.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SnackBar Utils Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const SnackBarDemo(),
    );
  }
}

class SnackBarDemo extends StatelessWidget {
  const SnackBarDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('SnackBar Utils Demo'),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Test different types of SnackBar:',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),

              // Usage Method 1: Using Extension methods
              ElevatedButton.icon(
                onPressed: () {
                  context.showSuccessSnackBar(
                    'Operation completed successfully!',
                    title: 'Success',
                  );
                },
                icon: const Icon(Icons.check_circle),
                label: const Text('Success Message'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green.shade600,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(200, 50),
                ),
              ),
              
              const SizedBox(height: 15),

              ElevatedButton.icon(
                onPressed: () {
                  context.showErrorSnackBar(
                    'An error occurred while processing',
                    title: 'Error',
                  );
                },
                icon: const Icon(Icons.error),
                label: const Text('Error Message'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red.shade700,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(200, 50),
                ),
              ),

              const SizedBox(height: 15),

              ElevatedButton.icon(
                onPressed: () {
                  context.showWarningSnackBar(
                    'Please verify your input data',
                    title: 'Warning',
                  );
                },
                icon: const Icon(Icons.warning),
                label: const Text('Warning Message'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange.shade800,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(200, 50),
                ),
              ),

              const SizedBox(height: 15),

              ElevatedButton.icon(
                onPressed: () {
                  context.showInfoSnackBar(
                    'This is an informational message',
                    title: 'Info',
                  );
                },
                icon: const Icon(Icons.info),
                label: const Text('Info Message'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue.shade700,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(200, 50),
                ),
              ),

              const SizedBox(height: 30),
              const Divider(),
              const SizedBox(height: 20),

              // Usage Method 2: Using the direct function
              ElevatedButton.icon(
                onPressed: () {
                  showCustomSnackBar(
                    context,
                    'Custom message with action',
                    type: SnackBarType.success,
                    title: 'Custom',
                    actionLabel: 'Undo',
                    onAction: () {
                      context.showInfoSnackBar('Undo button pressed');
                    },
                    duration: const Duration(seconds: 5),
                  );
                },
                icon: const Icon(Icons.settings),
                label: const Text('SnackBar with Action'),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(200, 50),
                ),
              ),

              const SizedBox(height: 15),

              ElevatedButton.icon(
                onPressed: () {
                  context.showSnackBarMessage(
                    'This is a very long message to test how the SnackBar handles long text content and ensures proper display with appropriate text wrapping and truncation when needed',
                    type: SnackBarType.info,
                    title: 'Long Text',
                    maxLines: 5,
                  );
                },
                icon: const Icon(Icons.text_fields),
                label: const Text('Long Text SnackBar'),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(200, 50),
                ),
              ),

              const SizedBox(height: 15),

              ElevatedButton.icon(
                onPressed: () {
                  context.showSnackBarMessage(
                    'Message with custom color and icon',
                    backgroundColor: Colors.purple,
                    icon: Icons.favorite,
                    title: 'Fully Custom',
                  );
                },
                icon: const Icon(Icons.color_lens),
                label: const Text('Custom SnackBar'),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(200, 50),
                ),
              ),

              const SizedBox(height: 15),

              ElevatedButton.icon(
                onPressed: () {
                  context.showSnackBarMessage(
                    'Fixed position SnackBar at bottom',
                    type: SnackBarType.warning,
                    title: 'Fixed Position',
                    isFloating: false,
                  );
                },
                icon: const Icon(Icons.vertical_align_bottom),
                label: const Text('Fixed SnackBar'),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(200, 50),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
