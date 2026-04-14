import 'dart:developer';

import 'package:counter/controller/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key, required this.title});

  final String title;

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  late TextEditingController _userNameController;
  late TextEditingController _passwordController;
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  void initState() {
    super.initState();
    _userNameController = TextEditingController();
    _passwordController = TextEditingController();
    _userNameController.addListener(() {
      _handleSubmit();
    });
    _passwordController.addListener(() {
      _handleSubmit();
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.read<HomeController>();
    return Scaffold(
      appBar: AppBar(
        title: Text('Provider Demo'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        titleTextStyle: Theme.of(context).textTheme.titleLarge?.copyWith(
          color: Colors.white,
          fontWeight: .bold,
          fontSize: 22,
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: .start,
          spacing: 16,
          children: [
            const SizedBox(height: 20),
            Text('username', style: Theme.of(context).textTheme.titleMedium),
            CustomTextField(controller: _userNameController),
            Text('password', style: Theme.of(context).textTheme.titleMedium),
            CustomTextField(controller: _passwordController),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
                minimumSize: Size(double.infinity, 45),
                textStyle: Theme.of(context).textTheme.titleMedium,
              ),
              icon: Icon(Icons.check),
              onPressed: () {
                controller.handleSubmit(
                  userName: _userNameController.text,
                  password: _passwordController.text,
                );
              },
              label: Text('Submit'),
            ),
            const SizedBox(height: 8),
            Selector<HomeController, int>(
              selector: (context, HomeController controller) =>
                  controller.counter,
              builder: (context, value, _) {
                log('Build Counter Selector');
                return Center(
                  child: Text(
                    'Counter: ${controller.counter}',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                );
              },
            ),
            Spacer(),
            Selector<HomeController, String?>(
              selector: (context, HomeController controller) {
                return "${controller.userName} ${controller.password}";
              },

              builder: (context, String? value, _) {
                log('Build Field Selector');

                return Column(
                  spacing: 4,
                  crossAxisAlignment: .start,
                  children: [
                    Text(
                      'userName: ${controller.userName ?? ""}',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    Text(
                      'password: ${controller.password ?? ""}',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ],
                );
              },
            ),
            Spacer(),
          ],
        ),
      ),
      floatingActionButton: Column(
        spacing: 16,
        mainAxisSize: .min,
        children: [
          FloatingActionButton(
            onPressed: () => controller.performCounterAction(type: .increment),
            heroTag: 'Increment',
            child: Icon(Icons.add),
          ),
          FloatingActionButton(
            onPressed: () => controller.performCounterAction(type: .decrement),
            heroTag: 'Decrement',
            child: Icon(Icons.remove),
          ),
        ],
      ),
    );
  }

  void _handleSubmit() {}

  Widget _buildIcon(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: Colors.white),
    );
  }
}

class CustomTextField extends StatelessWidget {
  const CustomTextField({super.key, required this.controller});
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      style: Theme.of(context).textTheme.titleMedium,
      onTapOutside: (event) => FocusScope.of(context).unfocus(),
    );
  }
}



Widget _buildDefaultPage({
  required String title,
  required BuildContext context,
  required int counter,
  required VoidCallback incrementCounter,
}) {
  return Scaffold(
    appBar: AppBar(
      backgroundColor: Theme.of(context).colorScheme.inversePrimary,

      title: Text(title),
    ),
    body: Center(
      child: Column(
        mainAxisAlignment: .center,
        children: [
          const Text('You have pushed the button this many times:'),
          Text('$counter', style: Theme.of(context).textTheme.headlineMedium),
        ],
      ),
    ),
    floatingActionButton: FloatingActionButton(
      onPressed: incrementCounter,
      tooltip: 'Increment',
      child: const Icon(Icons.add),
    ),
  );
}
