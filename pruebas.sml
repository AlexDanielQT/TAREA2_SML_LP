use "tarea02_fechas.sml";

fun comprobar (mensaje, condicion) =
    if condicion then () else raise Fail mensaje;

val _ = comprobar("Siglos gregorianos",
    not (reasonable_date(1900,2,29)) andalso reasonable_date(2000,2,29));
val _ = comprobar("Fronteras de febrero",
    fecha_de_ordinal(2024,60) = SOME (2024,2,29) andalso
    fecha_de_ordinal(2025,60) = SOME (2025,3,1));
val _ = comprobar("Valores fuera de dominio",
    List.all (fn x => fecha_de_ordinal x = NONE)
        [(0,1),(2025,0),(2025,366),(2024,367)] andalso
    dia_del_anio(2024,4,31) = NONE);
val _ = comprobar("Listas y duplicados",
    oldest [] = NONE andalso oldest [(2020,1,1),(1999,12,31)] = SOME (1999,12,31)
    andalso number_in_months_challenge([(2024,1,1),(2024,1,5)], [1,1]) = 2
    andalso month_range(31,33) = [1,2,2]);

(* Enumerar fechas en orden y contrastarlas con un contador independiente. *)
fun verificar_anio anio =
    let
        fun recorrer (13, _, ordinal) = ordinal - 1
          | recorrer (mes, dia, ordinal) =
            if dia > days_in_month_val(anio, mes) then recorrer(mes + 1, 1, ordinal)
            else let val fecha = (anio, mes, dia)
                 in comprobar("Fecha y ordinal deben coincidir en ambos sentidos",
                        dia_del_anio fecha = SOME ordinal andalso
                        fecha_de_ordinal(anio, ordinal) = SOME fecha);
                    recorrer(mes, dia + 1, ordinal + 1)
                 end
    in recorrer(1, 1, 1) end;

val dias = List.foldl (op +) 0 (List.tabulate(400, fn i => verificar_anio(2000+i)));
val _ = comprobar("Longitud del ciclo gregoriano", dias = 146097);
val _ = print "Pruebas superadas. Se verificaron 146097 fechas del ciclo gregoriano.\n";
