import 'Hw7.dart';
import 'Interface.dart';
import 'Mixin.dart';

void main() {

  List<Device> devices = [
    SmartLamp("hall lamp", 95),
    SmartSpeaker("JBL", 80),
    SmartThermostat("termostat", 50),
  ];
  for (var device in devices) {

    device.showInfo();
    device.turnOn();

    if (device is Adjustable) {
      (device as Adjustable).increase();
    }

    if (device is BatteryPowered) {
      (device as BatteryPowered).showBattery();
    }
  }
  print("All devices processed.");
}