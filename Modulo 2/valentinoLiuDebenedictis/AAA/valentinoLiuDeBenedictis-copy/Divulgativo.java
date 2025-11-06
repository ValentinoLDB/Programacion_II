public class Divulgativo extends Libro
{
    private String tipo;
    
    public Divulgativo(String tipo,String isbn,String nombre,int cantpag,double precio,String fecha,Autor autor){
        super(isbn,nombre,cantpag,precio,fecha,autor);
        this.tipo=tipo;
    }
    
    public Divulgativo(){}

    public String getTipo(){
        return this.tipo;
    }
    public void setTipo(String tipo){
        this.tipo = tipo;
    }
    
    public void montoTotal(){
        double I=super.getPrecio();
        double D=0;
        String f=super.getFecha();
        Autor a=super.getAutor();
        if(f.compareTo("15/3/2020")>0&&f.compareTo("15/12/2022")<0){D+=6.5;}
        if((this.tipo.equals("divulgacion cientifica"))||(a.getNacionalidad().equals("argentino"))){D+=10;}
        
        I=I-I*D/100;
        super.setPrecio(I);
    }
    
    public String toString(){
        String aux2=super.toString();
        String aux=("tipo"+tipo+aux2);
        return aux;
    }

}