package uni14_ControlDeExcepciones.Ejercicios.Ejercicio14_8_2;

/**
 * Excepción personalizada que se lanza cuando se intenta aparear
 * a dos gatos del mismo sexo.
 * @author Saulolo
 */
public class ExcepcionApareamientoImposible extends Exception {

  public ExcepcionApareamientoImposible(String message) {

    super(message);
  }
}
