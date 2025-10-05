import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:eshop/presentation/common/cubit/timer_cubit.dart';
import 'package:eshop/presentation/resources/color_manager.dart';
import 'package:eshop/presentation/resources/font_manager.dart';
import 'package:eshop/presentation/resources/styles_manager.dart';
import 'package:eshop/presentation/resources/values_manager.dart';

class CountdownTimer extends StatelessWidget {
  final Duration initialDuration;
  final TextStyle? textStyle;
  final Color? iconColor;
  final double? iconSize;
  final bool showIcon;
  final VoidCallback? onTimerFinished;

  const CountdownTimer({
    super.key,
    required this.initialDuration,
    this.textStyle,
    this.iconColor,
    this.iconSize,
    this.showIcon = true,
    this.onTimerFinished,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => TimerCubit()..startTimer(initialDuration),
      child: BlocListener<TimerCubit, TimerState>(
        listener: (context, state) {
          if (state is TimerFinished && onTimerFinished != null) {
            onTimerFinished!();
          }
        },
        child: BlocBuilder<TimerCubit, TimerState>(
          builder: (context, state) {
            final cubit = context.read<TimerCubit>();
            String timeText = '00:00:00';

            if (state is TimerRunning) {
              timeText = cubit.formatTime(state.remainingTime);
            } else if (state is TimerPaused) {
              timeText = cubit.formatTime(state.remainingTime);
            } else if (state is TimerFinished) {
              timeText = '00:00:00';
            }

            return Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (showIcon) ...[
                  Icon(
                    Icons.access_time,
                    size: iconSize ?? AppSize.s16,
                    color: iconColor ?? ColorManager.primary,
                  ),
                  const SizedBox(width: AppSize.s4),
                ],
                Text(
                  timeText,
                  style:
                      textStyle ??
                      getMediumStyle(
                        fontSize: FontSize.s14,
                        color: ColorManager.primary,
                      ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

// Static factory methods for common use cases
class CountdownTimerFactory {
  static Widget flashSaleTimer({Duration? duration, VoidCallback? onFinished}) {
    return CountdownTimer(
      initialDuration: duration ?? const Duration(hours: 20),
      textStyle: getMediumStyle(
        fontSize: FontSize.s14,
        color: ColorManager.primary,
      ),
      iconColor: ColorManager.primary,
      iconSize: AppSize.s16,
      onTimerFinished: onFinished,
    );
  }

  static Widget customTimer({
    required Duration duration,
    TextStyle? textStyle,
    Color? iconColor,
    double? iconSize,
    bool showIcon = true,
    VoidCallback? onFinished,
  }) {
    return CountdownTimer(
      initialDuration: duration,
      textStyle: textStyle,
      iconColor: iconColor,
      iconSize: iconSize,
      showIcon: showIcon,
      onTimerFinished: onFinished,
    );
  }
}
