# ataconso

## About

ataconso is an open source hardware module by [piruetas](https://piruetas.xyz), part of popusintes. The board is made in KiCad 10 with its own local footprint and 3D model libraries, included in each revision's `bibliotecas/` folder, and the panel is made in OpenSCAD with the shared modules from [popusintes-cajas-paneles](https://github.com/piruetasxyz/popusintes-cajas-paneles), included as a git submodule in `terceros/`. Hardware is licensed under CERN-OHL-P-2.0, and the panel and documentation under CC-BY-SA-4.0 (see [LICENSE.md](./LICENSE.md)). Documentation, schematic, board render and bill of materials (in Spanish): <https://piruetas.xyz/ataconso/>.

## Acerca de

Módulo de [piruetas](https://piruetas.xyz), parte de popusintes, hecho en KiCad y publicado como hardware de código abierto.

<!-- TODO: describir qué hace ataconso. -->

Documentación, esquemático, placa y Bill of materials: <https://piruetas.xyz/ataconso/>.

## Revisiones

- `rev-a`: experimento, no ha sido fabricado. No está en este repositorio.
- `rev-b`: fabricado entre agosto y septiembre 2026, funcionó. Dos NE555, alimentación por jack de barril y salida de audio por bornera.
- `rev-c`: revisión activa (en desarrollo), en formato eurorack: header de alimentación de 10 pines (±12V), NA556 y TL072.

### Notas sobre rev-b

El circuito es un generador de tonos escalonados (el clásico "Atari Punk Console"): un NE555 astable (U1, con R1 10k, RV1 470k y C1 10n, de 150 Hz a 14 kHz aprox.) dispara un NE555 monoestable (U2, con RV2 470k, R2 1k y C3 100n). La salida de U2 pasa por C5 (100µ) a la bornera J1. La alimentación entra por el jack de barril J2, pasa por el interruptor SW1 y por el diodo de protección D1 (1N4007), y el LED D2 indica que está encendido. La placa mide 100 × 20 mm, que ya es un tamaño válido para eurorack.

Problemas conocidos, para no repetirlos:

- El pad 2 (GND) de C4 no está conectado al plano de tierra (el DRC lo marca como conexión faltante, también después de rellenar las zonas). En las placas fabricadas el pin CONT de U2 queda sin su condensador de filtro. Funciona porque ese condensador es opcional, pero el ancho de pulso del monoestable queda más expuesto a ruido.
- No hay condensadores de desacoplo en la alimentación: C2 y C4 van a los pines CONT, no entre VCC y GND. Falta un 100n junto a cada 555 y un electrolítico después de D1. Los 555 bipolares generan picos de corriente en cada conmutación.
- El valor de U1 y U2 dice `NE555D`, pero la huella es DIP-8. El sufijo "D" es el encapsulado SOIC: quien compre según la BOM recibe chips que no calzan en el zócalo.
- RV1 y RV2 son trimmers (Piher PT-6), no potenciómetros de panel.
- El pin 1 de RV1 y RV2 queda al aire. Conviene unirlo al cursor: si el cursor de RV2 pierde contacto, la resistencia de tiempo del monoestable queda abierta y la salida se queda en alto.
- La salida no tiene resistencia en serie ni control de volumen.
- No tiene agujeros de montaje.
- El ERC muestra dos errores de pines de alimentación sin fuente (falta `PWR_FLAG`) y varios símbolos de la zona de alimentación fuera de la grilla. Son detalles del esquemático y no afectan a la placa.

### Pendientes para rev-c

- [ ] Actualizar la placa desde el esquemático (Herramientas → Actualizar PCB desde esquemático): la placa todavía tiene componentes de rev-b y el DRC muestra diferencias con el esquemático.
- [ ] Asignar huellas a los componentes que no tienen (ver la BOM en [docs](./docs/index.md)).
- [ ] La serigrafía todavía dice `rev-b 08-2026`.
- [ ] Copiar las posiciones de los agujeros del panel desde la placa, como en atenu y suma: hoy vienen del layout del módulo de VCV Rack.

## Estructura del repositorio

- [hardware/ataconso-v-0-rev-b](./hardware/ataconso-v-0-rev-b): proyecto de KiCad de rev-b (esquemático y placa).
- [hardware/ataconso-v-0-rev-b-fab](./hardware/ataconso-v-0-rev-b-fab): gerbers y archivos de taladrado con que se fabricó rev-b. También están comprimidos en [ataconso-v-0-rev-b-fab.zip](./hardware/ataconso-v-0-rev-b-fab.zip), para subirlos directamente al fabricante.
- [hardware/ataconso-v-0-rev-c](./hardware/ataconso-v-0-rev-c): proyecto de KiCad de rev-c (en desarrollo), con la hoja `fuente-alimentacion.kicad_sch`.
- [panel/ataconso-v-0-rev-c](./panel/ataconso-v-0-rev-c): archivos fuente de OpenSCAD del panel de 5 HP para rev-c. Se abre [ataconso.scad](./panel/ataconso-v-0-rev-c/ataconso.scad). La versión grabada y el espesor están en [versiones.scad](./panel/ataconso-v-0-rev-c/versiones.scad).
- [terceros/popusintes-cajas-paneles](https://github.com/piruetasxyz/popusintes-cajas-paneles): submódulo de git con las constantes eurorack y las funciones y módulos de OpenSCAD compartidos entre las cajas y paneles de popusintes. Para clonar el repositorio con el submódulo: `git clone --recursive https://github.com/piruetasxyz/ataconso.git`, o `git submodule update --init` si ya estaba clonado.
- `hardware/<revisión>/bibliotecas`: huellas y modelos 3D usados por cada proyecto que no vienen con KiCad. Van en el repositorio para que el proyecto de KiCad se abra sin instalar bibliotecas adicionales.
- [docs](./docs): documentación, publicada en <https://piruetas.xyz/ataconso/>. El video del render 3D de la placa lo genera [kicad-visor](https://github.com/piruetasxyz/kicad-visor) con el estilo estándar de popusintes, y las capturas del esquemático y de la placa, y la tabla de Bill of materials, las genera [kicad-retrata](https://github.com/piruetasxyz/kicad-retrata) en cada push (ver [kicad-retrata.yml](./kicad-retrata.yml)).
- [LICENSES](./LICENSES): textos completos de las licencias.

## Historia

La placa estaba en [popusintes-esquematicos-placas](https://github.com/piruetasxyz/popusintes-esquematicos-placas) y el panel en [popusintes-cajas-paneles](https://github.com/piruetasxyz/popusintes-cajas-paneles). Los dos se movieron a este repositorio en noviembre 2026, y el historial de git anterior está en esos repositorios.

## Fabricación

Como es hardware de código abierto, los archivos fuente de KiCad, los archivos de fabricación y la Bill of materials están publicados para que cualquiera pueda estudiar, modificar y fabricar el diseño. piruetas no da soporte para unidades fabricadas o armadas por terceros.

## Créditos

- Aarón Montoya-Moraga: investigación, esquemático, PCB, panel, fabricación y documentación.

## Licencia

ataconso es (c) 2026 piruetas SpA / Aarón Montoya-Moraga.

- Hardware (`hardware/`): [CERN-OHL-P-2.0](./LICENSES/CERN-OHL-P-2.0.txt).
- Panel (`panel/`): [CC-BY-SA-4.0](./LICENSES/CC-BY-SA-4.0.txt).
- Documentación (`docs/`): [CC-BY-SA-4.0](./LICENSES/CC-BY-SA-4.0.txt).
- Biblioteca compartida (`terceros/popusintes-cajas-paneles`): submódulo con su propia licencia, MIT.
- El nombre, logo y marca de piruetas no están cubiertos por estas licencias: ver [LicenseRef-piruetas-branding](./LICENSES/LicenseRef-piruetas-branding.txt).

Ver [LICENSE.md](./LICENSE.md) para los detalles. El repositorio sigue la especificación [REUSE](https://reuse.software/).

### Pendiente antes de certificar con OSHWA

Algunos archivos de `bibliotecas/` no son trabajo propio y hoy [REUSE.toml](./REUSE.toml) los marca como CERN-OHL-P-2.0 de piruetas junto con todo `hardware/**` (los mismos casos documentados en [atenu](https://github.com/piruetasxyz/atenu#pendiente-antes-de-certificar-con-oshwa)):

- `PJ398SM.step` y la huella `Jack_3.5mm_QingPu_WQP-PJ398SM_Vertical`: [clacktronics/AudioJacks](https://github.com/clacktronics/AudioJacks), MIT.
- `ALPHA-RD901F-40.step`: [dhaillant/kicad-3dmodels](https://github.com/dhaillant/kicad-3dmodels), GPL-3.0.
- Huella `POT_TH_Alps_RK09K_Single_Vertical`: muy probablemente la biblioteca de KiCad, rotada (no confirmado).
- Huella `IDC-Header_2x05_P2.54mm_Vertical` y modelo `IDC-Header_2x05_P2.54mm_Vertical.step`: biblioteca de KiCad, CC-BY-SA-4.0 con la excepción de KiCad para diseños.
- Huella y modelos `SOD-123FL_L2.8-W1.8-LS3.7-R-RD`: EasyEDA/LCSC, convertidos con `easyeda2kicad`, sin licencia clara.
