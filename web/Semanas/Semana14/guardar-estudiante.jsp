<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<%
    // ====== VERIFICAR SESIÓN ======
    String usuario = (String) session.getAttribute("usuario");
    if (usuario == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // ====== RECIBIR DATOS ======
    String codigo = request.getParameter("codigo");
    String dni = request.getParameter("dni");
    String nombres = request.getParameter("nombres");
    String apellidos = request.getParameter("apellidos");
    String email = request.getParameter("email");
    String telefono = request.getParameter("telefono");
    String carrera = request.getParameter("carrera");
    String ciclo = request.getParameter("ciclo");

    // Validar que los campos obligatorios no estén vacíos
    if (codigo == null || dni == null || nombres == null || apellidos == null || 
        email == null || carrera == null || ciclo == null ||
        codigo.isEmpty() || dni.isEmpty() || nombres.isEmpty() || apellidos.isEmpty() || 
        email.isEmpty() || carrera.isEmpty() || ciclo.isEmpty()) {
        response.sendRedirect("nuevo-estudiante.jsp?error=campos");
        return;
    }

    Connection conn = null;
    PreparedStatement ps = null;

    try {
        // ====== CONEXIÓN A LA BASE DE DATOS ======
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(
            (System.getenv("MYSQLHOST") != null ? "jdbc:mysql://" + System.getenv("MYSQLHOST") + ":" + System.getenv("MYSQLPORT") + "/" + System.getenv("MYSQLDATABASE") + "?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true" : "jdbc:mysql://localhost:3307/portafolio_shirleypr?useSSL=false&serverTimezone=UTC"),
            (System.getenv("MYSQLUSER") != null ? System.getenv("MYSQLUSER") : "root"),
            (System.getenv("MYSQLPASSWORD") != null ? System.getenv("MYSQLPASSWORD") : "")
        );

        // ====== CONSTRUIR nombre_completo ======
        String nombreCompleto = apellidos + ", " + nombres;

        // ====== INSERTAR ALUMNO ======
        String sql = "INSERT INTO estudiantes (codigo, dni, nombre_completo, apellidos, nombres, email, telefono, carrera, ciclo) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
        ps = conn.prepareStatement(sql);
        ps.setString(1, codigo);
        ps.setString(2, dni);
        ps.setString(3, nombreCompleto);
        ps.setString(4, apellidos);
        ps.setString(5, nombres);
        ps.setString(6, email);
        ps.setString(7, telefono);
        ps.setString(8, carrera);
        ps.setString(9, ciclo);

        int resultado = ps.executeUpdate();

        if (resultado > 0) {
            System.out.println("✅ Estudiante guardado: " + nombreCompleto);
            response.sendRedirect("estudiantes.jsp?exito=guardado");
        } else {
            response.sendRedirect("nuevo-estudiante.jsp?error=guardar");
        }

    } catch (SQLException e) {
        if (e.getErrorCode() == 1062) {
            // Código duplicado
            System.err.println("❌ Error: Código o DNI duplicado");
            response.sendRedirect("nuevo-estudiante.jsp?error=duplicado");
        } else {
            System.err.println("❌ Error de SQL: " + e.getMessage());
            e.printStackTrace();
            response.sendRedirect("nuevo-estudiante.jsp?error=bd");
        }
    } catch (Exception e) {
        System.err.println("❌ Error inesperado: " + e.getMessage());
        e.printStackTrace();
        response.sendRedirect("nuevo-estudiante.jsp?error=servidor");
    } finally {
        if (ps != null) try { ps.close(); } catch (SQLException e) {}
        if (conn != null) try { conn.close(); } catch (SQLException e) {}
    }
%>