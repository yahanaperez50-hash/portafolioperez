<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="conexion.jsp" %>

<%
    // Obtener datos del formulario
    String nombre = request.getParameter("nombre");
    String email = request.getParameter("email");
    String asunto = request.getParameter("asunto");
    String mensaje = request.getParameter("mensaje");

    if (nombre != null && email != null && mensaje != null) {
        try {
            String sql = "INSERT INTO mensajes (nombre, email, asunto, mensaje) VALUES (?, ?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, nombre);
            ps.setString(2, email);
            ps.setString(3, asunto);
            ps.setString(4, mensaje);

            int resultado = ps.executeUpdate();
            if (resultado > 0) {
                response.sendRedirect("index.jsp?mensaje=exito");
            } else {
                response.sendRedirect("index.jsp?mensaje=error");
            }
            ps.close();
        } catch (SQLException e) {
            System.err.println("Error al guardar mensaje: " + e.getMessage());
            response.sendRedirect("index.jsp?mensaje=error");
        } finally {
            if (conn != null) try { conn.close(); } catch (SQLException e) {}
        }
    } else {
        response.sendRedirect("index.jsp?mensaje=incompleto");
    }
%>