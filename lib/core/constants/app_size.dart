import 'package:flutter/widgets.dart';

extension ResponsiveSize on num {

  double get wp {
    final window = WidgetsBinding.instance.platformDispatcher.views.first;
    final screenWidth = window.physicalSize.width / window.devicePixelRatio;
    return (this / 393) * screenWidth;
  }

  double get hp {
    final window = WidgetsBinding.instance.platformDispatcher.views.first;
    final screenHeight = window.physicalSize.height / window.devicePixelRatio;
    return (this / 851) * screenHeight;
  }

  double get sp {
    final window = WidgetsBinding.instance.platformDispatcher.views.first;
    final screenWidth = window.physicalSize.width / window.devicePixelRatio;
    return (this / 393) * screenWidth;
  }
}