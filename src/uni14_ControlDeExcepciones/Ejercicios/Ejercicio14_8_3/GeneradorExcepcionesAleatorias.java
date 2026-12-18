package uni14_ControlDeExcepciones.Ejercicios.Ejercicio14_8_3;

import java.io.FileNotFoundException;
import java.io.IOException;

/**
 * Realiza un programa que genere una excepción de forma aleatoria de entre las siguientes excepciones:
 * NumberFormatException, IOException, FileNotFoundException, IndexOutOfBoundsException y ArithmeticException.
 * @author Saulolo
 */
public class GeneradorExcepcionesAleatorias {

  public static void main(String[] args) {


    System.out.println("=== EXCEPCIONES ===" );

    System.out.println("== Lanzando el generador de excepciones aleatorias... ==");

    // Generamos un número aleatorio entre 1 y 5
    int opcion = (int) (Math.random() * 5) + 1;

    try {
      // Disparamos una excepción según el número aleatorio
      switch (opcion) {
        case 1:
          System.out.println("-> Simulando: NumberFormatException");
          // Intentar convertir una letra a número genera esta excepción
          int numero = Integer.parseInt("HolaMundo");
          break;

        case 2:
          System.out.println("-> Simulando: IOException");
          // Lanzamos una IOException genérica de entrada/salida
          throw new IOException("Error de lectura/escritura en el dispositivo de E/S.");

        case 3:
          System.out.println("-> Simulando: FileNotFoundException");
          // Lanzamos una excepción de archivo no encontrado
          throw new FileNotFoundException("El fichero 'datos.txt' no existe en la ruta especificada.");

        case 4:
          System.out.println("-> Simulando: IndexOutOfBoundsException");
          // Intentar acceder a una posición que no existe en un array de tamaño 2
          int[] array = {10, 20};
          int error = array[10];
          break;

        case 5:
          System.out.println("-> Simulando: ArithmeticException");
          // Dividir por cero genera esta excepción aritmética
          int resultado = 10 / 0;
          break;

        default:
          break;
      }

      // ----------------------------------------------------
      // CAPTURAS ESPECÍFICAS
      // ----------------------------------------------------
    } catch (FileNotFoundException e) {
      System.out.println("\n📂 [Capturada FileNotFoundException]: " + e.getMessage());

    } catch (IOException e) {
      System.out.println("\n💾 [Capturada IOException]: " + e.getMessage());

    } catch (NumberFormatException e) {
      System.out.println("\n🔢 [Capturada NumberFormatException]: Formato de número inválido. (" + e.getMessage() + ")");

    } catch (IndexOutOfBoundsException e) {
      System.out.println("\n📏 [Capturada IndexOutOfBoundsException]: Te has salido de los límites del array. (" + e.getMessage() + ")");

    } catch (ArithmeticException e) {
      System.out.println("\n➗ [Capturada ArithmeticException]: Operación matemática inválida. (" + e.getMessage() + ")");

    } finally {
      System.out.println("\n✨ Bloque finally ejecutado: El programa finaliza de forma controlada.");
    }
  }
}