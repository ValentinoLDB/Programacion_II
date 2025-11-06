public class Entrenador extends Empleado
{
    private int cantCG;
    
    public Entrenador(int cantCG,String nombre,int DNI,int edad,double sueldoB){
        super(nombre,DNI,edad,sueldoB);
        this.cantCG=cantCG;
    }
    
    public Entrenador(){}

    public int getCantCG(){
        return this.cantCG;
    }
    public void setCantCG(int cantCG){
        this.cantCG = cantCG;
    }
    
    public double calcularSueldoACobrar(){
        if ((cantCG>=1)&&(cantCG<=4))
            return (getSueldoB() + 5000);
            else
            if((cantCG>=5)&&(cantCG<=10))
                return (getSueldoB() + 30000);
                else if(cantCG>10)
                    return (getSueldoB() + 50000);
                    else 
                        return(getSueldoB());
    }
    
    public String toString(){
        String aux=(super.toString()+" su sueldo a cobrar es: "+calcularSueldoACobrar());
        return aux;
    }
    
}