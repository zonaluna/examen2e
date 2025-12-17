package espol.poo;

import espol.poo.excepciones.ChoferNoEncontrado;

public class TestChofer {
    public static void main(String[] args) {
        try {
            throw new ChoferNoEncontrado("ABC-123");
        } catch (ChoferNoEncontrado e) {
            e.printStackTrace();
        }
    }
}
