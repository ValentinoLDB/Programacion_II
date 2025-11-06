Program puertasyventanas2;
Uses
     sysutils;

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
     {---------}

     producto2=record
          codigo: integer;
	  nombre: string;
	  anio: 2000..2022;
	  precio: real;
     end;



     Listachica=^nodolistaC;
     nodolistaC=record
               dato:producto2;
               sig:Listachica;
               end;


     Listagrande=^nodolistaG;
     nodolistaG=record
               marca:String;
               sig:Listagrande;
               puntero:ListaChica;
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
{--------------------}
{procedure conectar(var lg:Listagrande;var lc:Listachica;m:String);
var
   act,nue:Listagrande;
begin
   new(nue);
   nue^.marca:=m;
   nue^.puntero:=lc;
   nue^.sig:=nil;
   if(lg=nil)then begin
     lg:=nue;
   end
   else begin
        act:=lg;
        while(act^.sig<>nil)do begin

                act:=act^.sig;
        end;
        act^.sig:=nue;

   end;

end;}

{procedure agregarAtras(var l:Listachica; p:producto2);
var
  act,nue:Listachica;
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
end;}

procedure agregaradelantep2 (var lc:Listachica; dato:producto2);
  var
  aux: Listachica;
begin
    new(aux);
    aux^.dato := dato;
    aux^.sig := lc;
    lc:= aux;
end;

procedure CrearListadeListas(li:listaproductos;var lg:Listagrande;var lc:Listachica);
var
   mact:String;
   aux:Listagrande;
   p2:producto2;

begin
     lg:=nil;
     while(li<>nil)do begin
          mact:=li^.dato.marca;
          lc:=nil;
          while(li<>nil)and(mact=li^.dato.marca)do begin
             p2.codigo:=li^.dato.codigo;
             p2.nombre:=li^.dato.nombre;
             p2.anio:=li^.dato.anio;
             p2.precio:=li^.dato.precio;
             agregaradelantep2(lc,p2);
             li:=li^.sig;
          end;
          {conectar(lg,lc,mact);}
          new(aux);
          aux^.marca:=mact;
          aux^.puntero:=lc;
          aux^.sig:=lg;
          lg:=aux;

     end;

end;

procedure cantP(lg:Listagrande;var cant:integer);
var
   n:integer;x:string;aux:Listagrande; aux2:Listachica;
begin
   aux:=lg;
   n:=0;x:='Abercom';
   while(lg^.marca<>x)and(lg<>nil)do begin
      lg:=lg^.sig;
   end;
   aux2:=lg^.puntero;
   while(aux2<>nil)do begin
      if(aux2^.dato.precio>100000.00)and(aux2^.dato.anio>=2018)and(aux2^.dato.anio<=2020)then
      n:=n+1;
   aux2:=aux2^.sig;


   end;
   cant:=n;
   lg:=aux;
end;
procedure imprimirvertical (lc:Listachica);
begin
    write('codigo: ',lc^.dato.codigo, ' ');
    write('nombre: ',lc^.dato.nombre,' ');
    writeln('precio: ',lc^.dato.precio:2:2);
end;

procedure recorrerLL(lg:Listagrande);
var
   anioant,prodmarca,prodanio:integer;aux:ListaChica;
begin
   while(lg<>nil)do begin
        prodmarca:=0;
        writeln('');
        writeln('marca: ',lg^.marca);
        aux:=lg^.puntero;
        while(aux<>nil)do begin
             writeln('AAAAAAAA');{NO ESTA ENTRANDO EN EL CASO DE ABERCOM}
             prodanio:=0;
             anioant:=aux^.dato.anio;
             writeln('año: ',anioant);
             while((aux<>nil)and(aux^.dato.anio=anioant))do begin
                imprimirvertical(lg^.puntero);
                prodanio:=prodanio+1;
                prodmarca:=prodmarca+1;
                aux:=aux^.sig;
             end;
             writeln('total productos año ',anioant,' : ',prodanio);

        end;
        writeln('total productos marca ',lg^.marca,' : ',prodmarca);
        lg:=lg^.sig;
        writeln('');
   end;


end;

var
   l: listaProductos;lg:Listagrande;lc:Listachica;cant:integer;
begin
     Randomize;

     l:= nil;cant:=0;
     crearLista(l);
     writeln ('Lista generada: ');
     imprimirLista(l);
     CrearListadeListas(l,lg,lc);
     cantP(lg,cant);
     writeln('la cantidad que cumple es:',cant);
     recorrerLL(lg);
     recorrerLL(lg);
     readln;
end.



