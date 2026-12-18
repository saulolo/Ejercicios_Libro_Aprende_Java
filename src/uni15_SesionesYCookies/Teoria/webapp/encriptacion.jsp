<%@ page import="java.security.MessageDigest" %>
<%@ page import="java.util.HexFormat" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, user-scalable=no, initial-scale=1.0, maximum-scale=1.0, minimum-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <title>Encriptación de Contraseñas</title>
</head>
<body>
<%-- === ENCRIPTACIÓN DE CONTRASEÑAS === --%>
<%-- La información con nombres de usuario y contraseñas se suele guardar en una base de datos. Al tratarse de información
sensible, es necesario tomar ciertas precauciones. Si alguien consiguiera acceder a esa base de datos, podría obtener
un listado con las claves y estaría comprometiendo la seguridad de la aplicación. Por ello, es imprescindible en la
práctica encriptar las contraseñas.
Lo que se guardará en la base de datos no será la contraseña sino un hash creado a partir de ella. Para una contraseña
determinada, el hash siempre será el mismo.

Veamos un ejemplo de generación de un hash a partir de una contraseña que a fin de cuentas es una cadena de caracteres. --%>

<h1>Encriptación de clave</h1>
<%
    // Crea una instancia de la clase MessageDigest para manejar los métodos de encriptación.
    MessageDigest md = MessageDigest.getInstance("MD5");
    // Actualiza la instancia con la cadena que queremos encriptar
    md.update("latarara".getBytes());

    String hash = HexFormat.of().formatHex(md.digest());

    // Muestra por pantalla el hash
    out.print("A la cadena 'latarara' le corresponde el hash: " + hash + "<br>");

    // Comprueba si la clave es correcta
    out.print(
            MessageDigest.isEqual(hash.getBytes(), "26056A29E1E3A2E813EE5575A774B9B0".getBytes())
    );
%>

</body>
</html>