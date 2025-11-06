public class Revista extends Ejemplar
{
    private String nomRev;
    private int numVol;
    private int cantArts;
    
    public Revista(String codI,int cantPag,String resumen,int añoPublicacion,Responsable responsable,String nombreRev,int numVol,int cantArts){
        super(codI,cantPag,resumen,añoPublicacion,responsable);
        this.nomRev=nomRev;
        this.numVol=numVol;
        this.cantArts=cantArts;
    }
    
    public Revista(){}

    public String getNomRev(){
        return this.nomRev;
    }
    public void setNomRev(String nomRev){
        this.nomRev = nomRev;
    }
    public int getNumVol(){
        return this.numVol;
    }
    public void setNumVol(int numVol){
        this.numVol = numVol;
    }
    public int getCantArts(){
        return this.cantArts;
    }
    public void setCantArts(int cantArts){
        this.cantArts = cantArts;
    }
    
    @Override
    public String toString(){
        String aux=("Nombre de la revista "+this.nomRev+" numero de volumen "+this.numVol);
        return aux;
    }
    
    public void publicar(){
        super.setAñoPublicacion(2023);
        this.numVol=Generador.getNroVolumen();
    }


}