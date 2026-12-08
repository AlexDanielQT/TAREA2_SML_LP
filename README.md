# Fechas en Standard ML

Ejercicios de programación funcional sobre fechas representadas como tuplas `(año, mes, día)`. El archivo académico original compara fechas, filtra listas por mes, busca la fecha más antigua y valida años bisiestos. En la variante que acepta meses repetidos se cuenta cada mes una vez.

## Uso

Desde la raíz del clon, ejecuta `poly` y carga el archivo con `use "tarea02_fechas.sml";`. Prueba estas expresiones en el intérprete de Poly/ML.

```sml
dia_del_anio (2024, 2, 29);     (* SOME 60 *)
fecha_de_ordinal (2025, 60);    (* SOME (2025, 3, 1) *)
fecha_de_ordinal (1900, 366);   (* NONE *)
```

Las dos conversiones aplican el calendario gregoriano para años positivos. Devuelven `NONE` ante una fecha u ordinal inválido. El ejercicio original `what_month` emplea un año de 365 días y presupone un día entre 1 y 365.

## Verificación

Ejecuta `poly --script pruebas.sml`. La suite comprueba listas, meses repetidos, fronteras de febrero y ambas conversiones para cada una de las 146097 fechas entre 2000 y 2399. Este intervalo recorre un ciclo completo de años bisiestos.

Los ejercicios y sus ejemplos proceden de la práctica universitaria. Las conversiones ordinales y la suite se añadieron con asistencia de IA. La licencia original está en `LICENSE`.
