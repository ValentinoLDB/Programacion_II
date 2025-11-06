public class ejercicio4
{
    public static void main(String[] args){
      for(int j=1;j<=9;j++){
          if(j%2==1){
          int fact=1;
          int n=j;
          for(int i=1;i<=n;i++){
              fact=i*fact;
            }
    
            System.out.println("El factorial de: "+ (n) + " es: "+ (fact));
        }
        }      
    }
}
