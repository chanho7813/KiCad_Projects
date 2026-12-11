# STM32 wireless transceiver — Rev A (engineering draft)

Two identical USB-powered nodes; STM32F411 Black Pill + standard non-PA/LNA nRF24L01+ 2.4 GHz module. USB CDC and SPI2 firmware are planned, not implemented. Use onboard user LED and button. No battery, OLED or bare MCU yet.

## Connections

| nRF24 pin | Function | Black Pill |
|---|---|---|
| 1 | GND | P1.2 |
| 2 | 3.3 V | P1.3 |
| 3 | CE | PA8 (P2.5) |
| 4 | CSN | PB12 (P2.1) |
| 5 | SCK | PB13 (P2.2) |
| 6 | MOSI | PB15 (P2.4) |
| 7 | MISO | PB14 (P2.3) |
| 8 | IRQ | PB1 (P1.6) |

C1 100nF and C2 10uF nonpolar ceramic, radial lead pitch 2.54 mm, across RF supply. Confirm actual cap body diameter, connector fit and current budget. USB only; never connect 5V to RF VCC. Module orientation and pin 1 must be physically checked; antenna should overhang carrier edge, not face MCU or copper. Header pitch 2.54mm, row spacing 15.24mm assumed from board drawing; measure actual board before order. Socket J3 pin 1 is square; the standard reference pattern is rotated so the module extends toward the lower board edge. Black Pill USB faces left on board. PCB outline 58.42 x 40.64 mm. Front and back GND zones are now defined; press B in KiCad to fill before DRC.

## Status
- Educational design only; user does not intend fabrication.
- User reported ERC, DRC and schematic parity passing after C2 spacing correction. Not independently reproduced; excluded rules still require review.
- Latest layout: corrected RF socket handedness, capacitors near RF power pins, front/back GND zones; 224.67 mm total tracks, 563 segments, 4 vias.
- Actual module orientation, antenna clearance, capacitor dimensions, socket height and power integrity remain unverified.
- See [BOM.csv](BOM.csv) and [MANUFACTURING_PREVIEW.md](MANUFACTURING_PREVIEW.md).
- Run export-preview.cmd locally with KiCad 10 to generate educational Gerber/drill files and reports. KiCad CLI unavailable in assistant environment; export script not run. No manufacturing files committed.
- No firmware or hardware testing yet. Not approved for fabrication.

## Sources
- https://github.com/WeActStudio/WeActStudio.MiniSTM32F4x1
- https://stm32-base.org/boards/STM32F411CEU6-WeAct-Black-Pill-V2.0.html
- https://nrf24.github.io/RF24/index.html
- https://dev-docs.kicad.org/en/file-formats/

- https://stm32-base.org/assets/pdf/boards/original-dimensions-STM32F411CEU6_WeAct_Black_Pill_V2.0.pdf
- https://gitlab.com/kicad/libraries/kicad-footprints/-/blob/bd45a26976a766e37c3b661221aaf4ca6efcc075/RF_Module.pretty/nRF24L01_Breakout.kicad_mod
