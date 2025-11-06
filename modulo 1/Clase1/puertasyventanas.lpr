Program puertasyventanas;

Uses
     sysutils;
Const
     x='Abercom';
Type
     producto = record
          codigo: integer;
	      nombre: string;
	      marca: string;
	      anio: 2000..2022;
		  precio: real;
     end;

     listaProductos = ^nodoLista;
     nodoLista = record
               dato: producto;
               sig: listaProductos;
     end;
          {hecho por mi}
      producto2 = record
          codigo: integer;
	  nombre: string;
	  anio: 2000..2022;
	  precio: real;
     end;

     listaInt= ^nodolistaint;
     nodolistaint = record
               dato:producto2;
               sig:listaInt;
     end;


     datolistaG=record
               marca:string;
               list:listaInt;
      end;

     ListaG = ^nodoListaG;
     nodoListaG = record
               dato:datolistaG;
               sig:ListaG;
      end;

Procedure agregarAdelante(var l: listaProductos; p: producto);
var
   aux: listaProductos;
begin
     new(aux);
     aux^.dato := p;
     aux^.sig := l;
     l:= aux;
end;




{crearLista - Genera una lista con productos aleatorios}
procedure crearLista(var l: listaProductos);
var
   i,j:integer;
   p: producto;

   v : array [1..10] of string;
begin
     v[1]:= 'Abercom';
     v[2]:= 'Aluminium';
     v[3]:= 'ClearWindows';
     v[4]:= 'IndArg';
     v[5]:= 'La Foret';
     v[6]:= 'Open';
     v[7]:= 'Portal';
     v[8]:= 'Puertamania';
     v[9]:= 'PVCPremium';
     v[10]:= 'Ventalum';

	 for i:=random(10) downto 1 do {for de marca}
	 begin
	     p.marca:= v[i];
		 for j:=random(5) downto 1 do {for de anio}
	     begin
		 	p.anio:= 2016+j;
			p.codigo:= random(10);
			while (p.codigo <> 0) do Begin
				p.nombre:= Concat('Producto-', IntToStr(random (200)));
				p.precio := random(1000000);
				agregarAdelante(l, p);
                p.codigo:= random(10);
		   end;
		 end;
	 end;
end;


{imprimir - Muestra en pantalla el producto}
procedure imprimir(p: producto);
begin
     with (p) do begin
          writeln('Producto', nombre, ' con codigo ',codigo, ': ', marca, ' Anio:', anio, ' Precio: ', precio:2:2);
     end;
end;


{imprimirLista - Muestra en pantalla la lista l}
procedure imprimirLista(l: listaProductos);
begin
     while (l <> nil) do begin
          imprimir(l^.dato);
          l:= l^.sig;
     end;
end;

{hecho por mi}


procedure agregarAtras(var l:listaInt; p:producto2);
var
  act,nue:listaInt;
begin
     new(nue);
     nue^.dato:=p;
     nue^.sig:=nil;
     if l<>nil then begin
       act:=l;
       while(act^.sig<>nil)do begin
            act:=act^.sig;
            act^.sig:=nue;
            end;
       end
       else
       l:=nue;


end;
{procedure agregaradelantep2 (var lpm:listaInt; dato:producto2);
  var
  aux: listaInt;
begin
    new(aux);
    aux^.dato := dato;
    aux^.sig := lpm;
    lpm:= aux;
end;}



procedure listaGrande(var lg:ListaG;var lc:listaInt;m:String);
var
   act,ant,nue:listaG;
begin
   new(nue);
   nue^.dato.marca:=m;
   nue^.dato.list:=lc;
   nue^.sig:=nil;
   if(lg=nil)then begin
     lg:=nue;
   end
   else begin
        act:=lg;ant:=lg;
        while(act<>nil)do begin
                ant:=act;
                act:=act^.sig;
        end;
        ant^.sig:=nue;

   end;

end;

procedure crearlistadelistas(l:listaProductos;var ll:ListaG;var lInt:listaInt);
var
   mAct:String;
   p:producto2;
begin
     while(l<>nil)do begin
        mAct:=l^.dato.marca;
        lInt:=nil;
        while(l<>nil)and(mAct=l^.dato.marca)do begin
           with (p) do begin
              anio:=l^.dato.anio;
              precio:=l^.dato.precio;
              codigo:=l^.dato.codigo;
              nombre:=l^.dato.nombre;
           end;
           agregaratras(lInt,p);
           l:=l^.sig;

        end;
        listaGrande(ll,lInt,mAct);

     end;

end;

procedure cantP(lg:ListaG;var cant:integer);
var
   n:integer;act:ListaG;act2:listaInt;
begin

   act:=lg;n:=0;
   while(lg^.dato.marca<>x)and(lg<>nil)do begin
      lg:=lg^.sig;
   end;
   act2:=act^.dato.list;
   while(act2<>nil)do begin
      if(act2^.dato.precio>100000.00)and(act2^.dato.anio>=2018)and(act2^.dato.anio<=2020)then begin
      n:=n+1;
      act2:=act2^.sig;

      end;
   end;
   cant:=n;

end;





{-------------}
var
   l: listaProductos; ll:ListaG; cant:integer;lInt:listaInt;
begin
     Randomize;

     l:= nil;lInt:=nil;
     crearLista(l);
     writeln ('Lista generada: ');
     imprimirLista(l);

     {hecho por mi}
     ll:=nil;cant:=0;
     crearlistadelistas(l,ll,lInt);
     cantP(ll,cant);
     writeln('la cantidad de productos que cumple las condiciones es: ',cant);
     writeln('hola');
     {ll:=ll^.sig;
     lq:=ll^.dato.list;
     writeln(lq^.dato.precio);}
     readln;
end.

