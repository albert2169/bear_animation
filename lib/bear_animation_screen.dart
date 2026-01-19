import 'package:flutter/material.dart';
import 'package:rive/rive.dart';

class BearAnimationScreen extends StatefulWidget {
  const BearAnimationScreen({super.key});

  @override
  State<BearAnimationScreen> createState() => _BearAnimationScreenState();
}

class _BearAnimationScreenState extends State<BearAnimationScreen> {
  late final fileLoader = FileLoader.fromAsset(
    "assets/bear_animation.riv",
    riveFactory: Factory.rive,
  );
  RiveWidgetController? _controller;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: GestureDetector(
          onTapDown: (details) {
            final trigger = _controller?.stateMachine.trigger('pullLeft');
            if (trigger != null) {
              trigger.fire();
            }
          },
          child: RiveWidgetBuilder(
            fileLoader: fileLoader,
            builder: (context, state) {
              switch (state) {
                case RiveLoading():
                  return const CircularProgressIndicator();

                case RiveFailed():
                  return ErrorWidget.withDetails(
                    message: state.error.toString(),
                    error: FlutterError(state.error.toString()),
                  );

                case RiveLoaded():
                  _onRiveLoaded(state);
                  return RiveWidget(
                    controller: state.controller,
                    fit: Fit.cover,
                  );
              }
            },
          ),
        ),
      ),
    );
  }

  void _onRiveLoaded(RiveLoaded state) {
    _controller = state.controller;
  }
}
