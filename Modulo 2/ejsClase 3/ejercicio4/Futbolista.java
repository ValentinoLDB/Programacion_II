package ejercicio4;

public class Futbolista {
    private String nombre;
    private int DNI;
    private int edad;
    private int partidosJugados;
    private int Goles;
    
    public Futbolista(String unNombre, int unDNI, int unaEdad, int unPartidosJugados, int unGoles){
        nombre = unNombre;
        DNI = unDNI;
        edad = unaEdad; 
        partidosJugados=unPartidosJugados;
        Goles=unGoles;
    }
    
    public Futbolista(){
     
    }

    public int getDNI() {
        return DNI;
    }

    public int getEdad() {
        return edad;
    }

    public String getNombre() {
        return nombre;
    }
    
    public int getPartidosJugados(){
        return partidosJugados;
    }
    
    public int getGoles(){
        return Goles;
    }

    public void setDNI(int unDNI) {
        DNI = unDNI;
    }

    public void setEdad(int unaEdad) {
        edad = unaEdad;
    }

    public void setNombre(String unNombre) {
        nombre = unNombre;
    }
    
    public void setPartidosJugados(int unpartidosJugados){
        partidosJugados=unpartidosJugados;
    }
    
    public void setGoles(int unGoles){
        Goles=unGoles;
    }
    
    public String toString(){
        String aux; 
        aux = "Mi nombre es " + nombre + ", mi DNI es " + DNI + " y tengo " + edad + " aÃ±os." + "con partidos jugados de " + partidosJugados +" y " + Goles + " Goles";
        return aux;
    }
    
    
    
    
    
    
}