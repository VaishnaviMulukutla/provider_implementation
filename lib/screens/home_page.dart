import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/theme_provider.dart';
import '../widgets/counter_text.dart';
import '../widgets/increment_button.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Simple App",
          style: TextStyle(
            fontFamily: "Poppins",
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              context.read<ThemeProvider>().toggleTheme();
            },
            icon: Icon(
              themeProvider.isDark
                  ? Icons.dark_mode
                  : Icons.light_mode,
            ),
          ),
        ],
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // counter text (Poppins from theme)
            CounterText(),

            SizedBox(height: 20),

            // extra text (Roboto from theme)
            Text(
              "You clicked the button",
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ],
        ),
      ),

      // reusable button
      floatingActionButton: IncrementButton(),
    );
  }
}