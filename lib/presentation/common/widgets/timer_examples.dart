import 'package:flutter/material.dart';
import 'package:eshop/presentation/common/widgets/countdown_timer.dart';
import 'package:eshop/presentation/resources/color_manager.dart';
import 'package:eshop/presentation/resources/font_manager.dart';
import 'package:eshop/presentation/resources/styles_manager.dart';

// Example usage of CountdownTimer widget
class TimerExamples extends StatelessWidget {
  const TimerExamples({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Timer Examples')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Flash Sale Timer (20 hours)
            const Text('Flash Sale Timer (20h):'),
            CountdownTimerFactory.flashSaleTimer(
              duration: const Duration(hours: 20),
              onFinished: () {
                print('Flash sale ended!');
              },
            ),

            const SizedBox(height: 20),

            // Custom Timer (5 minutes)
            const Text('Custom Timer (5 minutes):'),
            CountdownTimerFactory.customTimer(
              duration: const Duration(minutes: 5),
              textStyle: getBoldStyle(
                fontSize: FontSize.s16,
                color: Colors.red,
              ),
              iconColor: Colors.red,
              onFinished: () {
                print('5 minute timer finished!');
              },
            ),

            const SizedBox(height: 20),

            // Timer without icon
            const Text('Timer without icon (1 hour):'),
            CountdownTimerFactory.customTimer(
              duration: const Duration(hours: 1),
              showIcon: false,
              textStyle: getMediumStyle(
                fontSize: FontSize.s18,
                color: ColorManager.primary,
              ),
              onFinished: () {
                print('1 hour timer finished!');
              },
            ),

            const SizedBox(height: 20),

            // Large timer for special events
            const Text('Large Event Timer (24 hours):'),
            CountdownTimerFactory.customTimer(
              duration: const Duration(hours: 24),
              textStyle: getBoldStyle(
                fontSize: FontSize.s20,
                color: Colors.orange,
              ),
              iconColor: Colors.orange,
              iconSize: 24,
              onFinished: () {
                print('24 hour event finished!');
              },
            ),
          ],
        ),
      ),
    );
  }
}
