<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<%
    String carreraId = request.getParameter("carrera_id");
    
    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;
    
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(
            (System.getenv("MYSQLHOST") != null ? "jdbc:mysql://" + System.getenv("MYSQLHOST") + ":" + System.getenv("MYSQLPORT") + "/" + System.getenv("MYSQLDATABASE") + "?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true" : "jdbc:mysql://localhost:3307/portafolio_shirleypr?useSSL=false&serverTimezone=UTC"),
            (System.getenv("MYSQLUSER") != null ? System.getenv("MYSQLUSER") : "root"),
            (System.getenv("MYSQLPASSWORD") != null ? System.getenv("MYSQLPASSWORD") : "")
        );
        
        String sql = "SELECT id, codigo, nombre FROM cursos WHERE activo = 1";
        if (carreraId != null && !carreraId.isEmpty()) {
            sql += " AND carrera_id = ?";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, Integer.parseInt(carreraId));
        } else {
            ps = conn.prepareStatement(sql);
        }
        
        rs = ps.executeQuery();
        
        out.println("<option value=''>Seleccionar</option>");
        while (rs.next()) {
            out.println("<option value='" + rs.getString("id") + "'>" + 
                        rs.getString("codigo") + " - " + rs.getString("nombre") + "</option>");
        }
        
    } catch (Exception e) {
        e.printStackTrace();
        out.println("<option value=''>Error al cargar cursos</option>");
    } finally {
        if (rs != null) try { rs.close(); } catch (SQLException e) {}
        if (ps != null) try { ps.close(); } catch (SQLException e) {}
        if (conn != null) try { conn.close(); } catch (SQLException e) {}
    }
%>