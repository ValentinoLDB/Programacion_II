Program pyvhechoporvyb;
Uses
    sysutils;
Type
    {registro de productos de la lista que se dispone}
    producto = record
        codigo: integer;
        nombre: string;
        marca: string;
        anio: 2000..2022;
        precio: real;
    end;

    {lista principal de productos que se dispone. esta ordenada por marca y por año}
    listaproductos = ^nodoLista;
    nodoLista = record
        dato: producto;
        sig: listaProductos;
    end;


    {registro de los productos sin incluir la marca}
    prodmarcas=record
        codigo: integer;
        nombre: string;
        anio: 2000..2022;
        precio: real;
    end;



    {lista de los productos de cada marca. por cada nodo de la lista de marcas, hay una lista de productos correspondiente a cada marca
    y deben estar ordenadas por anio. (son las verticales)}
    listaprodmarcas=^nodoprodmarcas;
    nodoprodmarcas=record
              dato:prodmarcas;
              sig:listaprodmarcas;
              end;



    {lista principal que tiene 3 campos, uno almacena la marca y los otros dos almacenan los siguientes. (la que va horizontal)}
    listamarcas=^nodomarca;
    nodomarca=record
        dato:string;
        sig:listamarcas;
        puntero:listaprodmarcas;
    end;



 {procedure para agregar adelante en la lista que se dispone}
Procedure agregarAdelante(var l: listaProductos; p: producto);
var
  aux: listaproductos;
begin
    new(aux);
    aux^.dato := p;
    aux^.sig := l;
    l:= aux;
end;



{crearLista - Genera una lista con productos aleatorios}
procedure crearLista(var l: listaproductos);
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

        for i:=10 downto 1 do {for de marca}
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
procedure imprimirLista(l: listaproductos);
begin
    while (l <> nil) do begin
         imprimir(l^.dato);
         l:= l^.sig;
    end;
end;




{procedure de agregar adelante para la lista de productos de cada marca (las verticales) (agregar ordenado por anio)}
procedure agregaradelanteprod (var lpm:listaprodmarcas; dato:prodmarcas);
  var
  aux: listaprodmarcas;
begin
    new(aux);
    aux^.dato := dato;
    aux^.sig := lpm;
    lpm:= aux;
end;




{procedure para recorrer la lista que se dispone con un corte de control e ir generando la lista principal}
procedure recorrerlistainicial (lp:listaproductos; var lm:listamarcas; var lpm:listaprodmarcas);
var
  marcaant:string;
  aux:listamarcas;
  dato:prodmarcas;
begin
    lm:=nil;
    while (lp<>nil) do begin {while para recorrer la lista}
           marcaant:=lp^.dato.marca;
           lpm:=nil;
           while (lp<>nil) and (lp^.dato.marca=marcaant)  do begin  {while del corte de control}
                dato.codigo:=lp^.dato.codigo;
                dato.nombre:=lp^.dato.nombre;
                dato.anio:=lp^.dato.anio;
                dato.precio:=lp^.dato.precio;  {aca asignamos cada campo del dato, ya que no podemos mandar lp.dato porque ese registro contiene la marca}
                agregaradelanteprod(lpm,dato); {procedure de agregar adelante para la lista de productos de esa marca}
                lp:=lp^.sig;
           end;
           {ahora crear el primer nodo de la lista horizontal}
           new(aux);
           aux^.dato:=marcaant;
           aux^.puntero:=lpm; {conectamos los nodos verticales al nodo vertical}
           aux^.sig:=lm;{en el primer nodo, nill}
           lm:=aux;
    end;

end;
procedure imprimirvertical (lpm:listaprodmarcas);
begin
    writeln(lpm^.dato.codigo);
    writeln(lpm^.dato.nombre);
     writeln(lpm^.dato.anio);
     writeln(lpm^.dato.precio);
end;

{ahora inciso b, pero para hacer el b y el c necesitamos hcaer un proceso para recorrer el arbol}
procedure recorrerarbol (lm:listamarcas);
var
  anioant,productosmarca,productosanio:integer;

  begin
   while (lm<>nil) do begin
   productosmarca:=0;
      writeln('marca: ',lm^.dato);
      while (lm^.puntero<>nil) do begin
        productosanio:=0;
        anioant:=lm^.puntero^.dato.anio;
        while (lm^.puntero<>nil) and(lm^.puntero^.dato.anio=anioant) do begin;
        imprimirvertical(lm^.puntero);
        productosanio:=productosanio+1;
        productosmarca:=productosmarca+1;
        lm^.puntero:=lm^.puntero^.sig;
        end;
        writeln('anio: ', anioant,'productos: ', productosanio);
      end;
      writeln('marca: ', lm^.dato,'productos: ', productosmarca);
      lm:=lm^.sig;
   end;



  end;


var
  lm:listamarcas;
  l: listaProductos;
  lpm:listaprodmarcas;
begin
    Randomize;

    l:= nil;
    crearLista(l);
    writeln ('Lista generada: ');
    imprimirLista(l);
    recorrerlistainicial(l,lm,lpm);
    recorrerarbol(lm);
    readln;
end.

