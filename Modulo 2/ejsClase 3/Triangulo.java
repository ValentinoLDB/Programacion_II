public class Triangulo
{
    // instance variables - replace the example below with your own
    private double lado1;
    private double lado2;
    private double lado3;
    private String colorRelleno;
    private String colordeLinea;
    
    public Triangulo(double unLado1,double unLado2,double unLado3, String unColorRelleno, String unColordeLinea){
        lado1=unLado1;
        lado2=unLado2;
        lado3=unLado3;
        colorRelleno=unColorRelleno;
        colordeLinea=unColordeLinea;
    }
    
    public Triangulo(){}

    public double getLado1(){
        return lado1;
    }
    public double getLado2(){
        return lado2;
    }
    public double getLado3(){
        return lado3;
    }
    public String getcolorRelleno(){
        return colorRelleno;
    }
    public String getColordeLinea(){
        return colordeLinea;
    }
    public void setLado1(double unLado1){
        lado1=unLado1;
    }
    public void setLado2(double unLado2){
        lado2=unLado2;
    }
    public void setLado3(double unLado3){
        lado3=unLado3;
    }
    public void setRelleno(String unRelleno){
        colorRelleno=unRelleno;
    }
    public void setColordeLinea(String uncolordeLinea){
        colordeLinea=uncolordeLinea;
    }
    
    public double calcularPerimetro(){
    return lado1 + lado2 + lado3;    
    }
    
    public double calcularArea(){
        double s= ((lado1 + lado2 + lado3)/2);
        double j= (s*(s-lado1)*(s-lado2)*(s-lado3));
        return Math.sqrt(j);
          
    }


}