public class Jugador extends Empleado
{
    private int numPJ;
    private int numGA;
    
    public Jugador(int numPJ,int numGA,String nombre,int DNI,int edad,double sueldoB){
        super(nombre,DNI,edad,sueldoB);
        this.numPJ=numPJ;
        this.numGA=numGA;
    }
    
    public Jugador(){}

    public int getNumPJ(){
        return this.numPJ;
    }
    public void setNumPJ(int numPJ){
        this.numPJ = numPJ;
    }
    public int getNumGA(){
        return this.numGA;
    }
    public void setNumGA(int numGA){
        this.numGA = numGA;
    }

    public double calcularSueldoACobrar(){
        double prom=((double)this.numGA/this.numPJ);
        if (prom> (0.5))
            return 2*(getSueldoB());
        else
            return (getSueldoB());
    }
    
    public String toString(){
        String aux=(super.toString()+" su sueldo a cobrar es: "+calcularSueldoACobrar());
        return aux;
    }
    
    
    
    
    
    
    

}