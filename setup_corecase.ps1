# CoreCase Proje Yapısı Oluşturma Scripti
$basePath = "E:\kreativecore_upload\32_phone_case"

# Klasörleri oluştur
$folders = @(
    "$basePath\hardware_design",
    "$basePath\firmware",
    "$basePath\mobile_app\android",
    "$basePath\mobile_app\ios",
    "$basePath\docs",
    "$basePath\tests"
)

foreach ($folder in $folders) {
    if (-not (Test-Path $folder)) {
        New-Item -ItemType Directory -Path $folder | Out-Null
    }
}

# Firmware dosyaları
@"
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
"@ | Set-Content "$basePath\firmware\scale_sensor.ino"

@"
#include <OneWire.h>
#include <DallasTemperature.h>
#define ONE_WIRE_BUS 2
OneWire oneWire(ONE_WIRE_BUS);
DallasTemperature sensors(&oneWire);
void setup() {
  Serial.begin(9600);
  sensors.begin();
}
void loop() {
  sensors.requestTemperatures();
  float tempC = sensors.getTempCByIndex(0);
  Serial.print("Temperature: ");
  Serial.println(tempC);
  delay(1000);
}
"@ | Set-Content "$basePath\firmware\thermometer.ino"

@"
#include "BluetoothSerial.h"
BluetoothSerial SerialBT;
void setup() {
  Serial.begin(9600);
  SerialBT.begin("CoreCase");
}
void loop() {
  if (Serial.available()) {
    SerialBT.write(Serial.read());
  }
  if (SerialBT.available()) {
    Serial.write(SerialBT.read());
  }
}
"@ | Set-Content "$basePath\firmware\bluetooth_module.ino"

@"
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
"@ | Set-Content "$basePath\firmware\main_controller.ino"

# Android dosyaları
@"
class MainActivity : AppCompatActivity() {
    private lateinit var bluetoothService: BluetoothService
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_main)
        bluetoothService = BluetoothService()
        bluetoothService.connect("CoreCase")
    }
}
"@ | Set-Content "$basePath\mobile_app\android\MainActivity.kt"

@"
class BluetoothService {
    private val adapter: BluetoothAdapter? = BluetoothAdapter.getDefaultAdapter()
    fun connect(deviceName: String): BluetoothSocket? {
        val device = adapter?.bondedDevices?.find { it.name == deviceName }
        val uuid = device?.uuids?.first()?.uuid
        val socket = device?.createRfcommSocketToServiceRecord(uuid!!)
        socket?.connect()
        return socket
    }
}
"@ | Set-Content "$basePath\mobile_app\android\BluetoothService.kt"

@"
@Composable
fun MeasurementScreen(weight: String, temperature: String) {
    Column {
        Text("Weight: $weight g", fontSize = 24.sp)
        Text("Temperature: $temperature °C", fontSize = 24.sp)
    }
}
"@ | Set-Content "$basePath\mobile_app\android\MeasurementScreen.kt"

# iOS dosyaları
@"
import CoreBluetooth
class BluetoothManager: NSObject, CBCentralManagerDelegate {
    var centralManager: CBCentralManager!
    override init() {
        super.init()
        centralManager = CBCentralManager(delegate: self, queue: nil)
    }
    func centralManagerDidUpdateState(_ central: CBCentralManager) {
        if central.state == .poweredOn {
            central.scanForPeripherals(withServices: nil, options: nil)
        }
    }
}
"@ | Set-Content "$basePath\mobile_app\ios\BluetoothManager.swift"

@"
struct MeasurementView: View {
    @State var weight: Double = 0.0
    @State var temperature: Double = 0.0
    var body: some View {
        VStack {
            Text("Weight: \(weight, specifier: "%.1f") g")
            Text("Temperature: \(temperature, specifier: "%.1f") °C")
        }
    }
}
"@ | Set-Content "$basePath\mobile_app\ios\MeasurementView.swift"

# Test dosyaları
@"
import serial
ser = serial.Serial('COM3', 9600)
while True:
    data = ser.readline().decode().strip()
    print("Sensor Output:", data)
"@ | Set-Content "$basePath\tests\sensor_test.py"

@"
import bluetooth
target_name = "CoreCase"
nearby_devices = bluetooth.discover_devices()
for bdaddr in nearby_devices:
    if target_name == bluetooth.lookup_name(bdaddr):
        print("Found CoreCase at", bdaddr)
"@ | Set-Content "$basePath\tests\bluetooth_test.py"
