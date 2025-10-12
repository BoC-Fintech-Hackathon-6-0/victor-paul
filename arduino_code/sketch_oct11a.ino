#include <SoftwareSerial.h>

// Create a SoftwareSerial port on pins 2 (RX) and 3 (TX)
SoftwareSerial wifiSerial(2, 3); // RX, TX

#define IR_SENSOR 5   // OUT pin connected to D2


int counter = 0;
int lastState = LOW; 
unsigned long lastLowTime = 0;
const unsigned long TIMEOUT = 10000;
bool setupM = 1;

void setup() {
  pinMode(IR_SENSOR, INPUT);
  Serial.begin(9600);        // Serial Monitor
  wifiSerial.begin(9600);    // RN-XV module 

  Serial.print("Ready");
  delay(1500);
  wifiSerial.print("$");
  delay(1000);
  wifiSerial.print("$");
  delay(1000); 
  wifiSerial.println("$");
  delay(1000);
}

void loop() {

  if (wifiSerial.available()) {
    Serial.write(wifiSerial.read());
  }

  if (Serial.available()) {
    wifiSerial.write(Serial.read());
  }

  int currentState = digitalRead(IR_SENSOR);
  unsigned long currentTime = millis();

  // if(setupM==0){
  //   delay(100);
  // }

  // Detect change from LOW -> HIGH
  if (lastState == HIGH && currentState == LOW) {
    counter++;
    Serial.print("Object count: ");
    Serial.println(counter);
    
    lastLowTime = currentTime;
    setupM = 0;
  }

  if (counter>0 && (currentTime - lastLowTime > TIMEOUT)) {
    Serial.println("TIMEOUT!");


    wifiSerial.print("$");
    delay(1000);
    wifiSerial.print("$");
    delay(1000);
    wifiSerial.println("$");
    delay(1000);

    String request = "GET /api/add_tokens?amount=" + String(counter) + " HTTP/1.1";
    wifiSerial.println("open 192.168.50.70 3000");
    delay(1000);
    wifiSerial.println(request);
    delay(1000);
    wifiSerial.println("Host: 192.168.50.70");
    delay(1000);
    wifiSerial.println("Connection: close");
    delay(1000);
    wifiSerial.println();

    counter = 0; 
    lastLowTime = currentTime;
  }


  lastState = currentState;
  // delay(20);  // small debounce delay
}