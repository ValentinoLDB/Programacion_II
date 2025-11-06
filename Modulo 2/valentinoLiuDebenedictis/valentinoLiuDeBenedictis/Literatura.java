public class Literatura extends Libro
{
    private String genero;
    private boolean esdebolsillo;
    
    
    public Literatura(String genero,boolean esdebolsillo,String isbn,String nombre,int cantpag,double precio,String fecha,Autor autor){
        super(isbn,nombre,cantpag,precio,fecha,autor);
        this.genero=genero;
        this.esdebolsillo=esdebolsillo;
    }
    
    public Literatura(){} 

    public String getGenero(){
        return this.genero;
    }
    public void setGenero(String genero){
        this.genero = genero;
    }
    public boolean getEsdebolsillo(){
        return this.esdebolsillo;
    }
    public void setEsdebolsillo(boolean esdebolsillo){
        this.esdebolsillo = esdebolsillo;
    }
    
    public void montoTotal(){
        double I=super.getPrecio();
        double D=0;
        if(this.esdebolsillo==true){D+=15;}
        if((this.genero.equals("cuento"))||(this.genero.equals("novela"))){D+=5;}
        I=I-I*D/100;
        super.setPrecio(I);
    }
    
    public String toString(){
        String aux2=super.toString();
        String aux=("genero"+genero+"es de bolsillo?"+esdebolsillo+aux2);
        return aux;
    }
}