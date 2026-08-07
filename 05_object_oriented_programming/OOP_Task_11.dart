import 'dart:io';

void main() {
  SmartHome s = SmartHome();
  s.start();
}

abstract class SmartDevice {
  String name;
  bool isOn;
  SmartDevice(this.name, this.isOn);

  void turnOn();
  void turnOff();
}

class Light extends SmartDevice {
  int brightness;
  Light(this.brightness, super.name, super.isOn);
  void turnOn() {
    isOn = true;
    print("light turn on with brightness: $brightness");
  }

  void turnOff() {
    isOn = false;
    print("light is turn off.");
  }
}

class Fan extends SmartDevice {
  int speed;
  Fan(this.speed, super.name, super.isOn);
  void turnOn() {
    isOn = true;
    print("Fanturn on with with speed: $speed");
  }

  void turnOff() {
    isOn = false;
    print("Fan is turn off.");
  }
}

class AC extends SmartDevice {
  int temp;
  AC(this.temp, super.name, super.isOn);
  void turnOn() {
    isOn = true;
    print("AC turn on with tempreture: $temp");
  }

  void turnOff() {
    isOn = false;
    print("AC is turn off.");
  }
}

class SmartHome {
  List<SmartDevice> devices = [];

  void registerDevice(SmartDevice d) {
    devices.add(d);
  }

  void controlDevice(String name, bool on) {
    for (int i = 0; i < devices.length; i++) {
      if (devices[i].name == name) {
        if (on) {
          devices[i].turnOn();
        } else {
          devices[i].turnOff();
        }
      }
    }
  }

  void start() {
    registerDevice(Light(80, "Light", false));
    registerDevice(Fan(3, "Fan", false));
    registerDevice(AC(24, "AC", false));

    while (true) {
      print("\n1. Turn ON Device\n2. Turn OFF Device\n0. Exit");
      String? choice = stdin.readLineSync();

      if (choice == "0") {
        break;
      }

      if (choice == "1") {
        print("Enter device name:");
        String? name = stdin.readLineSync() ?? "";
        controlDevice(name, true);
      } else if (choice == "2") {
        print("Enter device name:");
        String? name = stdin.readLineSync() ?? "";
        controlDevice(name, false);
      }
    }
  }
}
