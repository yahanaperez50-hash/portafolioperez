<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<%
    // ====== VERIFICAR SESIÓN ======
    String usuario = (String) session.getAttribute("usuario");
    if (usuario == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // ====== OBTENER ID ======
    String idParam = request.getParameter("id");
    if (idParam == null || idParam.isEmpty()) {
        response.sendRedirect("estudiantes.jsp?error=sinid");
        return;
    }

    int id = Integer.parseInt(idParam);
    
    Connection conn = null;
    PreparedStatement ps = null;
    String nombreAlumno = "";

    try {
        // ====== CONEXIÓN ======
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(
            (System.getenv("MYSQLHOST") != null ? "jdbc:mysql://" + System.getenv("MYSQLHOST") + ":" + System.getenv("MYSQLPORT") + "/" + System.getenv("MYSQLDATABASE") + "?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true" : "jdbc:mysql://localhost:3307/portafolio_shirleypr?useSSL=false&serverTimezone=UTC"),
            (System.getenv("MYSQLUSER") != null ? System.getenv("MYSQLUSER") : "root"),
            (System.getenv("MYSQLPASSWORD") != null ? System.getenv("MYSQLPASSWORD") : "")
        );

        // ====== OBTENER NOMBRE PARA LOG ======
        String selectSql = "SELECT nombre_completo FROM estudiantes WHERE id = ?";
        ps = conn.prepareStatement(selectSql);
        ps.setInt(1, id);
        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            nombreAlumno = rs.getString("nombre_completo");
        }
        rs.close();
        ps.close();

        // ====== ELIMINAR ======
        String deleteSql = "DELETE FROM estudiantes WHERE id = ?";
        ps = conn.prepareStatement(deleteSql);
        ps.setInt(1, id);
        int resultado = ps.executeUpdate();

        if (resultado > 0) {
            System.out.println("🗑️ Alumno eliminado: " + nombreAlumno + " (ID: " + id + ")");
            response.sendRedirect("estudiantes.jsp?exito=eliminado");
        } else {
            response.sendRedirect("estudiantes.jsp?error=noeliminado");
        }

    } catch (Exception e) {
        System.err.println("❌ Error al eliminar alumno: " + e.getMessage());
        e.printStackTrace();
        response.sendRedirect("estudiantes.jsp?error=bd");
    } finally {
        if (ps != null) try { ps.close(); } catch (SQLException e) {}
        if (conn != null) try { conn.close(); } catch (SQLException e) {}
    }
%>