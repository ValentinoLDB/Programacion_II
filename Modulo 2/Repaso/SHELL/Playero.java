public class Playero
{
    private int dni;
    private String nombre;
    private String apellido;
    
    public Playero(int dni,String nombre,String apellido){
        this.dni=dni;
        this.nombre=nombre;
        this.apellido=apellido;
    }
    
    public Playero(){}
    
    public int getDni(){
        return this.dni;
    }
    public void setDni(int dni){
        this.dni = dni;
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
    public void setApellido(String apellido){
        this.apellido = apellido;
    }
    
    public String toString(){
        String aux=("DNI "+this.dni+" nombre "+nombre+" apellido "+apellido);
        return aux;
    }
}