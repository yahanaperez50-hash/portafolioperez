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
    String especialidad = request.getParameter("especialidad");
    String direccion = request.getParameter("direccion");
    String fechaContratacion = request.getParameter("fecha_contratacion");

    // Validar campos obligatorios
    if (codigo == null || dni == null || nombres == null || apellidos == null || 
        email == null || especialidad == null ||
        codigo.isEmpty() || dni.isEmpty() || nombres.isEmpty() || apellidos.isEmpty() || 
        email.isEmpty() || especialidad.isEmpty()) {
        response.sendRedirect("nuevo-docente.jsp?error=campos");
        return;
    }

    // Validar DNI (8 dígitos)
    if (dni.length() != 8 || !dni.matches("\\d+")) {
        response.sendRedirect("nuevo-docente.jsp?error=dni");
        return;
    }

    String nombreCompleto = apellidos + ", " + nombres;

    Connection conn = null;
    PreparedStatement ps = null;

    try {
        // ====== CONEXIÓN ======
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(
            (System.getenv("MYSQLHOST") != null ? "jdbc:mysql://" + System.getenv("MYSQLHOST") + ":" + System.getenv("MYSQLPORT") + "/" + System.getenv("MYSQLDATABASE") + "?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true" : "jdbc:mysql://localhost:3307/portafolio_shirleypr?useSSL=false&serverTimezone=UTC"),
            (System.getenv("MYSQLUSER") != null ? System.getenv("MYSQLUSER") : "root"),
            (System.getenv("MYSQLPASSWORD") != null ? System.getenv("MYSQLPASSWORD") : "")
        );

        // ====== INSERTAR ======
        String sql = "INSERT INTO docentes (codigo, dni, nombre_completo, apellidos, nombres, email, telefono, especialidad, direccion, fecha_contratacion) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        ps = conn.prepareStatement(sql);
        ps.setString(1, codigo);
        ps.setString(2, dni);
        ps.setString(3, nombreCompleto);
        ps.setString(4, apellidos);
        ps.setString(5, nombres);
        ps.setString(6, email);
        ps.setString(7, telefono);
        ps.setString(8, especialidad);
        ps.setString(9, direccion);
        ps.setString(10, fechaContratacion);

        int resultado = ps.executeUpdate();

        if (resultado > 0) {
            System.out.println("✅ Docente guardado: " + nombreCompleto + " (Código: " + codigo + ")");
            response.sendRedirect("docentes.jsp?exito=guardado");
        } else {
            response.sendRedirect("nuevo-docente.jsp?error=guardar");
        }

    } catch (SQLException e) {
        if (e.getErrorCode() == 1062) {
            System.err.println("❌ Error: Código o DNI duplicado");
            response.sendRedirect("nuevo-docente.jsp?error=duplicado");
        } else {
            System.err.println("❌ Error de SQL: " + e.getMessage());
            e.printStackTrace();
            response.sendRedirect("nuevo-docente.jsp?error=bd");
        }
    } catch (Exception e) {
        System.err.println("❌ Error inesperado: " + e.getMessage());
        e.printStackTrace();
        response.sendRedirect("nuevo-docente.jsp?error=servidor");
    } finally {
        if (ps != null) try { ps.close(); } catch (SQLException e) {}
        if (conn != null) try { conn.close(); } catch (SQLException e) {}
    }
%>