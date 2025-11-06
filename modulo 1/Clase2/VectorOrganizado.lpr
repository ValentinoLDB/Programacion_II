program VectorOrganizado;

const
    dimF = 8;  {Dimensión física del vector}

type

    vector = array [1..dimF] of integer;

    dim = 0..dimF;

{-----------------------------------------------------------------------------
CARGARVECTORORDENADO - Carga ordenadamente nros aleatorios entre 0 y 100 en el
vector hasta que llegue el nro 99 o hasta que se complete el vector}

Procedure cargarVectorOrdenado ( var vec: vector; var dimL: dim);
var
   d, pos, j: integer;
begin
    Randomize;  { Inicializa la secuencia de random a partir de una semilla}
    dimL := 0;
    d:= random(100);
    while (d <> 99)  and ( dimL < dimF ) do begin
       pos:= 1;
       while (pos <= dimL) and (vec[pos]< d) do pos:= pos + 1;
       for  j:= dimL downto pos do vec[j+1]:= vec[j] ;
       vec[pos]:= d;
       dimL := dimL + 1;
       d:= random(100)
     end;
end;

{-----------------------------------------------------------------------------
IMPRIMIRVECTOR - Imprime todos los nros del vector }

Procedure imprimirVector ( var vec: vector; var dimL: dim );
var
   i: dim;
begin
     for i:= 1 to dimL do
         write ('-----');
     writeln;
     write (' ');
     for i:= 1 to dimL do begin
        if(vec[i] < 9)then
            write ('0');
        write(vec[i], ' | ');
     end;
     writeln;
     for i:= 1 to dimL do
         write ('-----');
     writeln;
     writeln;
End;

{Codigo Nuestro}

procedure BusquedaDicotomica(v:vector;i:dim;f:integer;var s:boolean; pri:integer);
var
   medio:integer;
begin
     if (pri=i)then begin {1era condicion de corte,cuando la dimension es igual a 1, corta}
        if(f=v[i])then begin
            s:=true;
        end
        else
           s:=false;
     end
     else begin
       medio:= (pri+i)div 2;
       if (f=v[medio]) then begin   {2da condicion de corte,lo encuetra}
          s:=true;
       end
       else begin
          if(f<v[medio]) then begin   {revisa por izq}
             BusquedaDicotomica(v,medio-1,f,s,pri);
          end
          else
             BusquedaDicotomica(v,i,f,s,medio+1);      {revisa por der}
           end;
     end;
end;


{PROGRAMA PRINCIPAL}
var
   v: vector;
   dimL : dim;
   s:boolean;
   f:integer;
begin
     s:=false;
     cargarVectorOrdenado(v,dimL);

     writeln('Nros almacenados: ');
     imprimirVector(v, dimL);
     writeln('escribir el numero a buscar');
     readln(f);
     BusquedaDicotomica(v,dimL,f,s,1);
     if(s)then
     writeln('Encontrado')
     else writeln('No encontrado');
     readln;
end.
