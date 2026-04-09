// Ghost Murmur Tier 2 — Dual HMC5883L Gradiometer Firmware
// ESP32 or Arduino Uno/Mega
//
// Wiring:
//   Both sensors share SDA, SCL, GND, 3.3V
//   Sensor 1 ADDR pin → GND   (I2C address 0x1E)
//   Sensor 2 ADDR pin → 3.3V  (I2C address 0x1F)
//
// Mount both sensors on a 20 cm non-magnetic rod (wood or PVC).
// Sensor 1 rests against chest (left of sternum), Z-axis pointing in.
// Sensor 2 points away from body.
//
// Capture output: cat /dev/ttyUSB0 > capture.csv  (Ctrl+C after 30s)

#include <Wire.h>

#define ADDR_S1       0x1E
#define ADDR_S2       0x1F
#define HMC_CONFIG_A  0x00
#define HMC_CONFIG_B  0x01
#define HMC_MODE      0x02
#define HMC_DATA_X_H  0x03
#define SAMPLE_MS     10    // 100 Hz

void hmc_init(uint8_t addr) {
  Wire.beginTransmission(addr);
  Wire.write(HMC_CONFIG_A);
  Wire.write(0x78);  // 8-sample avg, 75 Hz ODR, normal mode
  Wire.endTransmission();

  Wire.beginTransmission(addr);
  Wire.write(HMC_CONFIG_B);
  Wire.write(0x20);  // ±1.3 Gauss range → 1090 LSB/Gauss
  Wire.endTransmission();

  Wire.beginTransmission(addr);
  Wire.write(HMC_MODE);
  Wire.write(0x00);  // continuous measurement
  Wire.endTransmission();
}

void hmc_read(uint8_t addr, int16_t *x, int16_t *y, int16_t *z) {
  Wire.beginTransmission(addr);
  Wire.write(HMC_DATA_X_H);
  Wire.endTransmission();
  Wire.requestFrom(addr, (uint8_t)6);
  *x = (Wire.read() << 8) | Wire.read();
  *z = (Wire.read() << 8) | Wire.read();  // HMC5883L byte order: X, Z, Y
  *y = (Wire.read() << 8) | Wire.read();
}

void setup() {
  Serial.begin(115200);
  Wire.begin();
  delay(100);
  hmc_init(ADDR_S1);
  hmc_init(ADDR_S2);
  delay(100);
  Serial.println("t_ms,s1x,s1y,s1z,s2x,s2y,s2z");
}

void loop() {
  static uint32_t last = 0;
  if (millis() - last < SAMPLE_MS) return;
  last = millis();

  int16_t x1,y1,z1, x2,y2,z2;
  hmc_read(ADDR_S1, &x1, &y1, &z1);
  hmc_read(ADDR_S2, &x2, &y2, &z2);

  Serial.print(millis()); Serial.print(',');
  Serial.print(x1);       Serial.print(',');
  Serial.print(y1);       Serial.print(',');
  Serial.print(z1);       Serial.print(',');
  Serial.print(x2);       Serial.print(',');
  Serial.print(y2);       Serial.print(',');
  Serial.println(z2);
}
