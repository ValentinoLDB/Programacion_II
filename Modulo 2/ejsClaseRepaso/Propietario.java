public class Propietario
{
    private int CIT;
    private String nombre;
    private String apellido;
    
    public Propietario(int CIT,String nombre,String apellido){
        this.CIT=CIT;
        this.nombre=nombre;
        this.apellido=apellido;
    }
    
    public Propietario(){}
    
    public int getCIT(){
        return this.CIT;
    }
    public void setCIT(int CIT){
        this.CIT = CIT;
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


}