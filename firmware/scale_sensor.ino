#include <HX711.h>
HX711 scale;
void setup() {
  Serial.begin(9600);
  scale.begin(5, 4);
}
void loop() {
  long reading = scale.get_units();
  Serial.print("Weight: ");
  Serial.println(reading);
  delay(500);
}
