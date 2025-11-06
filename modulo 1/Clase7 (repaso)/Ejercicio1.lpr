Program Ejercicio1;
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

     usuario=record
             codigoUsuario: integer;
	     nombreUsuario: string;
      end;

     arbol = ^nodoArbol;
     nodoArbol = record
               dato: usuario;
               contador: integer;
               hi: arbol;
               hd: arbol;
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
begin
     t.codigoUsuario := random(2000);
     while (t.codigoUsuario <> 0) do Begin
          texto:= Concat(IntToStr(t.codigoUsuario), '-mensaje-', IntToStr(random (200)));
          t.nombreUsuario := Concat('Usuario-',IntToStr(t.codigoUsuario));
          t.mensaje := texto;
          t.esRetweet := (random(2)=0);
          agregarAdelante(l, t);
          t.codigoUsuario := random(2000);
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

{---------------------}

procedure insertar(Var a:arbol;dato:tweet);
  var
   nue:arbol;
  begin
     if(a=nil)then begin
        new(nue);
        nue^.dato.codigoUsuario:=dato.codigoUsuario;
        nue^.dato.nombreUsuario:=dato.nombreUsuario;
        nue^.HD:=nil;
        nue^.HI:=nil;
        nue^.contador:=1;
        a:=nue;
     end
     else begin
       if(a^.dato.codigoUsuario>dato.codigoUsuario)then
          insertar(a^.HI,dato)
       else
         if(a^.dato.codigoUsuario<dato.codigoUsuario)then
          insertar(a^.HD,dato)
       else
         a^.contador:= (a^.contador) + 1;

     end;
  end;

procedure CrearArbol(Var a:arbol;l:listaTweets);
   begin
        while(l<>nil)do begin
           insertar(a,l^.dato);
           l:=l^.sig;
        end;
   end;
procedure verValoresEnRango(a:arbol;inf:integer;sup:integer);
begin
  if (a <> nil) then
    if (a^.dato.codigoUsuario >= inf) then
      if (a^.dato.codigoUsuario <= sup) then begin
        verValoresEnRango(a^.hi, inf, sup);
        writeln('@usuario ',a^.dato.codigoUsuario,'cantidad de tweets: ',a^.contador);
        verValoresEnRango (a^.hd, inf, sup);
      end
      else
        verValoresEnRango(a^.hi, inf, sup)
    else
      verValoresEnRango(a^.hd, inf, sup);
end;
procedure MaxTwittero(a:arbol;var max:integer;var usuarioMax:String);
var
   m:integer;

begin
   if(a<>nil)then begin
     MaxTwittero(a^.hi,max,usuarioMax);
        m:=a^.contador;
        if(m>max)then begin
          max:=m;
          usuarioMax:=a^.dato.nombreUsuario;
        end;
     MaxTwittero(a^.hd,max,usuarioMax);

   end;

end;


var
   l: listaTweets;
   a: arbol;
   inf,sup,max:integer;
   usuarioMax:String;
begin
     Randomize;
     a:=nil;
     l:= nil;
     inf:=100;
     sup:=700;
     max:=-1;
     crearLista(l);
     writeln ('Lista generada: ');
     imprimirLista(l);

     {Completar el programa}
     CrearArbol(a,l);
     verValoresEnRango(a,inf,sup);
     MaxTwittero(a,max,usuarioMax);
     writeln('el nombre usuario con mas tweets es: ',usuarioMax);
     writeln('Fin del programa');
     readln;
end.
