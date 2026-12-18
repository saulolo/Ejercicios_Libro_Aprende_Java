package uni14_ControlDeExcepciones.Teoria;

import java.util.Scanner;

public class ControlDeExcepciones {

  public static void main(String[] args) {


    System.out.println("=== ERRORES EN TIEMPO DE COMPILACIÓN Y EN TIEMPO DE EJECUCIÓN ===");
    /* Programando en Java se pueden producir diferentes tipos de error */

    System.out.println("== En Tiempo de Compilación ==");
    /* generalmente ocurre cuando hay alguna sentencia que no está bien escrita, por ejemplo si falta un punto y coma al
    final de una línea, cuando hay comillas o paréntesis que se abren pero no se cierran, al intentar asignar una cadena
    de caracteres a una variable que es de tipo entero, etc. Si un programa da errores en tiempo de compilación, no se
    crea el archivo de bytecode con la extensión .class y, por tanto, hasta que no se arreglen los fallos, no compilará
    y, en consecuencia, tampoco se podrá ejecutar.
    * */

    System.out.println("== En Tiempo de Ejecución ==");
    /* Existen otros errores que se producen en tiempo de ejecución a los que llamaremos excepciones. El programa compila
    y se puede ejecutar pero, por algún motivo, se produce un fallo y el programa se “rompe”. Un buen programador debe
    preveer esta situación y debe saber encauzar el programa para que quede tod bajo control. En este capítulo
    estudiaremos estos errores y veremos cómo se pueden mantener a raya.
    * */

    // Ejemplo: A continuación se muestra un programa que calcula la media de dos números.
    System.out.println("Calcula El Promedio de 2 Números");
    Scanner scanner = new Scanner(System.in);

/*    System.out.print("Introduce el primer número: ");
    double numero1 = scanner.nextInt();
    System.out.print("Introduce el primer número: ");
    double numero2 = scanner.nextInt();

    double promedio = (numero1 + numero2) / 2;

    System.out.print("El promedio es: " + promedio);*/

    // Si introducimos un hola en vez de números, va a arrojar una excepción que debemos de controlar para que no caiga la app
    // Las manejamos a travez de un bloque Try - Catch, asi (Se pueden especificar varios catch para controlar diferentes
    // excepciones como veremos más adelante. La parte finally es opcional.)

    /*Se puede mostrar tanto el tipo de excepción como el error exacto que se produce. Para ello, se aplican los métodos
    getClass() y getMessage() respectivamente al objeto e. El tipo de excepción viene dado por el nombre de una clase
    que es subclase de Exception. Bastará con añadir las siguientes líneas al ejemplo anterior.*/

    /*
    * try {
            Instrucciones que se pretenden ejecutar
            (si se produce una excepción puede que
            no se ejecuten todas ellas).
     } catch {
            Instrucciones que se van a ejecutar
            cuando se produce una excepción.
     } finally {
            Instrucciones que se van ejecutar tanto
            si se producen excepciones como si no
            se producen.
      }
    *
    * */
    System.out.println("Este programa calcula la media de dos números");
    boolean datoValido = false;
    double numero1 = 0;
    do {
      try {
        System.out.print("Introduzca el primer número: ");
        numero1 = Double.parseDouble(scanner.nextLine());
        datoValido = true;
      } catch (Exception e) {
        System.out.print("El dato introducido no es correcto, debe ser un número.");
        System.out.println(" Por favor, inténtelo de nuevo.");
      }
    } while (!datoValido);

    double numero2 = 0;
    do {
      try {
        datoValido = false;
        System.out.print("Introduzca el segundo número: ");
        numero2 = Double.parseDouble(scanner.nextLine());
        datoValido = true;
      } catch (Exception e) {
        System.out.print("El dato introducido no es correcto, debe ser un número.");
        System.out.println(" Por favor, inténtelo de nuevo.");
      }
    } while (!datoValido);

    System.out.println("La media es " + (numero1 + numero2) / 2);
  }
}
