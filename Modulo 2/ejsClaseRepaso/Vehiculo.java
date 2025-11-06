public abstract class Vehiculo
{
    private int año;
    private double importe;
    private Propietario propietario;
    
    public Vehiculo(int año,double importe,Propietario propietario){
        this.año=año;
        this.importe=importe;
        this.propietario=propietario;
    }
    
    public Vehiculo(){}
    
    public int getAño(){
        return this.año;
    }
    public void setAño(int año){
        this.año = año;
    }
    public double getImporte(){
        return this.importe;
    }
    public void setImporte(double importe){
        this.importe = importe;
    }
    public Propietario getPropietario(){
        return this.propietario;
    }
    public void setPropietario(Propietario propietario){
        this.propietario = propietario;
    }
    
    
    public abstract double costos();
}