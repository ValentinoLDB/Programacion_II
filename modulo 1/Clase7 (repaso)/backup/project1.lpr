program project1;

type

  libro=record
    titulo:string;
    ISBN:integer;
    clasificador_bibliografico:String;
  end;

  arbol=^nodoArbol;
  nodoArbol=record
    dato:libro;
    hi:arbol;
    hd:arbol;
  end;


{-----------------------------------}

procedure leerlibro(var lib:libro);

begin
  with lib do begin
    Writeln(' titulo: '); read(titulo);
    Writeln(' ISBN: '); read(ISBN);
    Writeln(' clasificador bibliografico: '); read(clasificador_bibliografico);
end;

end;


begin



end.

