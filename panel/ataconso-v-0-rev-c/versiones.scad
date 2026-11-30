// versiones.scad

// version del panel de ataconso. sigue la version de
// la placa con la que calza: v<mayor>.<menor> rev-<letra>
VERSION = "v0.1 rev-c";

ATACONSO_TEXTO = "ataconso";
ATACONSO_HP = 5;

// espesor del panel, mas grueso que PANEL_PROFUNDIDAD (2.4 mm) para
// que no se doble. el rebaje de los jacks crece en la misma medida,
// asi el jack sigue viendo 1.2 mm de panel y la tuerca la misma rosca
ATACONSO_PANEL_PROFUNDIDAD = 3.0;
ATACONSO_JACK_REBAJE_HONDO = ATACONSO_PANEL_PROFUNDIDAD - (PANEL_PROFUNDIDAD - JACK_REBAJE_HONDO);

// versiones
//
// v0.0.x (julio-noviembre 2026): el panel vivia en
// popusintes-cajas-paneles, junto con una caja de prueba, y seguia la
// version compartida de ese repositorio (la ultima fue v0.0.12)
//
// v0.1 rev-c: noviembre 2026. primer panel como parte de este
// repositorio. mismos agujeros que el panel v0.0.12 de
// popusintes-cajas-paneles, con los cambios que ya tienen atenu y suma:
// tornillos M3 en elipses horizontales de 6 x 3.4 mm, rebaje en la cara
// frontal alrededor de cada jack para la tuerca, panel de 3.0 mm de
// espesor y sin grabados en la cara trasera. la caja de prueba no se
// trae
