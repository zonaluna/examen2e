package espol.poo.excepciones;

/**
 * Excepción checked para cuando un bus no tiene chofer asignado
 */
public class ChoferNoEncontrado extends Exception {

    public ChoferNoEncontrado(String placa) {
        super("Bus con placa " + placa + " no tiene asignado chofer. No puede iniciar su recorrido.");
    }
}