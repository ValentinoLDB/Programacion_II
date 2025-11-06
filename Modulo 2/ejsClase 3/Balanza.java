public class Balanza
{
    private double monto;
    private int cantI;
    private double pesoEnKg;
    private double precioPorKg;
    
    public Balanza(){}
    
    public void iniciarCompra(){
        pesoEnKg=0;
        precioPorKg=0;
    }
    
    public void registrarProducto(double unpesoEnKg, double unprecioPorKg){
        pesoEnKg=unpesoEnKg;
        precioPorKg=unprecioPorKg;
        cantI++;
        monto=monto+pesoEnKg*precioPorKg;
    }
    
    public double devolverMontoAPagar(){
        return monto;
    }
    
    public String  devolverResumenDeCompra(){
    return ("Total a pagar " + monto + " por la compra de "+ cantI +" productos");
    }
}
