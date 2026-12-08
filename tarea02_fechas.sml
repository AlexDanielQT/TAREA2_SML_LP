(* ============================================================
   Tarea 02 - Lenguajes de Programación
   Universidad Nacional del Altiplano - Puno
   Ingeniería de Sistemas - VII Ciclo, Grupo B
   Alumno : Alex Daniel Quispe Tapia  |  Código: 231522
   Fecha  : 19 de Mayo de 2026
   Objetivo: Funciones SML relacionadas con fechas del calendario
   ============================================================ *)

(* ------------------------------------------------------------ *)
(* PROBLEMA 1: is_older                                          *)
(* Recibe dos fechas (int*int*int) y devuelve true si la         *)
(* primera es estrictamente anterior a la segunda.               *)
(* Compara año primero, luego mes, luego día.                    *)
(* ------------------------------------------------------------ *)
fun is_older ((y1, m1, d1) : int * int * int,
              (y2, m2, d2) : int * int * int) : bool =
    if    y1 <> y2 then y1 < y2
    else if m1 <> m2 then m1 < m2
    else d1 < d2

(* Pruebas *)
val test1a = is_older((2020, 1, 1), (2021, 1, 1))   (* true  *)
val test1b = is_older((2021, 1, 1), (2020, 1, 1))   (* false *)
val test1c = is_older((2020, 3, 5), (2020, 3, 5))   (* false - iguales *)
val test1d = is_older((2020, 2, 28),(2020, 3, 1))   (* true  *)


(* ------------------------------------------------------------ *)
(* PROBLEMA 2: number_in_month                                   *)
(* Recibe una lista de fechas y un mes (entero).                 *)
(* Devuelve cuántas fechas de la lista pertenecen a ese mes.     *)
(* ------------------------------------------------------------ *)
fun number_in_month (dates : (int * int * int) list,
                     month : int) : int =
    case dates of
        []               => 0
      | (_, m, _) :: rest =>
            (if m = month then 1 else 0) + number_in_month(rest, month)

(* Pruebas *)
val test2a = number_in_month([(2026,1,1),(2026,2,5),(2026,1,31)], 1)  (* 2 *)
val test2b = number_in_month([], 3)                                    (* 0 *)
val test2c = number_in_month([(2026,4,10)], 4)                         (* 1 *)


(* ------------------------------------------------------------ *)
(* PROBLEMA 3: number_in_months                                  *)
(* Recibe una lista de fechas y una lista de meses.              *)
(* Devuelve cuántas fechas están en alguno de esos meses.        *)
(* Asume que la lista de meses no tiene repetidos.               *)
(* Usa number_in_month para cada mes de la lista.                *)
(* ------------------------------------------------------------ *)
fun number_in_months (dates  : (int * int * int) list,
                      months : int list) : int =
    case months of
        []         => 0
      | m :: rest  => number_in_month(dates, m) + number_in_months(dates, rest)

(* Pruebas *)
val test3a = number_in_months([(2026,1,1),(2026,2,5),(2026,3,10)], [1,3])  (* 2 *)
val test3b = number_in_months([(2026,5,1)], [])                            (* 0 *)
val test3c = number_in_months([(2026,6,1),(2026,6,15)], [6,7])             (* 2 *)


(* ------------------------------------------------------------ *)
(* PROBLEMA 4: dates_in_month                                    *)
(* Recibe una lista de fechas y un mes.                          *)
(* Devuelve la sublista de fechas que pertenecen a ese mes,      *)
(* en el mismo orden original.                                   *)
(* ------------------------------------------------------------ *)
fun dates_in_month (dates : (int * int * int) list,
                    month : int) : (int * int * int) list =
    case dates of
        []               => []
      | (y, m, d) :: rest =>
            if m = month
            then (y, m, d) :: dates_in_month(rest, month)
            else dates_in_month(rest, month)

(* Pruebas *)
val test4a = dates_in_month([(2026,1,5),(2026,2,10),(2026,1,20)], 1)
             (* [(2026,1,5),(2026,1,20)] *)
val test4b = dates_in_month([(2026,3,1)], 5)   (* [] *)


(* ------------------------------------------------------------ *)
(* PROBLEMA 5: dates_in_months                                   *)
(* Recibe una lista de fechas y una lista de meses.              *)
(* Devuelve la sublista de fechas que pertenecen a alguno de     *)
(* esos meses. Usa dates_in_month y el operador @.               *)
(* ------------------------------------------------------------ *)
fun dates_in_months (dates  : (int * int * int) list,
                     months : int list) : (int * int * int) list =
    case months of
        []        => []
      | m :: rest => dates_in_month(dates, m) @ dates_in_months(dates, rest)

(* Pruebas *)
val test5a = dates_in_months([(2026,1,1),(2026,2,5),(2026,3,10)], [1,3])
             (* [(2026,1,1),(2026,3,10)] *)
val test5b = dates_in_months([(2026,4,1)], [])  (* [] *)


(* ------------------------------------------------------------ *)
(* PROBLEMA 6: get_nth                                           *)
(* Recibe una lista de cadenas y un entero n.                    *)
(* Devuelve el n-ésimo elemento (la cabeza es el elemento 1).    *)
(* No maneja el caso de lista vacía o n fuera de rango.          *)
(* ------------------------------------------------------------ *)
fun get_nth (strs : string list, n : int) : string =
    if n = 1 then hd strs
    else get_nth(tl strs, n - 1)

(* Pruebas *)
val test6a = get_nth(["a","b","c","d"], 1)   (* "a" *)
val test6b = get_nth(["a","b","c","d"], 3)   (* "c" *)
val test6c = get_nth(["Enero","Febrero","Marzo"], 2)  (* "Febrero" *)


(* ------------------------------------------------------------ *)
(* PROBLEMA 7: date_to_string                                    *)
(* Convierte una fecha al formato "20 de Enero de 2026".         *)
(* Usa get_nth con una lista de 12 nombres de mes.               *)
(* ------------------------------------------------------------ *)
fun date_to_string ((year, month, day) : int * int * int) : string =
    let
        val meses = ["Enero","Febrero","Marzo","Abril","Mayo","Junio",
                     "Julio","Agosto","Septiembre","Octubre","Noviembre","Diciembre"]
    in
        Int.toString day ^ " de " ^ get_nth(meses, month) ^ " de " ^ Int.toString year
    end

(* Pruebas *)
val test7a = date_to_string(2026, 1, 20)   (* "20 de Enero de 2026"     *)
val test7b = date_to_string(2025, 9, 15)   (* "15 de Septiembre de 2025"*)
val test7c = date_to_string(2000, 12, 31)  (* "31 de Diciembre de 2000" *)


(* ------------------------------------------------------------ *)
(* PROBLEMA 8: number_before_reaching_sum                        *)
(* Recibe sum (positivo) y una lista de enteros positivos.       *)
(* Devuelve n tal que los primeros n elementos suman < sum,      *)
(* pero los primeros n+1 elementos suman >= sum.                 *)
(* ------------------------------------------------------------ *)
fun number_before_reaching_sum (sum  : int,
                                 nums : int list) : int =
    if hd nums >= sum then 0
    else 1 + number_before_reaching_sum(sum - hd nums, tl nums)

(* Pruebas *)
val test8a = number_before_reaching_sum(10, [1,2,3,4,5])  (* 3: 1+2+3=6<10, 1+2+3+4=10>=10 *)
val test8b = number_before_reaching_sum(1,  [5,3,2])      (* 0: 5>=1 *)
val test8c = number_before_reaching_sum(31, [31,28,31,30,31,30,31,31,30,31,30,31])  (* 0 *)
val test8d = number_before_reaching_sum(32, [31,28,31,30,31,30,31,31,30,31,30,31])  (* 1 *)


(* ------------------------------------------------------------ *)
(* PROBLEMA 9: what_month                                        *)
(* Recibe el día del año (1-365) y devuelve el mes (1-12).       *)
(* Usa una lista con los días de cada mes y                      *)
(* number_before_reaching_sum.                                   *)
(* ------------------------------------------------------------ *)
fun what_month (day : int) : int =
    let
        val dias_mes = [31,28,31,30,31,30,31,31,30,31,30,31]
    in
        number_before_reaching_sum(day, dias_mes) + 1
    end

(* Pruebas *)
val test9a = what_month(1)    (* 1  - Enero   *)
val test9b = what_month(31)   (* 1  - Enero   *)
val test9c = what_month(32)   (* 2  - Febrero *)
val test9d = what_month(33)   (* 2  - Febrero *)
val test9e = what_month(365)  (* 12 - Diciembre *)
val test9f = what_month(60)   (* 3  - Marzo (día 60 = 1 Marzo sin bisiesto) *)


(* ------------------------------------------------------------ *)
(* PROBLEMA 10: month_range                                      *)
(* Recibe day1 y day2 (días del año).                            *)
(* Devuelve [mes(day1), mes(day1+1), ..., mes(day2)].            *)
(* Si day1 > day2 devuelve [].                                   *)
(* ------------------------------------------------------------ *)
fun month_range (day1 : int, day2 : int) : int list =
    if day1 > day2 then []
    else what_month day1 :: month_range(day1 + 1, day2)

(* Pruebas *)
val test10a = month_range(31, 33)   (* [1,2,2] *)
val test10b = month_range(5, 5)     (* [1]     *)
val test10c = month_range(10, 5)    (* []      *)
val test10d = month_range(59, 61)   (* [2,2,3] *)


(* ------------------------------------------------------------ *)
(* PROBLEMA 11: oldest                                           *)
(* Recibe una lista de fechas.                                   *)
(* Devuelve NONE si la lista está vacía,                         *)
(* o SOME d donde d es la fecha más antigua.                     *)
(* ------------------------------------------------------------ *)
fun oldest (dates : (int * int * int) list) : (int * int * int) option =
    case dates of
        []         => NONE
      | d :: rest  =>
            (case oldest rest of
                 NONE    => SOME d
               | SOME d2 => if is_older(d, d2) then SOME d else SOME d2)

(* Pruebas *)
val test11a = oldest []
              (* NONE *)
val test11b = oldest [(2026,5,19)]
              (* SOME (2026,5,19) *)
val test11c = oldest [(2026,3,1),(2020,1,15),(2023,7,4)]
              (* SOME (2020,1,15) *)
val test11d = oldest [(2000,6,1),(2000,6,1)]
              (* SOME (2000,6,1) - fechas iguales *)


(* ============================================================ *)
(* PROBLEMAS DE DESAFÍO                                          *)
(* ============================================================ *)

(* ------------------------------------------------------------ *)
(* Auxiliar: remove_duplicates                                   *)
(* Elimina los enteros repetidos de una lista, conservando la    *)
(* primera aparición de cada elemento.                           *)
(* ------------------------------------------------------------ *)
fun remove_duplicates (months : int list) : int list =
    case months of
        []        => []
      | m :: rest =>
            let val clean = remove_duplicates rest
            in if List.exists (fn x => x = m) clean
               then clean
               else m :: clean
            end

(* ------------------------------------------------------------ *)
(* PROBLEMA 12 (Desafío): number_in_months_challenge             *)
(* Igual que number_in_months pero tolera meses repetidos en     *)
(* la lista de meses: los duplicados no tienen efecto extra.     *)
(* ------------------------------------------------------------ *)
fun number_in_months_challenge (dates  : (int * int * int) list,
                                 months : int list) : int =
    number_in_months(dates, remove_duplicates months)

(* ------------------------------------------------------------ *)
(* PROBLEMA 12 (Desafío): dates_in_months_challenge              *)
(* Igual que dates_in_months pero tolera meses repetidos.        *)
(* ------------------------------------------------------------ *)
fun dates_in_months_challenge (dates  : (int * int * int) list,
                                months : int list) : (int * int * int) list =
    dates_in_months(dates, remove_duplicates months)

(* Pruebas desafío 12 *)
val test12a = number_in_months_challenge([(2026,1,1),(2026,2,5),(2026,1,20)], [1,1,2])
              (* 3 - mismo resultado que sin repetidos *)
val test12b = dates_in_months_challenge([(2026,3,1),(2026,4,5)], [3,3,4])
              (* [(2026,3,1),(2026,4,5)] *)


(* ------------------------------------------------------------ *)
(* PROBLEMA 13 (Desafío): reasonable_date                        *)
(* Determina si una fecha es válida en el calendario de la era   *)
(* común, incluyendo el manejo correcto de años bisiestos.       *)
(* Año bisiesto: divisible por 400, o por 4 pero no por 100.     *)
(* ------------------------------------------------------------ *)
fun is_leap_year (year : int) : bool =
    (year mod 400 = 0) orelse
    (year mod 4   = 0 andalso year mod 100 <> 0)

fun days_in_month_val (year : int, month : int) : int =
    case month of
        1  => 31
      | 2  => if is_leap_year year then 29 else 28
      | 3  => 31
      | 4  => 30
      | 5  => 31
      | 6  => 30
      | 7  => 31
      | 8  => 31
      | 9  => 30
      | 10 => 31
      | 11 => 30
      | 12 => 31
      | _  => 0   (* mes inválido -> 0 días para que falle la validación *)

fun reasonable_date ((year, month, day) : int * int * int) : bool =
    year  > 0         andalso
    month >= 1        andalso month <= 12 andalso
    day   >= 1        andalso day <= days_in_month_val(year, month)

(* Pruebas desafío 13 *)
val test13a = reasonable_date(2026, 5, 19)   (* true  *)
val test13b = reasonable_date(2000, 2, 29)   (* true  - 2000 es bisiesto (div 400) *)
val test13c = reasonable_date(1900, 2, 29)   (* false - 1900 NO es bisiesto (div 100 pero no 400) *)
val test13d = reasonable_date(2024, 2, 29)   (* true  - 2024 es bisiesto (div 4, no div 100) *)
val test13e = reasonable_date(0,    1,  1)   (* false - año 0 no existe *)
val test13f = reasonable_date(2026, 13, 1)   (* false - mes 13 inválido *)
val test13g = reasonable_date(2026, 4, 31)   (* false - Abril solo tiene 30 días *)
val test13h = reasonable_date(2026,  0, 5)   (* false - mes 0 inválido *)

(* Extensión del ejercicio: conversión gregoriana entre fecha y día ordinal. *)
fun dia_del_anio (fecha as (anio, mes, dia)) =
    if not (reasonable_date fecha) then NONE
    else let
        fun sumar_anteriores 1 = 0
          | sumar_anteriores m =
                days_in_month_val(anio, m - 1) + sumar_anteriores(m - 1)
    in SOME (sumar_anteriores mes + dia) end

fun fecha_de_ordinal (anio, ordinal) =
    if anio < 1 orelse ordinal < 1 orelse
       ordinal > (if is_leap_year anio then 366 else 365) then NONE
    else let
        fun ubicar (mes, restante) =
            let val dias = days_in_month_val(anio, mes)
            in if restante <= dias then (anio, mes, restante)
               else ubicar(mes + 1, restante - dias)
            end
    in SOME (ubicar(1, ordinal)) end
