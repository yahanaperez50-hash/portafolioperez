<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, java.util.*" %>
<%
    // ====== VERIFICAR SESIÓN ======
    String usuario = (String) session.getAttribute("usuario");
    if (usuario == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // ====== OBTENER PARÁMETROS ======
    String fecha = request.getParameter("fecha");
    String carreraId = request.getParameter("carrera_id");
    String ciclo = request.getParameter("ciclo");
    String cursoId = request.getParameter("curso_id");
    
    // Si no hay fecha, usar la actual
    if (fecha == null || fecha.isEmpty()) {
        java.text.SimpleDateFormat sdf = new java.text.SimpleDateFormat("yyyy-MM-dd");
        fecha = sdf.format(new java.util.Date());
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>📋 Tomar Asistencia</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        /* ====== ESTILOS DEL PROYECTO ====== */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        :root {
            --primary: #f72585;
            --secondary: #b5179e;
            --accent: #7209b7;
            --dark: #0a0a1a;
            --light: #f8f0fc;
            --gradient: linear-gradient(135deg, #f72585, #7209b7);
            --shadow: 0 10px 30px rgba(247, 37, 133, 0.2);
        }

        body {
            font-family: 'Segoe UI', system-ui, -apple-system, sans-serif;
            background: var(--dark);
            color: var(--light);
            min-height: 100vh;
        }

        .stars {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            pointer-events: none;
            z-index: 0;
            background: radial-gradient(ellipse at bottom, #1b2735 0%, #090a0f 100%);
            overflow: hidden;
        }

        .stars::after {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-image: 
                radial-gradient(2px 2px at 20px 30px, #eee, transparent),
                radial-gradient(2px 2px at 40px 70px, rgba(255,255,255,0.8), transparent),
                radial-gradient(1px 1px at 90px 40px, #fff, transparent),
                radial-gradient(1px 1px at 130px 80px, rgba(255,255,255,0.6), transparent);
            background-size: 200px 100px;
            animation: twinkle 4s ease-in-out infinite alternate;
        }

        @keyframes twinkle {
            0% { opacity: 0.5; }
            100% { opacity: 1; }
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
            position: relative;
            z-index: 1;
        }

        /* ====== BARRA DE NAVEGACIÓN ====== */
        .navbar {
            background: rgba(255, 255, 255, 0.03);
            backdrop-filter: blur(20px);
            border-bottom: 1px solid rgba(247, 37, 133, 0.1);
            padding: 15px 0;
            margin-bottom: 30px;
            border-radius: 0 0 20px 20px;
        }

        .navbar .nav-content {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
        }

        .navbar .logo {
            font-size: 1.3rem;
            font-weight: 700;
            background: var(--gradient);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .navbar .logo i {
            margin-right: 10px;
            -webkit-text-fill-color: initial;
            color: var(--primary);
        }

        .navbar .user-info {
            display: flex;
            align-items: center;
            gap: 15px;
            color: #b8a0c8;
            font-size: 0.9rem;
        }

        .btn-cerrar-sesion {
            background: rgba(247, 37, 133, 0.1);
            color: #f8f0fc;
            border: 1px solid rgba(247, 37, 133, 0.2);
            padding: 8px 18px;
            border-radius: 20px;
            text-decoration: none;
            font-size: 0.85rem;
            transition: all 0.3s ease;
        }

        .btn-cerrar-sesion:hover {
            background: rgba(247, 37, 133, 0.2);
            border-color: var(--primary);
            transform: translateY(-2px);
        }

        /* ====== FILTROS ====== */
        .filtros {
            background: rgba(255, 255, 255, 0.03);
            backdrop-filter: blur(10px);
            border-radius: 16px;
            padding: 25px;
            border: 1px solid rgba(247, 37, 133, 0.1);
            margin-bottom: 25px;
        }

        .filtros .filtros-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 15px;
        }

        .filtros label {
            display: block;
            color: #d0b8e0;
            font-size: 0.85rem;
            font-weight: 500;
            margin-bottom: 5px;
        }

        .filtros input,
        .filtros select {
            width: 100%;
            padding: 10px 14px;
            background: rgba(255, 255, 255, 0.05);
            border: 1px solid rgba(247, 37, 133, 0.2);
            border-radius: 10px;
            color: #f8f0fc;
            font-size: 0.95rem;
            transition: all 0.3s ease;
        }

        .filtros input:focus,
        .filtros select:focus {
            outline: none;
            border-color: var(--primary);
            box-shadow: 0 0 20px rgba(247, 37, 133, 0.1);
        }

        .filtros select option {
            background: #1a1a2e;
            color: #f8f0fc;
        }

        .btn-filtrar {
            padding: 10px 25px;
            background: var(--gradient);
            color: white;
            border: none;
            border-radius: 25px;
            font-size: 0.95rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            margin-top: 5px;
        }

        .btn-filtrar:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 20px rgba(247, 37, 133, 0.3);
        }

        /* ====== TABLA ====== */
        .table-container {
            background: rgba(255, 255, 255, 0.03);
            backdrop-filter: blur(10px);
            border-radius: 16px;
            padding: 20px;
            border: 1px solid rgba(247, 37, 133, 0.1);
            overflow-x: auto;
        }

        .table-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 15px;
            flex-wrap: wrap;
            gap: 10px;
        }

        .table-header h2 {
            font-size: 1.2rem;
            color: #f8f0fc;
        }

        .table-header h2 i {
            color: var(--primary);
            margin-right: 8px;
        }

        .table-header .info-alumnos {
            color: #b8a0c8;
            font-size: 0.9rem;
        }

        .table-header .info-alumnos strong {
            color: var(--primary);
        }

        .table-container table {
            width: 100%;
            border-collapse: collapse;
            font-size: 0.9rem;
        }

        .table-container th {
            text-align: left;
            color: #b8a0c8;
            font-weight: 600;
            font-size: 0.8rem;
            text-transform: uppercase;
            letter-spacing: 1px;
            padding: 12px 10px;
            border-bottom: 2px solid rgba(247, 37, 133, 0.1);
            white-space: nowrap;
        }

        .table-container td {
            padding: 12px 10px;
            color: #d0b8e0;
            border-bottom: 1px solid rgba(247, 37, 133, 0.05);
            vertical-align: middle;
        }

        .table-container tr:hover td {
            background: rgba(247, 37, 133, 0.03);
        }

        /* ====== ESTADOS DE ASISTENCIA ====== */
        .estado-btn {
            padding: 5px 12px;
            border-radius: 15px;
            border: none;
            cursor: pointer;
            font-size: 0.75rem;
            font-weight: 600;
            transition: all 0.3s ease;
        }

        .estado-presente {
            background: rgba(46, 213, 115, 0.2);
            color: #2ed573;
            border: 1px solid rgba(46, 213, 115, 0.3);
        }

        .estado-ausente {
            background: rgba(255, 71, 87, 0.2);
            color: #ff4757;
            border: 1px solid rgba(255, 71, 87, 0.3);
        }

        .estado-tardanza {
            background: rgba(255, 165, 0, 0.2);
            color: #ffa502;
            border: 1px solid rgba(255, 165, 0, 0.3);
        }

        .estado-justificado {
            background: rgba(0, 150, 255, 0.2);
            color: #0096ff;
            border: 1px solid rgba(0, 150, 255, 0.3);
        }

        .estado-btn:hover {
            transform: scale(1.05);
        }

        .estado-btn.seleccionado {
            box-shadow: 0 0 20px rgba(247, 37, 133, 0.2);
        }

        .estado-buttons {
            display: flex;
            gap: 5px;
            flex-wrap: wrap;
        }

        .estado-buttons .estado-btn {
            font-size: 0.7rem;
            padding: 4px 10px;
        }

        /* ====== OBSERVACIÓN ====== */
        .input-obs {
            width: 100%;
            padding: 6px 10px;
            background: rgba(255, 255, 255, 0.05);
            border: 1px solid rgba(247, 37, 133, 0.1);
            border-radius: 8px;
            color: #f8f0fc;
            font-size: 0.85rem;
            transition: all 0.3s ease;
        }

        .input-obs:focus {
            outline: none;
            border-color: var(--primary);
            box-shadow: 0 0 20px rgba(247, 37, 133, 0.1);
        }

        /* ====== BOTONES DE ACCIÓN ====== */
        .acciones-container {
            display: flex;
            gap: 15px;
            margin-top: 20px;
            justify-content: flex-end;
            flex-wrap: wrap;
        }

        .btn-guardar-asistencia {
            padding: 12px 35px;
            background: var(--gradient);
            color: white;
            border: none;
            border-radius: 30px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 4px 15px rgba(247, 37, 133, 0.3);
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }

        .btn-guardar-asistencia:hover {
            transform: translateY(-3px);
            box-shadow: 0 6px 25px rgba(247, 37, 133, 0.5);
        }

        .btn-guardar-asistencia:disabled {
            opacity: 0.5;
            cursor: not-allowed;
            transform: none;
        }

        .btn-marcar-todos {
            padding: 10px 25px;
            background: rgba(247, 37, 133, 0.1);
            color: #f8f0fc;
            border: 1px solid rgba(247, 37, 133, 0.2);
            border-radius: 25px;
            font-size: 0.9rem;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .btn-marcar-todos:hover {
            background: rgba(247, 37, 133, 0.2);
            transform: translateY(-2px);
        }

        /* ====== MENSAJES ====== */
        .mensaje-exito {
            background: rgba(46, 213, 115, 0.1);
            border: 1px solid #2ed573;
            border-radius: 12px;
            padding: 12px;
            margin-bottom: 20px;
            color: #2ed573;
            text-align: center;
        }

        .mensaje-error {
            background: rgba(255, 71, 87, 0.1);
            border: 1px solid #ff4757;
            border-radius: 12px;
            padding: 12px;
            margin-bottom: 20px;
            color: #ff4757;
            text-align: center;
        }

        /* ====== FOOTER ====== */
        .footer {
            text-align: center;
            padding: 30px 0 20px;
            margin-top: 40px;
            border-top: 1px solid rgba(247, 37, 133, 0.1);
            color: #6a5a7a;
            font-size: 0.85rem;
        }

        .footer i {
            color: var(--primary);
        }

        /* ====== RESPONSIVE ====== */
        @media (max-width: 768px) {
            .navbar .nav-content {
                flex-direction: column;
                align-items: stretch;
                text-align: center;
            }

            .navbar .user-info {
                justify-content: center;
                flex-wrap: wrap;
            }

            .filtros .filtros-grid {
                grid-template-columns: 1fr;
            }

            .table-container th,
            .table-container td {
                font-size: 0.8rem;
                padding: 8px 6px;
            }

            .estado-buttons {
                flex-direction: column;
                gap: 3px;
            }

            .acciones-container {
                flex-direction: column;
                align-items: stretch;
            }

            .btn-guardar-asistencia,
            .btn-marcar-todos {
                justify-content: center;
            }

            .table-header {
                flex-direction: column;
                text-align: center;
            }
        }
    </style>
</head>
<body>

    <div class="stars"></div>

    <div class="container">
        <!-- ====== BARRA DE NAVEGACIÓN ====== -->
        <nav class="navbar">
            <div class="nav-content">
                <div class="logo">
                    <i class="fas fa-hat-wizard"></i> Sistema de Asistencia
                </div>
                <div class="user-info">
                    <i class="fas fa-user-circle" style="color: var(--primary); font-size: 1.2rem;"></i>
                    <span><%= usuario %></span>
                    <a href="logout.jsp" class="btn-cerrar-sesion">
                        <i class="fas fa-sign-out-alt"></i> Cerrar Sesión
                    </a>
                </div>
            </div>
        </nav>

        <!-- ====== FILTROS ====== -->
        <div class="filtros">
            <form method="GET" action="asistencia.jsp" id="formFiltros">
                <div class="filtros-grid">
                    <div>
                        <label>Fecha</label>
                        <input type="date" name="fecha" value="<%= fecha %>">
                    </div>
                    <div>
                        <label>Carrera</label>
                        <select name="carrera_id" id="carreraSelect">
                            <option value="">Todas</option>
                            <%
                                Connection connFiltros = null;
                                PreparedStatement psFiltros = null;
                                ResultSet rsFiltros = null;
                                try {
                                    Class.forName("com.mysql.cj.jdbc.Driver");
                                    connFiltros = DriverManager.getConnection(
                                        (System.getenv("MYSQLHOST") != null ? "jdbc:mysql://" + System.getenv("MYSQLHOST") + ":" + System.getenv("MYSQLPORT") + "/" + System.getenv("MYSQLDATABASE") + "?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true" : "jdbc:mysql://localhost:3307/portafolio_shirleypr?useSSL=false&serverTimezone=UTC"),
            (System.getenv("MYSQLUSER") != null ? System.getenv("MYSQLUSER") : "root"),
            (System.getenv("MYSQLPASSWORD") != null ? System.getenv("MYSQLPASSWORD") : "")
                                    );
                                    String sqlCarreras = "SELECT id, nombre FROM carreras WHERE activo = 1 ORDER BY nombre";
                                    psFiltros = connFiltros.prepareStatement(sqlCarreras);
                                    rsFiltros = psFiltros.executeQuery();
                                    while (rsFiltros.next()) {
                                        String selected = rsFiltros.getString("id").equals(carreraId) ? "selected" : "";
                            %>
                                        <option value="<%= rsFiltros.getString("id") %>" <%= selected %>>
                                            <%= rsFiltros.getString("nombre") %>
                                        </option>
                            <%
                                    }
                                } catch (Exception e) {
                                    e.printStackTrace();
                                } finally {
                                    if (rsFiltros != null) try { rsFiltros.close(); } catch (SQLException e) {}
                                    if (psFiltros != null) try { psFiltros.close(); } catch (SQLException e) {}
                                    if (connFiltros != null) try { connFiltros.close(); } catch (SQLException e) {}
                                }
                            %>
                        </select>
                    </div>
                    <div>
                        <label>Ciclo</label>
                        <select name="ciclo">
                            <option value="">Todos</option>
                            <option value="1° Ciclo" <%= "1° Ciclo".equals(ciclo) ? "selected" : "" %>>1° Ciclo</option>
                            <option value="2° Ciclo" <%= "2° Ciclo".equals(ciclo) ? "selected" : "" %>>2° Ciclo</option>
                            <option value="3° Ciclo" <%= "3° Ciclo".equals(ciclo) ? "selected" : "" %>>3° Ciclo</option>
                            <option value="4° Ciclo" <%= "4° Ciclo".equals(ciclo) ? "selected" : "" %>>4° Ciclo</option>
                            <option value="5° Ciclo" <%= "5° Ciclo".equals(ciclo) ? "selected" : "" %>>5° Ciclo</option>
                            <option value="6° Ciclo" <%= "6° Ciclo".equals(ciclo) ? "selected" : "" %>>6° Ciclo</option>
                        </select>
                    </div>
                    <div>
                        <label>Curso</label>
                        <select name="curso_id">
                            <option value="">Seleccionar</option>
                            <%
                                Connection connCursos = null;
                                PreparedStatement psCursos = null;
                                ResultSet rsCursos = null;
                                try {
                                    Class.forName("com.mysql.cj.jdbc.Driver");
                                    connCursos = DriverManager.getConnection(
                                        (System.getenv("MYSQLHOST") != null ? "jdbc:mysql://" + System.getenv("MYSQLHOST") + ":" + System.getenv("MYSQLPORT") + "/" + System.getenv("MYSQLDATABASE") + "?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true" : "jdbc:mysql://localhost:3307/portafolio_shirleypr?useSSL=false&serverTimezone=UTC"),
            (System.getenv("MYSQLUSER") != null ? System.getenv("MYSQLUSER") : "root"),
            (System.getenv("MYSQLPASSWORD") != null ? System.getenv("MYSQLPASSWORD") : "")
                                    );
                                    String sqlCursos = "SELECT id, codigo, nombre FROM cursos WHERE activo = 1 ORDER BY nombre";
                                    if (carreraId != null && !carreraId.isEmpty()) {
                                        sqlCursos = "SELECT id, codigo, nombre FROM cursos WHERE carrera_id = ? AND activo = 1 ORDER BY nombre";
                                        psCursos = connCursos.prepareStatement(sqlCursos);
                                        psCursos.setInt(1, Integer.parseInt(carreraId));
                                    } else {
                                        psCursos = connCursos.prepareStatement(sqlCursos);
                                    }
                                    rsCursos = psCursos.executeQuery();
                                    while (rsCursos.next()) {
                                        String selected = rsCursos.getString("id").equals(cursoId) ? "selected" : "";
                            %>
                                        <option value="<%= rsCursos.getString("id") %>" <%= selected %>>
                                            <%= rsCursos.getString("codigo") %> - <%= rsCursos.getString("nombre") %>
                                        </option>
                            <%
                                    }
                                } catch (Exception e) {
                                    e.printStackTrace();
                                } finally {
                                    if (rsCursos != null) try { rsCursos.close(); } catch (SQLException e) {}
                                    if (psCursos != null) try { psCursos.close(); } catch (SQLException e) {}
                                    if (connCursos != null) try { connCursos.close(); } catch (SQLException e) {}
                                }
                            %>
                        </select>
                    </div>
                </div>
                <div style="margin-top: 15px; display: flex; gap: 10px; flex-wrap: wrap;">
                    <button type="submit" class="btn-filtrar">
                        <i class="fas fa-search"></i> Filtrar
                    </button>
                </div>
            </form>
        </div>

        <!-- ====== MENSAJES ====== -->
        <%
            String exito = request.getParameter("exito");
            String error = request.getParameter("error");
            String mensajeExito = "";
            String mensajeError = "";
            
            if ("guardado".equals(exito)) mensajeExito = "✅ Asistencia guardada exitosamente.";
            if ("sinCurso".equals(error)) mensajeError = "❌ Seleccione un curso para tomar asistencia.";
            if ("bd".equals(error)) mensajeError = "❌ Error al conectar con la base de datos.";
        %>

        <% if (!mensajeExito.isEmpty()) { %>
            <div class="mensaje-exito"><%= mensajeExito %></div>
        <% } %>

        <% if (!mensajeError.isEmpty()) { %>
            <div class="mensaje-error"><%= mensajeError %></div>
        <% } %>

        <!-- ====== TABLA DE ASISTENCIA ====== -->
        <div class="table-container">
            <div class="table-header">
                <h2><i class="fas fa-clipboard-list"></i> Lista de Alumnos</h2>
                <div class="info-alumnos">
                    <strong id="contadorAlumnos">0</strong> alumnos
                </div>
            </div>

            <form method="POST" action="guardar-asistencia.jsp" id="formAsistencia">
                <input type="hidden" name="fecha" value="<%= fecha %>">
                <input type="hidden" name="curso_id" value="<%= cursoId %>">

                <table>
                    <thead>
                        <tr>
                            <th>#</th>
                            <th>DNI</th>
                            <th>Apellidos y Nombres</th>
                            <th>Estado</th>
                            <th>Observación</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            Connection conn = null;
                            PreparedStatement ps = null;
                            ResultSet rs = null;
                            int contador = 0;

                            try {
                                if (cursoId == null || cursoId.isEmpty()) {
                        %>
                                    <tr>
                                        <td colspan="5" style="text-align: center; color: #ffa502; padding: 30px;">
                                            <i class="fas fa-info-circle"></i> Seleccione un curso para tomar asistencia
                                        </td>
                                    </tr>
                        <%
                                } else {
                                    Class.forName("com.mysql.cj.jdbc.Driver");
                                    conn = DriverManager.getConnection(
                                        (System.getenv("MYSQLHOST") != null ? "jdbc:mysql://" + System.getenv("MYSQLHOST") + ":" + System.getenv("MYSQLPORT") + "/" + System.getenv("MYSQLDATABASE") + "?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true" : "jdbc:mysql://localhost:3307/portafolio_shirleypr?useSSL=false&serverTimezone=UTC"),
            (System.getenv("MYSQLUSER") != null ? System.getenv("MYSQLUSER") : "root"),
            (System.getenv("MYSQLPASSWORD") != null ? System.getenv("MYSQLPASSWORD") : "")
                                    );

                                    String sql = "SELECT e.id, e.dni, e.nombre_completo, e.apellidos, e.nombres, " +
                                                 "a.id as asistencia_id, a.estado, a.observacion " +
                                                 "FROM estudiantes e " +
                                                 "INNER JOIN matricula m ON e.id = m.estudiante_id " +
                                                 "LEFT JOIN asistencia a ON m.id = a.matricula_id AND a.fecha = ? " +
                                                 "WHERE m.curso_id = ? AND m.estado = 'activo' " +
                                                 "ORDER BY e.apellidos, e.nombres";

                                    ps = conn.prepareStatement(sql);
                                    ps.setString(1, fecha);
                                    ps.setInt(2, Integer.parseInt(cursoId));
                                    rs = ps.executeQuery();

                                    while (rs.next()) {
                                        contador++;
                                        String estado = rs.getString("estado");
                                        String observacion = rs.getString("observacion");
                                        String asistenciaId = rs.getString("asistencia_id");
                        %>
                                        <tr>
                                            <td><%= contador %></td>
                                            <td><%= rs.getString("dni") %></td>
                                            <td><%= rs.getString("nombre_completo") %></td>
                                            <td>
                                                <div class="estado-buttons">
                                                    <input type="hidden" name="estudiante_<%= rs.getInt("id") %>" value="<%= rs.getInt("id") %>">
                                                    <input type="hidden" name="asistencia_id_<%= rs.getInt("id") %>" value="<%= asistenciaId != null ? asistenciaId : "" %>">
                                                    
                                                    <button type="button" class="estado-btn estado-presente <%= "presente".equals(estado) ? "seleccionado" : "" %>" 
                                                            onclick="seleccionarEstado(this, '<%= rs.getInt("id") %>', 'presente')">
                                                        <i class="fas fa-check"></i> Presente
                                                    </button>
                                                    <button type="button" class="estado-btn estado-tardanza <%= "tardanza".equals(estado) ? "seleccionado" : "" %>" 
                                                            onclick="seleccionarEstado(this, '<%= rs.getInt("id") %>', 'tardanza')">
                                                        <i class="fas fa-clock"></i> Tardanza
                                                    </button>
                                                    <button type="button" class="estado-btn estado-justificado <%= "justificado".equals(estado) ? "seleccionado" : "" %>" 
                                                            onclick="seleccionarEstado(this, '<%= rs.getInt("id") %>', 'justificado')">
                                                        <i class="fas fa-file-alt"></i> Justificado
                                                    </button>
                                                    <button type="button" class="estado-btn estado-ausente <%= "ausente".equals(estado) || estado == null ? "seleccionado" : "" %>" 
                                                            onclick="seleccionarEstado(this, '<%= rs.getInt("id") %>', 'ausente')">
                                                        <i class="fas fa-times"></i> Ausente
                                                    </button>
                                                    <input type="hidden" name="estado_<%= rs.getInt("id") %>" id="estado_<%= rs.getInt("id") %>" 
                                                           value="<%= estado != null ? estado : "ausente" %>">
                                                </div>
                                            </td>
                                            <td>
                                                <input type="text" class="input-obs" name="observacion_<%= rs.getInt("id") %>" 
                                                       placeholder="Observación" value="<%= observacion != null ? observacion : "" %>">
                                            </td>
                                        </tr>
                        <%
                                    }
                                }
                            } catch (Exception e) {
                                System.err.println("❌ Error al cargar alumnos: " + e.getMessage());
                                e.printStackTrace();
                        %>
                                <tr>
                                    <td colspan="5" style="text-align: center; color: #ff4757; padding: 30px;">
                                        <i class="fas fa-exclamation-circle"></i> Error al cargar los datos: <%= e.getMessage() %>
                                    </td>
                                </tr>
                        <%
                            } finally {
                                if (rs != null) try { rs.close(); } catch (SQLException e) {}
                                if (ps != null) try { ps.close(); } catch (SQLException e) {}
                                if (conn != null) try { conn.close(); } catch (SQLException e) {}
                            }
                        %>
                    </tbody>
                </table>

                <div class="acciones-container">
                    <button type="button" class="btn-marcar-todos" onclick="marcarTodos('presente')">
                        <i class="fas fa-check-double"></i> Marcar todos Presente
                    </button>
                    <button type="button" class="btn-marcar-todos" onclick="marcarTodos('ausente')">
                        <i class="fas fa-times"></i> Marcar todos Ausente
                    </button>
                    <button type="submit" class="btn-guardar-asistencia" id="btnGuardar">
                        <i class="fas fa-save"></i> Guardar Asistencia
                    </button>
                </div>
            </form>
        </div>

        <!-- ====== FOOTER ====== -->
        <div class="footer">
            <p>
                📋 Tomar Asistencia - Sistema de Asistencia ✨<br>
                <i class="fas fa-heart"></i> IESTP "Andrés Avelino Cáceres Dorregaray" - Cajas
            </p>
        </div>
    </div>

    <!-- ====== SCRIPTS ====== -->
    <script>
        // ====== CONTADOR DE ALUMNOS ======
        function actualizarContador() {
            const filas = document.querySelectorAll('#formAsistencia tbody tr');
            let contador = 0;
            filas.forEach(fila => {
                if (fila.querySelector('td')) contador++;
            });
            document.getElementById('contadorAlumnos').textContent = contador;
        }
        actualizarContador();

        // ====== SELECCIONAR ESTADO ======
        function seleccionarEstado(btn, estudianteId, estado) {
            // Obtener el contenedor de botones
            const contenedor = btn.parentElement;
            
            // Remover clase "seleccionado" de todos los botones del grupo
            contenedor.querySelectorAll('.estado-btn').forEach(b => {
                b.classList.remove('seleccionado');
            });
            
            // Agregar clase "seleccionado" al botón clicado
            btn.classList.add('seleccionado');
            
            // Actualizar el campo oculto con el estado seleccionado
            document.getElementById('estado_' + estudianteId).value = estado;
            
            // Efecto visual de confirmación
            btn.style.transform = 'scale(0.9)';
            setTimeout(() => {
                btn.style.transform = 'scale(1)';
            }, 200);
        }

        // ====== MARCAR TODOS LOS ALUMNOS ======
        function marcarTodos(estado) {
            const buttons = document.querySelectorAll('.estado-buttons');
            buttons.forEach(contenedor => {
                // Buscar el botón correspondiente al estado
                let btn = null;
                contenedor.querySelectorAll('.estado-btn').forEach(b => {
                    // Detectar el botón según el estado
                    if (estado === 'presente' && b.classList.contains('estado-presente')) {
                        btn = b;
                    } else if (estado === 'ausente' && b.classList.contains('estado-ausente')) {
                        btn = b;
                    } else if (estado === 'tardanza' && b.classList.contains('estado-tardanza')) {
                        btn = b;
                    } else if (estado === 'justificado' && b.classList.contains('estado-justificado')) {
                        btn = b;
                    }
                });
                
                if (btn) {
                    btn.click();
                }
            });
            
            // Mostrar notificación
            const mensaje = estado.charAt(0).toUpperCase() + estado.slice(1);
            console.log('✅ Todos marcados como: ' + mensaje);
        }

        // ====== VALIDACIÓN DEL FORMULARIO ======
        document.getElementById('formAsistencia').addEventListener('submit', function(e) {
            const cursoId = document.querySelector('input[name="curso_id"]').value;
            if (!cursoId || cursoId === '') {
                alert('⚠️ Seleccione un curso antes de guardar la asistencia.');
                e.preventDefault();
                return false;
            }

            // Deshabilitar el botón para evitar doble envío
            const btnGuardar = document.getElementById('btnGuardar');
            btnGuardar.disabled = true;
            btnGuardar.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Guardando...';
            
            console.log('📋 Guardando asistencia...');
        });

        // ====== CARGAR CURSOS AL CAMBIAR CARRERA ======
        document.getElementById('carreraSelect').addEventListener('change', function() {
            const carreraId = this.value;
            const cursoSelect = document.querySelector('select[name="curso_id"]');
            
            // Limpiar cursos actuales
            cursoSelect.innerHTML = '<option value="">Cargando...</option>';
            
            // Hacer solicitud AJAX para cargar cursos
            fetch('cargar-cursos.jsp?carrera_id=' + carreraId)
                .then(response => response.text())
                .then(data => {
                    cursoSelect.innerHTML = data;
                })
                .catch(error => {
                    console.error('Error al cargar cursos:', error);
                    cursoSelect.innerHTML = '<option value="">Error al cargar</option>';
                });
        });

        console.log('📋 Módulo de Asistencia cargado correctamente');
        console.log('👤 Usuario: <%= usuario %>');
        console.log('📅 Fecha: <%= fecha %>');
    </script>
</body>
</html>
