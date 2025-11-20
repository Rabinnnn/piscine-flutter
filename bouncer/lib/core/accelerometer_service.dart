import 'package:sensors_plus/sensors_plus.dart';

class AccelerometerService {
  Stream<double> get xAxisStream {
    return accelerometerEvents.map((e) => e.x);
  }
}
