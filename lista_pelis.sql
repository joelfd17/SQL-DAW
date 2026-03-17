CREATE PROCEDURE `Lista_pelis` ()
BEGIN
 DECLARE acabado INT DEFAULT FALSE;
 DECLARE titulo VARCHAR(255);

 #Declara el cursor y le ponemos nombre
 DECLARE peliculas CURSOR FOR SELECT title FROM film;
 DECLARE CONTINUE HANDLER FOR NOT FOUND SET acabado = TRUE;

#Abre el cursor
 OPEN peliculas;

 #bucle para recorrer el cursor
 WHILE NOT(acabado) DO
 FETCH peliculas INTO titulo;
 SELECT titulo AS MostrarTitulo;
END WHILE;

 CLOSE peliculas;
END