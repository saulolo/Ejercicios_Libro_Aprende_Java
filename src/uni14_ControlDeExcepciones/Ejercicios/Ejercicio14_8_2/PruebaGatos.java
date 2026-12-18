package uni14_ControlDeExcepciones.Ejercicios.Ejercicio14_8_2;

/**
 * Modifica la clase Gato vista anteriormente añadiendo el métod apareaCon. Este métod debe comprobar que los gatos
 * son de distinto sexo, tras lo cual, genera un nuevo gato. Por ejemplo, sería válido algo como Gato
 * cria = garfield.apareaCon(lisa). En caso de que los gatos sean del mismo sexo, el métod debe generar la excepción
 * ExcepcionApareamientoImposible. Crea un programa desde el que se pruebe el métod.
 * @author Saulolo
 */
public class PruebaGatos {

  public static void main(String[] args) {
    Gato garfield = new Gato("Garfield", 5, 'M');
    Gato lisa = new Gato("Lisa", 3, 'H');
    Gato tom = new Gato("Tom", 4, 'M');

    System.out.println("=== 1. PRUEBA DE APAREAMIENTO VÁLIDO (Distinto sexo) ===");
    try {
      Gato cria = garfield.apareaCon(lisa);
      System.out.println("¡Apareamiento exitoso!");
      System.out.println(cria);
    } catch (ExcepcionApareamientoImposible e) {
      System.out.println("Error: " + e.getMessage());
    }


    System.out.println("\n=== 2. PRUEBA DE APAREAMIENTO INVÁLIDO (Mismo sexo) ===");
    try {
      Gato criaFallida = garfield.apareaCon(tom);
      System.out.println(criaFallida);
    } catch (ExcepcionApareamientoImposible e) {
      System.out.println("Excepción capturada con éxito: " + e.getMessage());
    }
  }
}