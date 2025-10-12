#include <SoftwareSerial.h>

// Create a SoftwareSerial port on pins 2 (RX) and 3 (TX)
SoftwareSerial wifiSerial(2, 3); // RX, TX

void setup() {
  Serial.begin(9600);        // Serial Monitor
  wifiSerial.begin(9600);    // RN-XV module
}

void loop() {
  if (wifiSerial.available()) {
    Serial.write(wifiSerial.read());
  }

  if (Serial.available()) {
    wifiSerial.write(Serial.read());
  }

}