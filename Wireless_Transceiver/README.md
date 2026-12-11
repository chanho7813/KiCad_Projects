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
- Schematic ERC, original routing DRC, and schematic/PCB consistency were reported clean in KiCad by the user (before the new placement revision; excluded rules still require review).
- Latest revision: corrected RF socket handedness to match a rotation of KiCad's reference nRF24L01_Breakout footprint, moved capacitors toward RF supply pins, rerouted all 12 required pad-to-pad connections with 4 vias, added F.Cu/B.Cu GND zones. Track length 716.35 -> 219.59 mm; 563 segments from grid routing, not manually smoothed.
- Assembly outline guides on Dwgs.User are indicative. Actual nRF24 module revision, orientation, antenna clearance, capacitor dimensions and socket height still require physical verification.
- Latest revision has not yet passed KiCad DRC. Zones are unfilled until KiCad refills them. Keep RF antenna over carrier edge; do not fabricate until verified.
- KiCad CLI not available; file parser, ERC, DRC, footprint pin orientation, manufacturing and electrical operation have NOT been verified. Do not fabricate before checking.
- No firmware or Gerber files yet.

## Sources
- https://github.com/WeActStudio/WeActStudio.MiniSTM32F4x1
- https://stm32-base.org/boards/STM32F411CEU6-WeAct-Black-Pill-V2.0.html
- https://nrf24.github.io/RF24/index.html
- https://dev-docs.kicad.org/en/file-formats/

- https://stm32-base.org/assets/pdf/boards/original-dimensions-STM32F411CEU6_WeAct_Black_Pill_V2.0.pdf
- https://gitlab.com/kicad/libraries/kicad-footprints/-/blob/bd45a26976a766e37c3b661221aaf4ca6efcc075/RF_Module.pretty/nRF24L01_Breakout.kicad_mod
