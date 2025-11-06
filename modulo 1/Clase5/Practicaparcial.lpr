Program Practicaparcial;
Uses
     sysutils;
CONST
  DNIX=34807474;
Type
     str70= string[70];

	 jugador = record
        DNI: longint;
	    nombre_apellido: str70;
        equipo: str70;
	    goles: integer;
     end;

         jugador2 = record
        DNI: longint;
	    nombre_apellido: str70;
        equipo: str70;
     end;

     lista = ^nodoLista;
     nodoLista = record
	    dato: jugador;
	    sig: lista;
     end;

	fecha=record
		dia:1..31;
		mes:1..12;
		anio:integer;
	end;

    partido= record
		identificador: longint;
		local: str70;
		visitante: str70;
		fecha_partido: fecha;
        estadio: str70;
		goleadores: lista;
     end;

     listaPartidos = ^nodoPartidos;
     nodoPartidos = record
            dato: partido;
            sig: listaPartidos;
     end;

     nombres= array [1..20] of str70;

     {Completar con los tipos de datos necesarios}
//-------

     lista2 = ^nodo2 ;
     nodo2 = record
            fecha:fecha;
            goles:integer;
            sig:lista2;
     end;

     arbol = ^nodoA;
     nodoA = record
            dato:jugador2;
            listaint:lista2;
            hi:arbol;
            hd:arbol;
     end;

     listaNivel = ^nodoN;
     nodoN = record
           info: arbol;
           sig: listaNivel;
     end;

//-------

procedure cargarFecha(var f: fecha);
begin
  f.dia:= random(30)+1;
  f.mes := random(12)+1;
  if(f.mes = 2) and (f.dia > 28)then
	f.dia := 28
  else
	if((f.mes = 4) or (f.mes = 6) or (f.mes =9) or (f.mes = 11)) and (f.dia = 31)then
		f.dia := 30;
  f.anio:=2022;
end;

Procedure agregar(var l: listaPartidos; p: partido);
var
   aux: listaPartidos;
begin
     new(aux);
     aux^.dato := p;
     aux^.sig := l;
     l:= aux;
end;


Procedure AgregarAtras (var l, ult: listaNivel; a:arbol);
 var nue:listaNivel;

 begin
 new (nue);
 nue^.info := a;
 nue^.sig := nil;
 if l= nil then l:= nue
           else ult^.sig:= nue;
 ult:= nue;
 end;

Procedure agregarJugador(var l: lista; j: jugador);
var
   aux: lista;
begin
     new(aux);
     aux^.dato := j;
     aux^.sig := l;
     l:= aux;
end;

procedure cargarEquipos(var v:nombres );
begin
     v[1]:='Atletico Tucuman';
     v[2]:='Huracan';
     v[3]:='Gimnasia LP';
     v[4]:='Godoy Cruz';
     v[5]:='Argentino Juniors';
     v[6]:='River';
     v[7]:='Boca';
     v[8]:='Racing';
     v[9]:='Platense';
     v[10]:='San Lorenzo';
     v[11]:='Patronato';
     v[12]:='Estudiantes';
     v[13]:='Union';
     v[14]:='Newells';
     v[15]:='Barracas';
     v[16]:='Tigre';
     v[17]:='Arsenal';
     v[18]:='Sarmiento';
     v[19]:='Central';
     v[20]:='Colon';
end;

procedure cargarJugadores(var l: lista; local, visitante:str70);
var
   j: jugador;
   cant, i, pos, loc_vis: integer;
   v: nombres;
begin
     cant := random(2);
     v[1]:='Lionel Perez';
     v[2]:='Martin Fernandez';
     v[3]:='Mariano Gomez';
     v[4]:='Alejandro Gonzalez';
     v[5]:='Fermin Martinez';
     v[6]:='Nicolas Castro';
     v[7]:='Gonzalo Villareal';
     v[8]:='Tadeo Parodi';
     v[9]:='Juan Pablo Silvestre';
     v[10]:='Mariano Sanchez';
     v[11]:='Alejo Monden';
     v[12]:='Agustin Paz';
     v[13]:='Juan Salto';
     v[14]:='Matias Pidone';
     v[15]:='Luis Hernandez';
     v[16]:='Cristian Herrera';
     v[17]:='Santiago Manzur';
     v[18]:='Julian Darino';
     v[19]:='Victor Abila';
     v[20]:='Luciano Segura';
     if((local='Colon')or(visitante='Colon'))then
     begin
        with(j) do begin
           DNI := 34807474;
           nombre_apellido:='Leandro Romanut';
		   equipo:='Colon';
		   goles:=random(3)+1;
        end;
        agregarJugador(l, j);
     end;
     for i:=1 to cant do
     begin
       with(j) do begin
          DNI := random(18000000)+20000000;;
          pos:= random(20)+1;
          nombre_apellido:= v[pos];
          loc_vis:= random(2)+1;
          if(loc_vis=1)then
            equipo:=local
          else
            equipo:=visitante;
	      goles:=random(3)+1;
       end;
       agregarJugador(l, j);
     end;
end;

procedure crearLista(var l: listaPartidos);
var
   p: partido;
   cant,i,pos,loc,vis: integer;
   v, v2: nombres;
begin
     cant := random(20)+1;
     v[1]:= 'Antonio Vespucio Liberti';
     v[2]:= 'Mario Alberto Kempes';
     v[3]:= 'Alberto Armando';
     v[4]:= 'Ciudad de La Plata';
     v[5]:= 'Presidente Peron';
     v[6]:= 'Jose Amalfitani';
     v[7]:= 'Tomas Adolfo Duco';
     v[8]:= 'Libertadores de America';
     v[9]:= 'Pedro Bidegain';
     v[10]:= 'Nestor Diaz Perez';
     v[11]:= 'Marcelo Bielsa';
     v[12]:= 'Gigante de Arroyito';
     v[13]:= 'Malvinas Argentinas';
     v[14]:= 'Brigadier General Estanislao Lopez';
     v[15]:= 'Eduardo Gallardon';
     v[16]:= 'Jose Maria Minella';
     v[17]:= 'Florencio Sola';
     v[18]:= 'Monumental Jose Fierro';
     v[19]:= 'Nueva España';
     v[20]:= 'Nuevo Francisco Urbano';
     cargarEquipos(v2);
     for i:=1 to cant do
     begin
          with(p) do begin
               identificador:= random (100000)+1;
               pos:= random(20)+1;
               estadio:= v[pos];
               loc:= random(20)+1;
               local:=v2[loc];
               vis:= random(20)+1;
               visitante:=v2[vis];
               while(local=visitante)do
               begin
                   vis:= random(20)+1;
                   visitante:=v2[vis];
               end;
               cargarFecha(fecha_partido);
               goleadores:= nil;
               cargarJugadores(goleadores, local, visitante);
          end;
          agregar(l, p);
       end;
end;


procedure imprimirJugador(j: jugador);
begin
     with (j) do begin
          writeln('JUGADOR: ', nombre_apellido, ' | DNI: ',DNI, ' | EQUIPO: ', equipo, ' | GOLES: ', goles);
     end;
end;

procedure imprimirJugadores(l: lista);
begin
     while (l <> nil) do begin
          imprimirJugador(l^.dato);
          l:= l^.sig;
     end;
end;

procedure imprimir(p: partido);
begin
     with (p) do begin
          writeln('');
          writeln('PARTIDO: ', identificador, ' | EQ. LOCAL: ',local, ' | EQ. VISITANTE: ', visitante, ' | FECHA: ', fecha_partido.dia,'/',fecha_partido.mes,'/',fecha_partido.anio, ' | ESTADIO: ', estadio);
          imprimirJugadores(goleadores);
     end;
end;

procedure imprimirLista(l: listaPartidos);
begin
     while (l <> nil) do begin
          imprimir(l^.dato);
          l:= l^.sig;
     end;
end;

//---------------------------------------------------

procedure datos(var dat:jugador2; dato:jugador);
begin
     with (dat) do begin
        DNI:=dato.DNI;
        nombre_apellido:= dato.nombre_apellido;
        equipo := dato.equipo;
        end;
end;

procedure fechaGol(var l:lista2; f:fecha; ju:jugador);
var
   act,nue:lista2;
begin
     new(nue);
     nue^.fecha:= f ;
     nue^.goles:=ju.goles;
     nue^.sig:=nil;
     if (l<>nil) then begin
       act:=l;
       while(act^.sig<>nil)do begin
            act:=act^.sig;
            end;
       act^.sig:=nue;
       end
       else
       l:=nue;
end;

{procedure agregarAlFinal(var l:arbolCod; dato:integer);
var
  act,nue:arbolCod;
begin
     new(nue);
     nue^.codigo:=dato;
     nue^.sig:=nil;
     if (l<>nil) then begin
       act:=l;
       while(act^.sig<>nil)do begin
            act:=act^.sig;
            end;
       act^.sig:=nue;
       end
       else
       l:=nue;
end;     }

procedure insertar(Var a:arbol;f:fecha;jug:jugador);
  var
   nue:arbol;
  begin
     if(a=nil)then begin
        new(nue);
        datos(nue^.dato,jug);
        nue^.HD:=nil;
        nue^.HI:=nil;
        nue^.listaint:=nil;
        fechaGol(nue^.listaint,f,jug);
        a:=nue;
     end
     else begin
       if(a^.dato.DNI>jug.DNI)then
          insertar(a^.HI,f,jug)
       else
         if(a^.dato.DNI<jug.DNI)then
          insertar(a^.HD,f,jug)
       else
         fechaGol(a^.listaint,f,jug);
     end;
  end;

procedure CrearArbol(Var a:arbol;l:listaPartidos);
var
 aux:lista;
   begin
        while(l<>nil)do begin
             aux:=l^.dato.goleadores;
             while(aux<>nil)do begin
                insertar(a,l^.dato.fecha_partido,aux^.dato);
                aux:=aux^.sig;
             end;
           l:=l^.sig;
        end;
   end;


{function sumagoles(l:lista2):integer;
var
 sum:integer;
begin
   sum:=0;
   while(l<>nil)do begin
      sum:= sum+l^.goles;
      l:=l^.sig;
   end;
   sumagoles:=sum;
end;}


{function EQUIPMAXGOLEADOR(a:arbol):String;
var

begin

   if ( a <> nil ) then begin
    EQUIPMAXGOLEADOR (a^.HI);
    m:=cantg(a^.listaint);
    if(m>max)then begin
       max:=m;
       EQUIPMAXGOLEADOR:=a^.dato.equipo;
    end;
    EQUIPMAXGOLEADOR (a^.HD);
  end;
end;}

function cantg(l:lista2):integer;
var
 tot:integer;
 aux:lista2;
begin
   tot:=0;
   aux:=l;
   while (aux<>nil) do begin
         tot:=tot+aux^.goles;
         aux:=aux^.sig;
   end;
   cantg:=tot;
end;

procedure EquipMaxGoleador(a:arbol;var max:integer;var equipoMax:String);
var
   m:integer;
begin
   if(a<>nil)then begin
     EquipMaxGoleador(a^.hi,max,equipoMax);
        m:=cantg(a^.listaint);
        if(m>max)then begin
          max:=m;
          equipoMax:=a^.dato.equipo;
        end;
     EquipMaxGoleador(a^.hd,max,equipoMax);
   end;
end;

{procedure imprimirJugadoresEnRango(a:arbol);
begin
  if (a <> nil) then begin
    imprimirJugadoresEnRango(a^.hd);
    if (a^.dato.DNI >= 28000000) and (a^.dato.DNI <= 32000000) then begin
      writeln('DNI: ', a^.dato.DNI);
      writeln('Nombre y apellido: ', a^.dato.nombre_apellido);
    end;
    imprimirJugadoresEnRango(a^.hi);
  end;
end;}

procedure imprimirJugadoresEnRango(a:arbol;inf:integer;sup:integer);
begin
  if (a <> nil) then
    if (a^.dato.DNI >= inf) then
      if (a^.dato.DNI <= sup) then begin
        imprimirJugadoresEnRango(a^.hi, inf, sup);
        writeln('DNI: ', a^.dato.DNI);
        writeln('Nombre y apellido: ', a^.dato.nombre_apellido);
        imprimirJugadoresEnRango(a^.hd, inf, sup);
      end
      else
        imprimirJugadoresEnRango(a^.hi, inf, sup)
    else
      imprimirJugadoresEnRango(a^.hd, inf, sup);
end;

procedure borrarlista(Var l:lista2);
var
   sig:lista2;
begin
  while(l<>nil) do begin
    sig:=l^.sig;
    dispose(l);
    l:=sig;
  end;
end;

function buscarmin(a:arbol):arbol;
begin
  if (a=nil) then
  buscarmin:=NIL
   else if (a^.HI=nil) then buscarmin:=a
   else buscarmin:=buscarmin(a^.HI)
end;

{procedure eliminar(var a:arbol;X:longint;var b:boolean;z:boolean);
var
aux:arbol;
begin
 if (a=nil) then b:=false     //Mientras no este parado en el DNI, buscar
 else begin if (a^.dato.DNI>X) then      //Buscar por izquierda si es menor
      eliminar(a^.HI,x,b,z)
      else if (a^.dato.DNI<X) then   //Buscar por derecha si es mayor
           eliminar(a^.HD,X,b,z)
         else begin
           b:=true;  //Estoy parado en el dato a eleminar
              if  (a^.HD=nil) and (a^.HI=nil) then begin  //Si no tiene hijos, borrar sin mas
                aux:=a;
                if not(z)then
                   borrarlista(aux^.listaint);
                dispose(aux);
                a:=nil;
              end

              else
              if (a^.HD<>nil) and (a^.HI=nil) then begin  //No tiene HI, pero si derecho
                 aux:=a;
                 a:=a^.HD;
                 if not(z)then
                    borrarlista(aux^.listaint);
                 dispose(aux);
               end
               else if (a^.HD=nil) and (a^.HI<>nil) then begin
                   aux:=a;
                   a:=a^.HI;
                   if not(z)then
                      borrarlista(aux^.listaint);
                   dispose(aux);
                   end
                else begin
                    z:=true; //esto lo hago para no perder la lista interna cuando mande a eliminar en el final de este caso
                    borrarlista(a^.listaint);    //Como eliminar la lista del dato que queremos borrar
                    aux:=buscarmin(a^.HD);
                    a^.dato:=aux^.dato;
                    a^.listaint:=aux^.listaint; //##
                    eliminar(a^.HD,a^.dato.DNI,b,z); //al hacer esto, estariamos borrando el nodo repetido, pero a su vez la lista que este tiene, que es la misma que enlazamos en ##)
                    end;
          end;
   end;
 end;}

procedure eliminar(var a:arbol;X:longint;var b:boolean;var z:boolean);
var
  aux:arbol;
begin
  if (a=nil) then
    b := false //Mientras no esté parado en el DNI, buscar
  else
  begin
    if (X < a^.dato.DNI) then
      eliminar(a^.HI, X, b, z)
    else if (X > a^.dato.DNI) then
      eliminar(a^.HD, X, b, z)
    else
    begin
      b := true; //Estoy parado en el dato a eliminar
      if (a^.HD = nil) and (a^.HI = nil) then begin //Si no tiene hijos, borrar sin más
        aux := a;
        if not(z) then
          borrarlista(aux^.listaint);
        dispose(aux);
        a := nil;
      end
      else if (a^.HD<>nil) and (a^.HI=nil) then begin //No tiene HI, pero sí derecho
        aux := a;
        a := a^.HD;
        if not(z) then
          borrarlista(aux^.listaint);
        dispose(aux);
      end
      else if (a^.HD=nil) and (a^.HI<>nil) then begin //No tiene HD, pero sí izquierdo
        aux := a;
        a := a^.HI;
        if not(z) then
          borrarlista(aux^.listaint);
        dispose(aux);
      end
      else //Tiene ambos hijos
      begin
        z := true; //esto lo hago para no perder la lista interna cuando mande a eliminar en el final de este caso
        borrarlista(a^.listaint);
        aux := buscarmin(a^.HD);
        a^.dato := aux^.dato;
        a^.listaint := aux^.listaint;
        eliminar(a^.HD, aux^.dato.DNI, b, z);
      end;
    end;
  end;
end;


procedure imprimirdatosjugador(jg:jugador2);
begin

  Writeln(jg.DNI, ' ');
  Writeln(jg.nombre_apellido, ' ');
  Writeln(jg.equipo, ' ');
end;

procedure imprimirlistaint(l:lista2);
var
  aux:lista2;
begin
  aux:=l;
  while aux<>nil do begin
    writeln(aux^.goles);
    aux:=aux^.sig;
  end;

end;

procedure enOrden(a:Arbol);
begin
  if (a<>nil) then
  begin
    enOrden(a^.hi);
    imprimirdatosjugador(a^.dato);
    imprimirlistaint(a^.listaint);
    enOrden(a^.hd);
  end;
end;


function ContarElementos (l: listaNivel): integer;
  var c: integer;
begin
 c:= 0;
 While (l <> nil) do begin
   c:= c+1;
   l:= l^.sig;
 End;
 contarElementos := c;
end;

Procedure imprimirpornivel(a: arbol);
var
   l, aux, ult: listaNivel;
   nivel, cant, i: integer;
begin
   l:= nil;
   if(a <> nil)then begin
                 nivel:= 0;
                 agregarAtras (l,ult,a);
                 while (l<> nil) do begin
                    nivel := nivel + 1;
                    cant:= contarElementos(l);
                    write ('Nivel ', nivel, ': ');
                    for i:= 1 to cant do begin
                      write (l^.info^.dato.DNI, ' Nombre: ', l^.info^.dato.nombre_apellido, ' Equipo: ', l^.info^.dato.equipo, ' | ' );
                      if (l^.info^.HI <> nil) then agregarAtras (l,ult,l^.info^.HI);
                      if (l^.info^.HD <> nil) then agregarAtras (l,ult,l^.info^.HD);
                      aux:= l;
                      l:= l^.sig;
                      dispose (aux);
                     end;
                     writeln;
                 end;
               end;
end;




var
   l: listaPartidos;
   a:arbol;
   max:integer;
   equipmax:string;
   b,z:boolean;
   inf,sup:integer;
begin
     Randomize;
     max:=-1;equipmax:='';
     a:=nil;
     l:= nil;
     z:=false;
     inf:=28000000;
     sup:=32000000;
     crearLista(l); {carga automatica de la estructura disponible}
     writeln ('LISTA GENERADA: ');
     imprimirLista(l);

     {Completar el programa}

     CrearArbol(a,l);
     enOrden(a);
     {EquipMaxGoleador(a,max,equipmax);
     writeln('el equipo con el maximo goleador es: ',EquipMax);
     {writeln('el equipo con el maximo goleador es: ',EquipMaxGoleador(a));}
     imprimirJugadoresEnRango(a,inf,sup);
     writeln('');writeln('');
     writeln('antes de borrar: ');
     writeln('');writeln('');
     //enOrden(a);
     imprimirpornivel(a);
     eliminar(a,DNIX,b,z);if not(b) then writeln('no se encontro el dato a borrar');
     writeln('');writeln('');
     writeln('despues de borrar: ');
     writeln('');writeln('');
     //enOrden(a);
     imprimirpornivel(a);
     writeln('');writeln('');}
     writeln('Fin del programa');
     readln;
end.
