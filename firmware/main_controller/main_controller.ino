#include <HX711.h>
#include <DallasTemperature.h>
#include "BluetoothSerial.h"
HX711 scale;
DallasTemperature sensors;
BluetoothSerial SerialBT;
void setup() {
  Serial.begin(9600);
  scale.begin(5, 4);
  sensors.begin();
  SerialBT.begin("CoreCase");
}
void loop() {
  long weight = scale.get_units();
  sensors.requestTemperatures();
  float tempC = sensors.getTempCByIndex(0);
  String data = "Weight:" + String(weight) + "g, Temp:" + String(tempC) + "C";
  Serial.println(data);
  SerialBT.println(data);
  delay(1000);
}
