# Smart Phone Case ğŸ“±âš¡

> **IoT Smart Phone Case Hardware & Mobile Ecosystem.**  
> Featuring BLE telemetry, capacitive touch interaction, ambient RGB notifications, and dual iOS/Android SDKs.

---

## ğŸ—ï¸ Architecture & Modules

```
â”œâ”€â”€ firmware/         # ESP32-C3 / Arduino Embedded C++ Firmware
â”œâ”€â”€ mobile_app/
â”‚   â”œâ”€â”€ ios/          # Native iOS CoreBluetooth Framework (Swift)
â”‚   â””â”€â”€ android/      # Native Android BLE Service (Kotlin)
â””â”€â”€ hardware/         # Schematics, Pinout & Bill of Materials (BOM)
```

## ğŸ”Œ Hardware Specifications
- **MCU**: ESP32-C3 (Ultra-low power RISC-V, 2.4GHz Wi-Fi & BLE 5.0)
- **Sensors**: Capacitive Touch Sensor, Battery Fuel Gauge ADC
- **Output**: Addressable NeoPixel RGB LED Strip
- **Battery**: 450mAh Li-Po with USB-C Charging IC (TP4056)

---

## ğŸ›¡ï¸ License
MIT License. Created by [Koray TaÅŸan](https://github.com/korrayt).
