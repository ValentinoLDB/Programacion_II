Program twitter;
Uses
     sysutils;
Type
     tweet = record
	      codigoUsuario: integer;
	      nombreUsuario: string;
	      mensaje: string;
	      esRetweet: boolean;
     end;

     listaTweets = ^nodoLista;
     nodoLista = record
               dato: tweet;
               sig: listaTweets;
     end;

     {Completar agregando aquí las estructuras de datos necesarias en el ejercicio}
     tweet2=record
             mensaje:string;
             esRetweet:boolean;
     end;
     Listachica= ^nodoLista2;
     nodoLista2=record
             datoc:tweet2;
             sig:Listachica;
     end;
     datolg=record
        codigoUsuario: integer;
	nombreUsuario: string;
     end;

     Listagrande=^nodoListaG;
     nodoListaG=record
        datog:datolg;
        puntero:Listachica;
        sig:Listagrande;

     end;

{agregarAdelante - Agrega nro adelante de l}
Procedure agregarAdelante(var l: listaTweets; t: tweet);
var
   aux: listaTweets;
begin
     new(aux);
     aux^.dato := t;
     aux^.sig := l;
     l:= aux;
end;



{crearLista - Genera una lista con tweets aleatorios}
procedure crearLista(var l: listaTweets);
var
   t: tweet;
   texto: string;
   v : array [1..10] of string;
begin
     v[1]:= 'juan';
     v[2]:= 'pedro';
     v[3]:= 'carlos';
     v[4]:= 'julia';
     v[5]:= 'mariana';
     v[6]:= 'gonzalo';
     v[7]:='alejandro';
     v[8]:= 'silvana';
     v[9]:= 'federico';
     v[10]:= 'ruth';

     t.codigoUsuario := random(11);
     while (t.codigoUsuario <> 0) do Begin
          texto:= Concat(v[t.codigoUsuario], '-mensaje-', IntToStr(random (200)));
          t.nombreUsuario := v[t.codigoUsuario];
          t.mensaje := texto;
          t.esRetweet := (random(2)=0);
          agregarAdelante(l, t);
          t.codigoUsuario := random(11);
     end;
end;


{imprimir - Muestra en pantalla el tweet}
procedure imprimir(t: tweet);
begin
     with (t) do begin
          write('Tweet del usuario @', nombreUsuario, ' con codigo ',codigoUsuario, ': ', mensaje, ' RT:');
          if(esRetweet)then
               writeln(' Si')
          else
               writeln('No ');
     end;
end;


{imprimirLista - Muestra en pantalla la lista l}
procedure imprimirLista(l: listaTweets);
begin
     while (l <> nil) do begin
          imprimir(l^.dato);
          l:= l^.sig;
     end;
end;


{agregarElemento - Resuelve la inserción de la estructura ordenada}
procedure agregarOrdenado(var pri:listaTweets; t:tweet);
var
   nuevo, anterior, actual: listaTweets;
begin
     new (nuevo);
     nuevo^.dato:= t;
     nuevo^.sig := nil;
     if (pri = nil) then
          pri := nuevo
     else
     begin
          actual := pri;
          anterior := pri;
          while (actual<>nil) and (actual^.dato.nombreUsuario < nuevo^.dato .nombreUsuario) do begin
               anterior := actual;
               actual:= actual^.sig;
          end;
          if (anterior = actual) then
               pri := nuevo
          else
               anterior^.sig := nuevo;
          nuevo^.sig := actual;
     end;
end;


{generarNuevaEstructura - Resuelve la generación estructura ordenada}
procedure generarNuevaEstructura (lT: listaTweets; VAR listaOrdenada: listaTweets);
begin
     listaOrdenada := nil;
     while(lT <> nil) do begin
          agregarOrdenado(listaOrdenada, lT^.dato);
          lT := lT^.sig;
     end;
end;
{-----------------------------------------}
procedure agregaralc(Var lc:Listachica;d:tweet2);
var
   act,nue:Listachica;
begin
   new(nue);
   nue^.datoc:=d;
   nue^.sig:=nil;
   if(lc=nil)then lc:=nue
   else begin
       act:=lc;
       while (act^.sig<>nil) do
             act:=act^.sig;
       act^.sig:=nue;

   end;
end;

procedure agregaralg(var lg:Listagrande;d:datolg;var lc:listachica);
var
   act,nue:Listagrande;
begin
   new(nue);
   nue^.datog:=d;
   nue^.puntero:=lc;
   nue^.sig:=nil;
   if(lg=nil) then begin
        lg:=nue;
   end
   else begin
        act:=lg;
        while(act^.sig<>nil)do
           act:=act^.sig;
        act^.sig:=nue;


   end;
end;

procedure crearLL(lo:listaTweets;var lg:Listagrande;var lc:Listachica);
var

Coduseract:integer;
datouser:datolg;
dato2:tweet2;

begin
     lg:=nil;lc:=nil;
     while(lo<>nil)do begin
          Coduseract:=lo^.dato.codigoUsuario;
          datouser.codigoUsuario:=lo^.dato.codigoUsuario;
          datouser.nombreUsuario:=lo^.dato.nombreUsuario;
          while(lo<>nil)and(Coduseract=lo^.dato.codigoUsuario)do begin
          dato2.esRetweet:=lo^.dato.esRetweet;
          dato2.mensaje:=lo^.dato.mensaje;
          agregaralc(lc,dato2);
          lo:=lo^.sig;
          end;
          agregaralg(lg,datouser,lc);
     end;
end;

var
   l, l_ordenada: listaTweets; lg:Listagrande; lc:Listachica;
begin
     Randomize;

     l:= nil;
     crearLista(l);
     writeln ('Lista generada: ');
     imprimirLista(l);

     {Se crea la estructura ordenada}
     l_ordenada:= nil;
     generarNuevaEstructura(l,l_ordenada);
     writeln ('Lista ordenada: ');
     imprimirLista(l_ordenada);

     {Completar el programa}
     crearLL(l_ordenada,lg,lc);
     writeln('Fin del programa');
     readln;
end.

