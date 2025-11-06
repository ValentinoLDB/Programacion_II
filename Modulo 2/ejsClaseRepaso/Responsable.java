public class Responsable
{
    private int DNI;
    private String nombre;
    private String apellido;
    
    public Responsable(int DNI,String nombre,String apellido){
        this.DNI=DNI;
        this.nombre=nombre;
    }
    
    public Responsable(){}

    public int getDNI(){
        return this.DNI;
    }
    public void setDNI(int DNI){
        this.DNI = DNI;
    }
    public String getNombre(){
        return this.nombre;
    }
    public void setNombre(String nombre){
        this.nombre = nombre;
    }
    public String getApellido(){
        return this.apellido;
    }
    public void setApellido(){
        this.apellido = apellido;
    }
    
    @Override
    public String toString(){
        String aux = ("nombre "+nombre+" apellido "+apellido+" DNI "+DNI);
        return aux;
    }


}