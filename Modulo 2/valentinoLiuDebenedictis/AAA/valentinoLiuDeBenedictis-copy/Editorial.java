public class Editorial
{
    private String nombreEd;
    private int premios;
    private Libro[] libros;
    private int dimL;
    
    public Editorial(String nombreEd,int premios){
        libros=new Libro[5];
        this.dimL=0;
        this.nombreEd=nombreEd;
        this.premios=premios;
    }
    
    public Editorial(){}
    
    public void añadir(Libro l){
        libros[dimL]=l;
        dimL++;
    }
    
    public String getNombreEd(){
        return this.nombreEd;
    }
    public void setNombreEd(String nombreEd){
        this.nombreEd = nombreEd;
    }
    public int getPremios(){
        return this.premios;
    }
    public void setPremios(int premios){
        this.premios = premios;
    }
    public int getDimL(){
        return this.dimL;
    }
    
    public String toString(){
        String aux2=this.imprimirlibros();
        String aux=("nombreEd"+nombreEd+"cantpremios"+premios+"    "+aux2);
        return aux;
    }
    
    
    public String imprimirlibros(){
        String aux="";
        for (int i=0;i<5;i++){
            aux=aux+"  "+ libros[i].toString();
        }
        return aux;
    }
    
    public void actualizar(){
        for (int i=0;i<5;i++){
            this.libros[i].montoTotal();    
        }
    }
    

}