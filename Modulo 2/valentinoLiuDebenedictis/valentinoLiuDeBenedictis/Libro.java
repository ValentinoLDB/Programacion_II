public abstract class Libro
{
    private String isbn;
    private String nombre;
    private int cantpag;
    private double precio;
    private String fecha;
    private Autor autor;
    
    public Libro(String isbn,String nombre,int cantpag,double precio,String fecha,Autor autor){
        this.isbn=isbn;
        this.nombre=nombre;
        this.cantpag=cantpag;
        this.precio=precio;
        this.fecha=fecha;
        this.autor=autor;
    }
    
    public Libro(){}

    public String getIsbn(){
        return this.isbn;
    }
    public void setIsbn(String isbn){
        this.isbn = isbn;
    }
    public String getNombre(){
        return this.nombre;
    }
    public void setNombre(String nombre){
        this.nombre = nombre;
    }
    public int getCantpag(){
        return this.cantpag;
    }
    public void setCantpag(int cantpag){
        this.cantpag = cantpag;
    }
    public double getPrecio(){
        return this.precio;
    }
    public void setPrecio(double precio){
        this.precio = precio;
    }
    public String getFecha(){
        return this.fecha;
    }
    public void setFecha(String fecha){
        this.fecha = fecha;
    }
    public Autor getAutor(){
        return this.autor;
    }
    public void setAutor(Autor autor){
        this.autor=autor;
    }
    
    public String toString(){
        String aux2=this.autor.toString();
        String aux3=this.fecha.toString();
        String aux=("isbn"+isbn+"nombre"+nombre+"cantpag"+cantpag+"precio"+precio+aux2+aux3);
        return aux;
    }
    
    public abstract void montoTotal();

}