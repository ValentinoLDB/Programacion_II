public abstract class Empleado
{
    private String nombre;
    private int DNI;
    private int edad;
    private double sueldoB;
    
    public Empleado(String nombre,int DNI,int edad,double sueldoB){
        this.nombre=nombre;
        this.DNI=DNI;
        this.edad=edad;
        this.sueldoB=sueldoB;
    }
    
    public Empleado(){}
    
    public String getNombre(){
        return this.nombre;
    }
    public void setNombre(String nombre){
        this.nombre = nombre;
    }
    public int getDNI(){
        return this.DNI;
    }
    public void setDNI(int DNI){
        this.DNI=DNI;
    }
    public int getEdad(){
        return this.edad;
    }
    public void setEdad(int edad){
        this.edad = edad;
    }
    public double getSueldoB(){
        return this.sueldoB;
    }
    public void setSueldoB(double sueldoB){
        this.sueldoB = sueldoB;
    }
    
    abstract double calcularSueldoACobrar();
    
    public String toString(){
        String aux=("Nombre: "+this.nombre);
        return aux;        
    }

}