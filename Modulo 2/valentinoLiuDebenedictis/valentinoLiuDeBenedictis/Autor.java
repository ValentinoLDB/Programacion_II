public class Autor
{
   private int DNI;
    private String nombre;
    private String apellido;
    private String nacionalidad;
    
    public Autor(){}
    public Autor(int DNI,String nombre,String apellido,String nacionalidad){
        this.setDNI(DNI);
        this.setNombre(nombre);
        this.setApellido(apellido);
        this.nacionalidad=nacionalidad;
    }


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
    public void setApellido(String apellido){
        this.apellido = apellido;
    }
    public String getNacionalidad(){
        return this.nacionalidad;
    }
    public void setNacionalidad(String nacionalidad){
        this.nacionalidad=nacionalidad;
    }
    public String toString(){
        String aux;
        aux=("nombre"+this.nombre+"apellido"+this.apellido+"dni"+this.DNI+"nacionalidad"+this.nacionalidad);
        return aux;
    }


}
