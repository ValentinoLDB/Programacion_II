package Ejercicio2;
public class Entrenador
{   private String nombre;
    private double sueldo;
    private int wins;
    
    public Entrenador(String nombre,double sueldo,int wins){
        this.nombre=nombre;
        this.sueldo=sueldo;
        this.wins=wins;
    }
    
    public Entrenador(){}
    
    public String getNombre(){
        return nombre;
    }
    
    public void setNombre(String nombre){
        this.nombre = nombre;
    }
    
    public double getSueldo(){
        return sueldo;
    }
    
    public void setSueldo(double sueldo){
        this.sueldo = sueldo;
    }
    
    public int getWins(){
        return wins;
    }
    
    public void setWins(int wins){
        this.wins = wins;
    }
    
    public double SueldoACobrar(){
     if((wins>=1) && (wins<=4))
        return sueldo=sueldo+5000; 
        else
            if((wins>=5)&&(wins<=10))
                return sueldo+=30000;
                else 
                    if(wins>10)
                        return  sueldo+=50000;
                        else // no ganó nada
                            return sueldo;                     
    }
    
}
