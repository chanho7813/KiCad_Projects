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

C1 100nF and C2 10uF nonpolar ceramic, radial lead pitch 2.54 mm, across RF supply. Confirm actual cap body diameter, connector fit and current budget. USB only; never connect 5V to RF VCC. Module orientation and pin 1 must be physically checked; antenna should overhang carrier edge, not face MCU or copper. Header pitch 2.54mm, row spacing 15.24mm assumed from board drawing; measure actual board before order. Socket J3 pin 1 is square. Black Pill USB faces left on board. PCB outline 58.42 x 40.64 mm. No ground plane yet.

## Status
- Generated schematic, local symbol and footprint libraries, and two-layer PCB routing draft.
- Grid router attempted 12 connections; 2 unrouted: RF_CSN:J2.1, SPI2_MOSI:J2.4. This is not KiCad DRC.
- KiCad CLI not available; file parser, ERC, DRC, footprint pin orientation, manufacturing and electrical operation have NOT been verified. Do not fabricate before checking.
- No firmware or Gerber files yet.

## Sources
- https://github.com/WeActStudio/WeActStudio.MiniSTM32F4x1
- https://stm32-base.org/boards/STM32F411CEU6-WeAct-Black-Pill-V2.0.html
- https://nrf24.github.io/RF24/index.html
- https://dev-docs.kicad.org/en/file-formats/
