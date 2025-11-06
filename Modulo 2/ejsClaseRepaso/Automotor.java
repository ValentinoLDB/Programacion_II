public class Automotor extends Vehiculo
{
    private String patente;
    private double importeADD;
    private String descripcion;
    
    public Automotor(String patente,double importeADD,String descripcion,int año,double importe,Propietario propietario){
        super(año,importe,propietario);
        this.patente=patente;
        this.importeADD=importeADD;
        this.descripcion=descripcion;
    }
    
    public Automotor(){}
    
    public String getPatente(){
        return this.patente;
    }
    public void setPatente(String patente){
        this.patente = patente;
    }
    public double getImporteADD(){
        return this.importeADD;
    }
    public void setImporteADD(double importeADD){
        this.importeADD = importeADD;
    }
    public String getDescripcion(){
        return this.descripcion;
    }
    public void setDescripcion(String descripcion){
        this.descripcion = descripcion;
    }
    
    public double costos(){
        double aux=((super.getImporte()) + (this.getImporteADD()));
        return aux;
    }
}