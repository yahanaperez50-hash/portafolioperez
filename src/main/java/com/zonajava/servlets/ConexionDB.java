package com.zonajava.servlets;

import java.sql.Connection;
import java.sql.DriverManager;

public class ConexionDB {
    public static Connection getConnection() throws Exception {
        String host = System.getenv("MYSQLHOST");
        String port = System.getenv("MYSQLPORT");
        String db   = System.getenv("MYSQLDATABASE");
        String user = System.getenv("MYSQLUSER");
        String pass = System.getenv("MYSQLPASSWORD");

        Class.forName("com.mysql.cj.jdbc.Driver");

        if (host != null) {
            // Producción en Railway
            String url = "jdbc:mysql://" + host + ":" + port + "/" + db
                    + "?useUnicode=true&characterEncoding=UTF-8";
            return DriverManager.getConnection(url, user, pass);
        } else {
            // Desarrollo local
            return DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/portafolio_jjk?useUnicode=true&characterEncoding=UTF-8",
                "root", "");
        }
    }
}