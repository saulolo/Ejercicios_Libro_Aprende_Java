package uni14_ControlDeExcepciones.Ejercicios.Ejercicio14_8_2;

public class Gato {

    private String nombre;
    private int edad;
    private char sexo;



    public Gato() {
    }

    public Gato(String nombre, int edad, char sexo) {
        this.nombre = nombre;
        this.edad = edad;
        this.sexo = Character.toUpperCase(sexo);
    }

    public String getNombre() {
        return nombre;
    }

    public int getEdad() {
        return edad;
    }

    public char getSexo() {
        return sexo;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public void setEdad(int edad) {
        this.edad = edad;
    }

    public void setSexo(char sexo) {
        this.sexo = Character.toUpperCase(sexo);
    }

    public Gato apareaCon(Gato pareja) throws ExcepcionApareamientoImposible {
        // Fail-Fast: Si tienen el mismo sexo, lanzamos la excepción
        if (this.sexo == pareja.getSexo()) {
            throw new ExcepcionApareamientoImposible(
                "¡Apareamiento imposible! Ambos gatos (" + this.nombre + " y " + pareja.getNombre() + ") son del mismo sexo (" + this.sexo + ")."
            );
        }

        // Si son de distinto sexo, generamos una cría aleatoria
        String nombreCria = "Minino_" + (int)(Math.random() * 100);
        char sexoCria = (Math.random() < 0.5) ? 'M' : 'H';

        return new Gato(nombreCria, 0, sexoCria);
    }




    @Override
    public String toString() {
        String tipoSexo = (sexo == 'M') ? "Macho ♂" : "Hembra ♀";
        return "\n┌──────────────────────────────┐" +
            "\n│         🐱 GATO              │" +
            "\n├──────────────────────────────┤" +
            "\n│  • Nombre : " + String.format("%-16s", nombre) + " │" +
            "\n│  • Edad   : " + String.format("%-16s", edad + " años") + " │" +
            "\n│  • Sexo   : " + String.format("%-16s", tipoSexo) + " │" +
            "\n└──────────────────────────────┘\n";
    }
}
