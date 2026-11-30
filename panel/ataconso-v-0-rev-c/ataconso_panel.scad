// ataconso_panel.scad
// agujeros copiados del layout de rack/src/Ataconso.cpp, igual que el
// panel que estaba en popusintes-cajas-paneles: columna unica centrada
// (ataconso no tiene canales a/b), perilla + entrada de frecuencia,
// perilla + entrada de timbre, salida y luz
//
// todavia no estan copiados de la placa de esta revision
// (../../hardware/ataconso-v-0-rev-c/ataconso-v-0-rev-c.kicad_pcb),
// porque la placa de rev-c esta en desarrollo. cuando este lista, pasar
// a coordenadas de kicad como en los paneles de atenu y suma

include <../../terceros/popusintes-cajas-paneles/comun/comun.scad>
include <./versiones.scad>

module ataconso_panel() {
  ancho = MODULO_ANCHO * ATACONSO_HP;
  alto  = MODULO_ALTURA_3U;

  COLUMNA = 0.5;

  FRECUENCIA_Y = 0.20;
  ENTRADA_FRECUENCIA_Y = FRECUENCIA_Y + ESPACIADO_DELTA_Y_BOTON_ENTRADA;

  TIMBRE_Y = 0.45;
  ENTRADA_TIMBRE_Y = TIMBRE_Y + ESPACIADO_DELTA_Y_BOTON_ENTRADA;

  SALIDA_Y = 0.90;
  LUZ_Y = SALIDA_Y - ESPACIADO_DELTA_Y_SALIDA_LUZ;

  JACKS_Y = [ENTRADA_FRECUENCIA_Y, ENTRADA_TIMBRE_Y, SALIDA_Y];

  difference() {
    panel_base(ancho, alto, ATACONSO_PANEL_PROFUNDIDAD);

    union() {
      agujeros_tornillos(ancho, alto, espesor = ATACONSO_PANEL_PROFUNDIDAD, ambos_lados = false, elipse = true);

      agujero_perilla(ancho, alto, COLUMNA, FRECUENCIA_Y);
      agujero_perilla(ancho, alto, COLUMNA, TIMBRE_Y);

      for (y = JACKS_Y) {
        agujero_jack(ancho, alto, COLUMNA, y);
        rebaje_jack(ancho, alto, COLUMNA, y,
          ATACONSO_PANEL_PROFUNDIDAD, ATACONSO_JACK_REBAJE_HONDO);
      }

      agujero_led(ancho, alto, COLUMNA, LUZ_Y);
    }
  }
}
