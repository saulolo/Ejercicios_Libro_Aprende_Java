package uni14_ControlDeExcepciones.Teoria;

public class ExcepcionAlturaFueraDeRango extends Exception {

  public ExcepcionAlturaFueraDeRango() {
    System.out.println("ExcepcionAlturaFueraDeRango: La altura está fuera del rango permitido.");
  }
}
