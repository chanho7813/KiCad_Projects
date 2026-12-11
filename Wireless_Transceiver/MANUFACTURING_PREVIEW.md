# Manufacturing preview — educational use only

No fabrication or purchasing is requested. This project is a learning design, not a production release.

## Current revision
- Board revision: 96df64cc347b5f9e620bba85ecfc0931ef43160a
- User reported ERC, DRC and schematic parity passing after C2 spacing correction (not independently reproduced).
- 58.42 x 40.64 mm, 1.6 mm thickness, 2 copper layers, 563 track segments, 4 vias.
- Track length: 224.67 mm. Signal width 0.254 mm; supply and ground width 0.381 mm.
- Front and back GND zones must be refilled before plotting.
- 52 through-hole pads with 1 mm drills, and 4 vias with 0.3 mm drills, according to design file.

## Reference checks
WeAct V2.0 reference drawing: https://stm32-base.org/assets/pdf/boards/original-dimensions-STM32F411CEU6_WeAct_Black_Pill_V2.0.pdf
The schematic header pin ordering agrees with the drawing; pitch 2.54 mm, nominal row spacing 15.24 mm. Actual board fit and orientation are not verified.
Nordic supply specification: https://devzone.nordicsemi.com/cfs-file/__key/communityserver-discussions-components-files/4/nRF24L01P_5F00_PS_5F00_v1.0.pdf
3.3 V is within the chip's 1.9–3.6 V range. Actual module current and RF performance remain untested.
Reference module: https://www.sunrom.com/p/rf-module-2-4ghz-nrf24l01
Exact RF module manufacturer, MPN, dimensions, antenna clearance, capacitor body dimensions and socket fit are not confirmed.

## Export
On Windows with KiCad 10 installed, close KiCad and double-click export-preview.cmd.
The script runs ERC and DRC including zone refill and schematic parity; if checks return a failure it stops. It then exports seven Gerber layers and Excellon drill data into manufacturing-preview/gerber/. This script has not been executed in the assistant environment (KiCad CLI unavailable).
Inspect output in GerbView. Manual alternative: PCB editor > B to refill > File > Fabrication Outputs > Gerbers; select F.Cu, B.Cu, F.Mask, B.Mask, F.Silkscreen, B.Silkscreen and Edge.Cuts; generate drill files in Excellon format using same absolute origin. No paste layers needed for this THT-only board.
Reference: https://docs.kicad.org/10.0/en/cli/cli.html

## Pending checks if ever fabricating
- Verify actual module pin orientation and footprint/body clearance; antenna keepout against module manufacturer's instructions.
- Confirm 3.3 V supply capacity, capacitor effective capacitance and actual RF performance.
- Review 4 ERC and 5 DRC ignored rules; all custom schematic pins are passive, so electrical direction and supply adequacy are not validated by ERC.
- ERC, DRC, schematic parity, Gerber and drill inspection on latest saved board.
- Confirm fabrication stackup, holes, clearances and regulatory requirements; no production approval.
