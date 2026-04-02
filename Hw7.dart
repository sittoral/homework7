import 'Interface.dart';
import 'Mixin.dart';
abstract class Device implements Switchable {
  final String name;
  Device(this.name);
  void showInfo() {
    print('Device: $name');
  }
}
class SmartLamp extends Device with BatteryPowered implements Adjustable {
  int brightness;
  SmartLamp(String name, this.brightness): super(name);
  @override
  void turnOn(){
    print('Lamp $name is ON');
  }
  @override
  void turnOff(){
    print("Lamp $name is OFF");
  }
  @override
  void increase(){
    if (brightness < 100) {
  brightness += 10;
}
    print('brightness +10 (max 100)');
  }
  @override
  void decrease() {
    if (brightness > 0) {
  brightness -= 10;
}
    print('brightness -10 (min 0)');
  }
  @override
  void showInfo() {
    print('Name: $name, brightness: $brightness');
  }
  }

class SmartSpeaker extends Device with BatteryPowered implements Adjustable{
  int volume;
  SmartSpeaker(String name, this.volume):super(name);
  @override
  void turnOn(){
    print('Speaker: $name is ON');
  }
  @override
  void turnOff(){
    print("Speaker: $name is OFF");
  }
   @override
  void increase(){
    if (volume < 100) {
  volume += 5;
}
    print('volume +5');
  }
  @override
  void decrease() {
    if (volume > 0) {
  volume -= 5;
}
    print('volume -5');
  }
  @override
  void showInfo() {
    print('Name: $name, volume: $volume');
  }
  }
class SmartThermostat extends Device{
  int temperature;
  SmartThermostat(String name, this.temperature):super(name);

  @override
  void turnOn() {
    print("Thermostat: $name is ON");
  }
  @override
  void turnOff() {
    print('Thermostat: $name is OFF');
  }
  @override
  void showInfo() {
    print('Name: $name, temperature: $temperature');
  }
}
