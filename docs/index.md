# ataconso

## Revisiones

- `rev-a`: experimento, no ha sido fabricado.
- `rev-b`: fabricado entre agosto y septiembre 2026, funcionó.
- `rev-c`: revisión activa (en desarrollo). Es la que se documenta abajo.

## Esquemático y placa (rev-c)

Generados automáticamente por GitHub Actions (con [kicad-retrata](https://github.com/piruetasxyz/kicad-retrata)) a partir de `hardware/ataconso-v-0-rev-c/ataconso-v-0-rev-c.kicad_sch` y `.kicad_pcb` en cada push que los modifica.

![Esquemático de ataconso rev-c](./images/ataconso-esquematico.svg)

![Placa de ataconso rev-c](./images/ataconso-placa.svg)

Render 3D de la placa:

<video src="./videos/ataconso-placa-3d-giro.mp4" autoplay loop muted playsinline width="540">Render 3D de la placa de ataconso rev-c.</video>

## Bill of materials (rev-c)

Generado a partir de `hardware/ataconso-v-0-rev-c/ataconso-v-0-rev-c.kicad_sch`.

<!-- BOM_TABLE_START -->

| Referencias | Cantidad | Valor | Huella | Descripción |
| --- | --- | --- | --- | --- |
| C3, C4 | 2 | 100n | Capacitor_SMD:C_0805_2012Metric_Pad1.18x1.45mm_HandSolder | Capacitor cerámico |
| C9, C13 | 2 | 22n | *(sin huella asignada)* | Capacitor cerámico |
| C10, C11, C12 | 3 | 100n | *(sin huella asignada)* | Capacitor cerámico |
| C14 | 1 | 1u | *(sin huella asignada)* | Capacitor cerámico |
| D1, D2 | 2 | D_Schottky | ataconso-v-0-rev-c:SOD-123FL_L2.8-W1.8-LS3.7-R-RD | Diodo Schottky |
| J1 | 1 | AudioJack2_SwitchT | ataconso-v-0-rev-c:Jack_3.5mm_QingPu_WQP-PJ398SM_Vertical | Jack de audio 3.5mm |
| J2 | 1 | Conn_02x05_Odd_Even | ataconso-v-0-rev-c:IDC-Header_2x05_P2.54mm_Vertical | Header 2x05 |
| R3 | 1 | 100k | *(sin huella asignada)* | Resistencia |
| R4, R6, R7 | 3 | 1k | *(sin huella asignada)* | Resistencia |
| R5 | 1 | 10k | *(sin huella asignada)* | Resistencia |
| RV3, RV4 | 2 | b100k | *(sin huella asignada)* | Potenciómetro |
| U1 | 1 | TL072 | *(sin huella asignada)* | Amplificador operacional dual |
| U3, U4 | 2 | NE555D | Package_SO:SOIC-8_3.9x4.9mm_P1.27mm | Timer:NE555D |

22 componentes en total. Los ítems marcados *(sin huella asignada)* todavía no están completos en el esquemático — hay que completarlos antes de generar gerbers o comprar partes para esta revisión.

<!-- BOM_TABLE_END -->
