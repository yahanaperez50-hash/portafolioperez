<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>

<%
    // Configuración de conexión a la base de datos
    // Usa variables de entorno de Railway si existen; si no, usa valores locales
    String url = (System.getenv("MYSQLHOST") != null)
            ? "jdbc:mysql://" + System.getenv("MYSQLHOST") + ":" + System.getenv("MYSQLPORT") + "/" + System.getenv("MYSQLDATABASE") + "?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true"
            : "jdbc:mysql://localhost:3307/portafolio_shirleypr?useSSL=false&serverTimezone=UTC";
    String usuario = (System.getenv("MYSQLUSER") != null) ? System.getenv("MYSQLUSER") : "root";
    String password = (System.getenv("MYSQLPASSWORD") != null) ? System.getenv("MYSQLPASSWORD") : "";
    Connection conn = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(url, usuario, password);
    } catch (ClassNotFoundException e) {
        System.err.println("Error al cargar el driver: " + e.getMessage());
    } catch (SQLException e) {
        System.err.println("Error de conexión a la base de datos: " + e.getMessage());
    }
%>

