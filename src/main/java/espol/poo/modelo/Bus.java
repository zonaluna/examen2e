package espol.poo.modelo;

import java.io.BufferedReader;
import java.io.FileReader;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import espol.poo.excepciones.ChoferNoEncontrado;

/**
 *
 * @author Gladys
 */
public class Bus{
    private String placa;//placa del bus
    private double combustible;//cantidad de galones que tiene
    private int numParadas;//número de paradas incluyendo el destino final
    private int capacidad;//número de pasajeros que puede llevar
    private Chofer chofer;//chofer que maneja el bus
   
    public Bus(String p, double cb, int np, int cp, Chofer ch) {
        this.placa = p;
        this.combustible = cb;
        this.numParadas = np;
        this.capacidad = cp;
        this.chofer =ch;
    }
   
    @Override
    public String toString() {
        return "Bus{" + "placa=" + placa + ", chofer=" + chofer + '}';
    }
   
    public static List<Bus> cargarBuses() throws IOException, ChoferNoEncontrado {
       
        List<Bus> listaBuses = new ArrayList<>();
        BufferedReader lector = null;
       
        try {
            lector = new BufferedReader(new FileReader("buses.txt"));
            lector.readLine(); // saltar la cabecera
           
            String linea;
            while ((linea = lector.readLine()) != null) {
                linea = linea.trim();
                if (linea.isEmpty()) continue;
               
                String[] datos = linea.split(";");
                if (datos.length < 6) {
                    String placa = (datos.length > 0) ? datos[0].trim() : "desconocida";
                    throw new ChoferNoEncontrado(placa);
                }
               
                String placa = datos[0].trim();
                double combustible = Double.parseDouble(datos[1].trim());
                int numParadas = Integer.parseInt(datos[2].trim());
                int capacidad = Integer.parseInt(datos[3].trim());
                String licencia = datos[4].trim();
                String nombreChofer = datos[5].trim();
               
                if (licencia.isEmpty() || nombreChofer.isEmpty()) {
                    throw new ChoferNoEncontrado(placa);
                }
               
                Chofer chofer = new Chofer(licencia, nombreChofer);
                Bus bus = new Bus(placa, combustible, numParadas, capacidad, chofer);
                listaBuses.add(bus);
            }
           
        } catch (NumberFormatException e) {
            throw new IOException("Error en el formato numérico del archivo buses.txt");
        } finally {
            if (lector != null) {
                try { 
                    lector.close(); 
                } catch (IOException e) { 
                    // ignoramos error al cerrar
                }
            }
        }
       
        return listaBuses;
    }
}