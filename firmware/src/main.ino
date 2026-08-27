/*
 * Smart Phone Case Firmware (ESP32-C3 / BLE)
 * Developer: Koray TaÅŸan
 * Features: BLE Telemetry, Battery Level, RGB Notification LEDs, Touch Sensor
 */

#include <BLEDevice.h>
#include <BLEServer.h>
#include <BLEUtils.h>
#include <BLE2902.h>

#define SERVICE_UUID        "4fafc201-1fb5-459e-8fcc-c5c9c331914b"
#define CHARACTERISTIC_UUID "beb5483e-36e1-4688-b7f5-ea07361b26a8"

#define PIN_BATTERY_ADC     A0
#define PIN_RGB_LED         8
#define PIN_TOUCH_SENSOR    4

BLEServer* pServer = NULL;
BLECharacteristic* pCharacteristic = NULL;
bool deviceConnected = false;

class MyServerCallbacks: public BLEServerCallbacks {
    void onConnect(BLEServer* pServer) {
      deviceConnected = true;
    }
    void onDisconnect(BLEServer* pServer) {
      deviceConnected = false;
      pServer->startAdvertising();
    }
};

void setup() {
  Serial.begin(115200);
  pinMode(PIN_RGB_LED, OUTPUT);
  pinMode(PIN_TOUCH_SENSOR, INPUT_PULLUP);

  BLEDevice::init("SmartPhoneCase-Core");
  pServer = BLEDevice::createServer();
  pServer->setCallbacks(new MyServerCallbacks());

  BLEService *pService = pServer->createService(SERVICE_UUID);
  pCharacteristic = pService->createCharacteristic(
                      CHARACTERISTIC_UUID,
                      BLECharacteristic::PROPERTY_READ   |
                      BLECharacteristic::PROPERTY_WRITE  |
                      BLECharacteristic::PROPERTY_NOTIFY
                    );
  pCharacteristic->addDescriptor(new BLE2902());
  pService->start();

  BLEAdvertising *pAdvertising = BLEDevice::getAdvertising();
  pAdvertising->addServiceUUID(SERVICE_UUID);
  pAdvertising->setScanResponse(true);
  pAdvertising->setMinPreferred(0x06);
  BLEDevice::startAdvertising();
  Serial.println("Smart Phone Case BLE Ready!");
}

void loop() {
  if (deviceConnected) {
    int rawBatt = analogRead(PIN_BATTERY_ADC);
    float voltage = (rawBatt / 4095.0) * 3.3 * 2.0; // Voltage divider
    int battPercent = constrain(map(voltage * 100, 320, 420, 0, 100), 0, 100);

    String telemetry = "BATT:" + String(battPercent) + "%;TOUCH:" + String(digitalRead(PIN_TOUCH_SENSOR));
    pCharacteristic->setValue(telemetry.c_str());
    pCharacteristic->notify();
  }
  delay(1000);
}
