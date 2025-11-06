public class Entrenador
{   private String nombre;
    private double sueldo;
    private int wins;
    
    public Entrenador(String unNombre,double unSueldo,int unWins){
        nombre=unNombre;
        sueldo=unSueldo;
        wins=unWins;
    }
    
    public Entrenador(){}
    
    public String getNombre(){
        return nombre;
    }
    
    public void setNombre(String unNombre){
        nombre = unNombre;
    }
    
    public double getSueldo(){
        return sueldo;
    }
    
    public void setSueldo(double unSueldo){
        sueldo = unSueldo;
    }
    
    public int getWins(){
        return wins;
    }
    
    public void setWins(int unWins){
        wins = unWins;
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
                        else // no gano nada
                            return sueldo;                     
    }
    
}