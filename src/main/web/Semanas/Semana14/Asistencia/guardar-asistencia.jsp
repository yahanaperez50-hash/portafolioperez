<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, java.util.*" %>
<%
    // ====== VERIFICAR SESIÓN ======
    String usuario = (String) session.getAttribute("usuario");
    if (usuario == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // ====== RECIBIR DATOS ======
    String fecha = request.getParameter("fecha");
    String cursoId = request.getParameter("curso_id");

    if (cursoId == null || cursoId.isEmpty()) {
        response.sendRedirect("asistencia.jsp?error=sinCurso");
        return;
    }

    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;
    int registrosGuardados = 0;
    int registrosActualizados = 0;

    try {
        // ====== CONEXIÓN ======
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(
            (System.getenv("MYSQLHOST") != null ? "jdbc:mysql://" + System.getenv("MYSQLHOST") + ":" + System.getenv("MYSQLPORT") + "/" + System.getenv("MYSQLDATABASE") + "?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true" : "jdbc:mysql://localhost:3307/portafolio_shirleypr?useSSL=false&serverTimezone=UTC"),
            (System.getenv("MYSQLUSER") != null ? System.getenv("MYSQLUSER") : "root"),
            (System.getenv("MYSQLPASSWORD") != null ? System.getenv("MYSQLPASSWORD") : "")
        );

        // ====== OBTENER TODOS LOS PARÁMETROS ======
        Enumeration<String> parameterNames = request.getParameterNames();
        Map<String, String> estados = new HashMap<>();
        Map<String, String> observaciones = new HashMap<>();
        Map<String, String> asistenciaIds = new HashMap<>();

        while (parameterNames.hasMoreElements()) {
            String paramName = parameterNames.nextElement();
            String paramValue = request.getParameter(paramName);

            if (paramName.startsWith("estado_")) {
                String estudianteId = paramName.substring(7);
                estados.put(estudianteId, paramValue);
            } else if (paramName.startsWith("observacion_")) {
                String estudianteId = paramName.substring(12);
                observaciones.put(estudianteId, paramValue);
            } else if (paramName.startsWith("asistencia_id_")) {
                String estudianteId = paramName.substring(14);
                asistenciaIds.put(estudianteId, paramValue);
            }
        }

        // ====== GUARDAR ASISTENCIA ======
        for (Map.Entry<String, String> entry : estados.entrySet()) {
            String estudianteId = entry.getKey();
            String estado = entry.getValue();
            String observacion = observaciones.getOrDefault(estudianteId, "");
            String asistenciaId = asistenciaIds.getOrDefault(estudianteId, "");

            // Obtener matricula_id
            String sqlMatricula = "SELECT id FROM matricula WHERE estudiante_id = ? AND curso_id = ? AND estado = 'activo'";
            ps = conn.prepareStatement(sqlMatricula);
            ps.setInt(1, Integer.parseInt(estudianteId));
            ps.setInt(2, Integer.parseInt(cursoId));
            rs = ps.executeQuery();

            if (rs.next()) {
                int matriculaId = rs.getInt("id");
                rs.close();
                ps.close();

                if (asistenciaId != null && !asistenciaId.isEmpty()) {
                    // Actualizar asistencia existente
                    String sqlUpdate = "UPDATE asistencia SET estado = ?, observacion = ? WHERE id = ?";
                    ps = conn.prepareStatement(sqlUpdate);
                    ps.setString(1, estado);
                    ps.setString(2, observacion);
                    ps.setInt(3, Integer.parseInt(asistenciaId));
                    ps.executeUpdate();
                    registrosActualizados++;
                } else {
                    // Insertar nueva asistencia
                    String sqlInsert = "INSERT INTO asistencia (matricula_id, fecha, estado, observacion) VALUES (?, ?, ?, ?)";
                    ps = conn.prepareStatement(sqlInsert);
                    ps.setInt(1, matriculaId);
                    ps.setString(2, fecha);
                    ps.setString(3, estado);
                    ps.setString(4, observacion);
                    ps.executeUpdate();
                    registrosGuardados++;
                }
            }
            if (rs != null) try { rs.close(); } catch (SQLException e) {}
            if (ps != null) try { ps.close(); } catch (SQLException e) {}
        }

        System.out.println("✅ Asistencia guardada: " + registrosGuardados + " nuevos, " + registrosActualizados + " actualizados");
        response.sendRedirect("asistencia.jsp?fecha=" + fecha + "&curso_id=" + cursoId + "&exito=guardado");

    } catch (Exception e) {
        System.err.println("❌ Error al guardar asistencia: " + e.getMessage());
        e.printStackTrace();
        response.sendRedirect("asistencia.jsp?fecha=" + fecha + "&curso_id=" + cursoId + "&error=bd");
    } finally {
        if (rs != null) try { rs.close(); } catch (SQLException e) {}
        if (ps != null) try { ps.close(); } catch (SQLException e) {}
        if (conn != null) try { conn.close(); } catch (SQLException e) {}
    }
%>