<%@ page import="java.sql.*" %>
<%
    // ====== 1. VERIFICAR QUE LLEGAN LOS DATOS ======
    String usuario = request.getParameter("usuario");
    String password = request.getParameter("password");
    
    System.out.println("? 1. Usuario recibido: " + usuario);
    System.out.println("? 2. Password recibido: " + password);
    
    // Si los datos no llegan, redirige con error
    if (usuario == null || password == null || usuario.isEmpty() || password.isEmpty()) {
        System.out.println("? Datos vac�os o nulos");
        response.sendRedirect("login.jsp?error=vacio");
        return;
    }

    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    try {
        // ====== 2. VERIFICAR LA CONEXI�N ======
        System.out.println("? 3. Intentando conectar a MySQL...");
        
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection((System.getenv("MYSQLHOST") != null ? "jdbc:mysql://" + System.getenv("MYSQLHOST") + ":" + System.getenv("MYSQLPORT") + "/" + System.getenv("MYSQLDATABASE") + "?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true" : "jdbc:mysql://localhost:3307/portafolio_shirleypr?useSSL=false&serverTimezone=UTC"),
            (System.getenv("MYSQLUSER") != null ? System.getenv("MYSQLUSER") : "root"),
            (System.getenv("MYSQLPASSWORD") != null ? System.getenv("MYSQLPASSWORD") : ""));
        
        System.out.println("? 4. Conexi�n exitosa");

        // ====== 3. VERIFICAR LA CONSULTA ======
        String sql = "SELECT * FROM usuarios WHERE username = ? AND password = ?";
        ps = conn.prepareStatement(sql);
        ps.setString(1, usuario);
        ps.setString(2, password);
        
        System.out.println("? 5. Ejecutando consulta: " + sql);
        System.out.println("?    Usuario: " + usuario);
        System.out.println("?    Password: " + password);

        rs = ps.executeQuery();

        // ====== 4. VERIFICAR EL RESULTADO ======
        if (rs.next()) {
            System.out.println("? 6. Usuario encontrado: " + usuario);
            System.out.println("?    Rol: " + rs.getString("rol"));
            
            session.setAttribute("usuario", usuario);
            session.setAttribute("rol", rs.getString("rol"));
            
            System.out.println("? 7. Sesi�n guardada, redirigiendo a dashboard.jsp");
            response.sendRedirect("dashboard.jsp");
        } else {
            System.out.println("? 6. Usuario NO encontrado");
            System.out.println("?    Verifica que el usuario exista en la tabla");
            response.sendRedirect("login.jsp?error=credenciales");
        }
    } catch (ClassNotFoundException e) {
        System.err.println("? Error: Driver MySQL no encontrado");
        System.err.println("   " + e.getMessage());
        e.printStackTrace();
        response.sendRedirect("login.jsp?error=driver");
    } catch (SQLException e) {
        System.err.println("? Error de SQL: " + e.getMessage());
        System.err.println("   C�digo de error: " + e.getErrorCode());
        System.err.println("   Estado SQL: " + e.getSQLState());
        e.printStackTrace();
        response.sendRedirect("login.jsp?error=bd");
    } catch (Exception e) {
        System.err.println("? Error inesperado: " + e.getMessage());
        e.printStackTrace();
        response.sendRedirect("login.jsp?error=servidor");
    } finally {
        if (rs != null) try { rs.close(); } catch (SQLException e) {}
        if (ps != null) try { ps.close(); } catch (SQLException e) {}
        if (conn != null) try { conn.close(); } catch (SQLException e) {}
    }
%>