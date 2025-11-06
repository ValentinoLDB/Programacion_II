public class Libro extends Ejemplar
{
    private String titulo;
    private int cantCaps;
    private boolean esdebolsillo;
    
    public Libro(String codI,int cantPag,String resumen,int añoPublicacion,Responsable responsable,String titulo,int cantCaps,boolean esdebolsillo){
        super(codI,cantPag,resumen,añoPublicacion,responsable);
        this.titulo=titulo;
        this.cantCaps=cantCaps;
        this.esdebolsillo=esdebolsillo;
    }
    
    public Libro(){}

    public String getTitulo(){
        return this.titulo;
    }
    public void setTitulo(String titulo){
        this.titulo = titulo;
    }
    public int getCantCaps(){
        return this.cantCaps;
    }
    public void setCantCaps(int cantCaps){
        this.cantCaps = cantCaps;
    }
    public boolean getEsdebolsillo(){
        return this.esdebolsillo;
    }
    public void setEsdebolsillo(boolean esdebolsillo){
        this.esdebolsillo = esdebolsillo;
    }
    
    @Override
    public String toString(){
        String aux=("codigo identificatorio "+super.getCodI()+" titulo "+this.titulo+" nombre del responsable "+super.getResponsable().getNombre()); 
        return aux;
    }
    
    public void publicar(){
        super.setAñoPublicacion(2023);
        if(this.esdebolsillo){
            setTitulo(this.titulo+"-De bolsillo");
        }
        
    }


}