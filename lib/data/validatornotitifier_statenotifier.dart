import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

ValueNotifier<int> navigationBarController = ValueNotifier(0);

final light_dark_mode = StateProvider((ref) => true);

final downloadProgressProvider = StateProvider<double>((ref) => 0.0);
