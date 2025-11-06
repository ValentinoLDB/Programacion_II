public abstract class Ejemplar
{
    private String codI;
    private int cantPag;
    private String resumen;
    private int añoPublicacion;
    private Responsable responsable;
    
    public Ejemplar(){
        
    }
    
    public Ejemplar(String codI,int cantPag,String resumen,int añoPublicacion,Responsable responsable){
        this.codI=codI;
        this.cantPag=cantPag;
        this.resumen=resumen;
        this.añoPublicacion=añoPublicacion;
        this.responsable= responsable;
    }

    public String getCodI(){
        return this.codI;
    }
    public void setCodI(String codI){
        this.codI = codI;
    }
    public int getCantPag(){
        return this.cantPag;
    }
    public void setCantPag(int cantPag){
        this.cantPag = cantPag;
    }
    public String getResumen(){
        return this.resumen;
    }
    public void setResumen(String resumen){
        this.resumen = resumen;
    }
    public int getAñoPublicacion(){
        return this.añoPublicacion;
    }
    public void setAñoPublicacion(int añoPublicacion){
        this.añoPublicacion = añoPublicacion;
    }
    public Responsable getResponsable(){
        return this.responsable;
    }
    public void setResponsable(Responsable responsable){
        this.responsable=responsable;
    }
    @Override
    public String toString(){
        String aux2=this.responsable.toString();
        String aux=("codigo identificatorio "+ codI+" cantidad de paginas "+cantPag+" resumen "+resumen+" año publicacion "+ añoPublicacion+ " Responsable "+ aux2);
        return aux;
    }
    
    public abstract void publicar();


}