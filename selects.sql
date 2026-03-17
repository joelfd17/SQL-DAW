#Para seleccionar la base de datos que quiero usar
Use ClubNautico;

#Selecciona todas las filas y columnas de embarcaciones

Select * from Embarcaciones;

#Otra opción es indicar explicitamente el nombre de la base de datos
select * from ClubNautico.Embarcaciones;

#Devuelve el campo matricula de todas las embarcaciones

select matricula from Embarcaciones;

#Devuelve las matriculas de las embarcaciones ordenadas ascendentemente y tipo descendentemente

select matricula from Embarcaciones order by matricula ASC, tipo DESC;

#Todas las matriculas de embarcaciones que NO son de tipo "Velero"

select matricula,tipo from Embarcaciones where tipo <> "Velero";

#Lo mismo que lo anterior ordenado por matriculas descendentemente

select matricula, tipo from Embarcaciones where tipo <> "Velero" order by matricula desc;

#Todas las matriculas de embarcaciones que son veleros del propietario con NIF 111111111X

select matricula,tipo,NIF_propietario
from embarcaciones
where tipo="Velero" AND NIF_propietario="X1234567A";

#Contamos embarcaciones de tipo velero

select count(*) from Embarcaciones
where tipo = "Velero"

