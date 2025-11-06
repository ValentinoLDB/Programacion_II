package EjercicioExtra;

public class Producto
{
    private int codigo;
    private String nombre;
    private String descripcion;
    private String marca;
    private int stock;
    
    public Producto(){}
    
    public Producto(int unCodigo,String unNombre, String unDescripcion,String unMarca,int unStock){
        codigo=unCodigo;
        nombre=unNombre;
        descripcion=unDescripcion;
        marca=unMarca;
        stock=unStock;
    }
    

    public int getCodigo(){
        return codigo;
    }
    
    public void setCodigo(int uncodigo){
        codigo = uncodigo;
    }
    
    public String getNombre(){
        return nombre;
    }
    
    public void setNombre(String unnombre){
        nombre = unnombre;
    }
    
    public String getDescripcion(){
        return descripcion;
    }
    
    public void setDescripcion(String undescripcion){
        descripcion = undescripcion;
    }
    
    public String getMarca(){
        return marca;
    }
    
    public void setMarca(String unmarca){
        marca = unmarca;
    }
    
    public int getStock(){
        return stock;
    }
    
    public void setStock(int unStock){
        stock = unStock;
    }
    @Override
    public String toString(){
        String Aux=("codigo de producto: "+ codigo+ " nombre de producto: "+nombre+" descripcion: "+descripcion+" marca: "+marca+" unidades disponibles: "+stock);      
        return Aux;
    }


}