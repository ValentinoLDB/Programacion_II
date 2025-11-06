program valentinoLiuDebenedictis;
const
  fin= 90909090;

type
    diaa=1..31; mess=1..12; anioo=2020..2023;
    fecha=record
      dia:diaa;
      mes:mess;
      anio:anioo;
      end;

    duenioo=record
      dni:longint;
      nombre_apellido:string;
      direccion:string;
    end;

    mascota=record
      identificador:string;
      tipodeanimal:string;
      peso:real;
      fechadeingreso:fecha;
      cantidad_interveciones:integer;
      duenio:duenioo;
    end;
{--------------------------------------}


    mascota2=record
      identificador:string;
      tipodeanimal:string;
      peso:real;
      fechadeingreso:fecha;
      cantidad_interveciones:integer;
    end;

    lista=^nodoLista;
    nodoLista=record
      dato:mascota2;
      sig:lista;
      end;

    arbol=^nodoArbol;
    nodoArbol=record
      dato:duenioo;
      listaint:lista;
      HI:arbol;
      HD:arbol;
    end;
{-----------------------------------------------------}

procedure leerduenio(var d:duenioo);
begin
     writeln('escribir el DNI del dueño ');readln(d.dni);
     writeln('escribir el nombbre y apellido del dueño ');readln(d.nombre_apellido);
     writeln('escribir la direccion del dueño ');readln(d.direccion);
end;

procedure leermascota(var masc:mascota);
var
  d:duenioo;
begin
     writeln('escribir el identificador ');readln(masc.identificador);
     writeln('escribir el tipodeanimal ');readln(masc.tipodeanimal);
     writeln('escribir el peso del animal ');readln(masc.peso);
     writeln('escribir la fecha de ingreso ');
     writeln('dia: ');
     readln(masc.fechadeingreso.dia);
     writeln('mes: ');
     readln(masc.fechadeingreso.mes);
     writeln('año: ');
     readln(masc.fechadeingreso.anio);
     writeln('escribir la cantidad de intervenciones del animal ');readln(masc.cantidad_interveciones);
     leerduenio(d);
     masc.duenio:=d;
end;

procedure agregarAtras(var l:lista; m:mascota );
var
   act,nue:lista;
begin
     new(nue);
     nue^.dato.identificador:=m.identificador ;
     nue^.dato.tipodeanimal:=m.tipodeanimal ;
     nue^.dato.peso:=m.peso ;
     nue^.dato.fechadeingreso:=m.fechadeingreso ;
     nue^.dato.cantidad_interveciones:=m.cantidad_interveciones ;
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

procedure datosduenio(var dd:duenioo;d:duenioo);
begin
     dd.dni:=d.dni;
     dd.nombre_apellido:=d.nombre_apellido;
     dd.direccion:=d.direccion;
end;

procedure insertar(Var a:arbol;masc:mascota);
  var
   nue:arbol;
  begin
     if(a=nil)then begin
        new(nue);
        datosduenio(nue^.dato,masc.duenio);
        nue^.HD:=nil;
        nue^.HI:=nil;
        nue^.listaint:=nil;
        agregarAtras(nue^.listaint,masc);
        a:=nue;
     end
     else begin
       if(a^.dato.DNI>masc.duenio.dni)then
          insertar(a^.HI,masc)
       else
         if(a^.dato.DNI<masc.duenio.dni)then
          insertar(a^.HD,masc)
       else
         agregarAtras(a^.listaint,masc);
     end;
  end;


procedure CrearArbol(Var a:arbol);
var
  masc:mascota;
begin
     leermascota(masc);
     while(masc.duenio.dni<>fin)do begin
         insertar(a,masc);
         leermascota(masc);
     end;
end;


procedure cantintervenciones(l:lista;var t:integer);
var
  aux:lista;
begin
   aux:=l;
   t:=0;
   while (aux<>nil) do begin
         t:=t+aux^.dato.cantidad_interveciones;
         aux:=aux^.sig;
   end;
end;

procedure menorintervenciones(a:arbol;var min:integer;var dmin:string);
var
  t:integer;
begin
   if(a<>nil)then begin
      menorintervenciones(a^.HI,min,dmin);
      cantintervenciones(a^.listaint,t);
      if(t<min)then begin
        min:=t;
        dmin:=a^.dato.direccion;
      end;
      menorintervenciones(a^.HD,min,dmin);
   end;
end;

procedure imprimirDueniosEnRango(a:arbol;inf:integer;sup:integer);
begin
  if (a <> nil) then
    if (a^.dato.DNI >= inf) then
      if (a^.dato.DNI <= sup) then begin
        imprimirDueniosEnRango(a^.hd, inf, sup);
        writeln('DNI: ', a^.dato.DNI);
        writeln('Nombre y apellido: ', a^.dato.nombre_apellido);
        imprimirDueniosEnRango(a^.hi, inf, sup);
      end
      else
        imprimirDueniosEnRango(a^.hi, inf, sup)
    else
      imprimirDueniosEnRango(a^.hd, inf, sup);
end;

procedure imprimirmascotaquecumple(l:lista);
var
  aux:lista;
begin
  aux:=l;
  while (aux<>nil) do begin
        if(aux^.dato.peso>10.0)and(aux^.dato.fechadeingreso.mes <= 3)and(aux^.dato.fechadeingreso.mes >= 1)then begin
          writeln('identificador de la mascota: ',aux^.dato.identificador);
          writeln('tipo de mascota: ',aux^.dato.tipodeanimal);
        end;
        aux:=aux^.sig;
  end;
end;

procedure imprimirCondiciones(a:arbol);
begin
  if(a<>nil)then begin
     imprimirCondiciones(a^.HI);
     writeln('duenio: ',a^.dato.nombre_apellido);
     imprimirmascotaquecumple(a^.listaint);
     imprimirCondiciones(a^.HD);
  end;
end;

var
  a:arbol;
  min:integer;
  dmin:String;
  inf,sup:integer;//lo dejo asi para probar, pasar a longint
begin
  a:=nil;
  min:=9999;
  dmin:='';
  inf:=15000000;
  sup:=30000000;
  CrearArbol(a);
  menorintervenciones(a,min,dmin);
  writeln('la direccion del dueño que sus mascotas tienen menor cantidad de intevenciones: ',dmin);
  imprimirDueniosEnRango(a,inf,sup);
  imprimirCondiciones(a);
  writeln('enter para finalizar');
  readln();
end.








