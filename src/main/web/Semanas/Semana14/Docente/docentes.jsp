<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<%
    // ====== VERIFICAR SESIÓN ======
    String usuario = (String) session.getAttribute("usuario");
    if (usuario == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>👨‍🏫 Gestión de Docentes</title>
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

        /* ====== TÍTULO ====== */
        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
            flex-wrap: wrap;
            gap: 15px;
        }

        .page-header h1 {
            font-size: 1.8rem;
            background: var(--gradient);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .page-header h1 i {
            -webkit-text-fill-color: initial;
            color: var(--primary);
            margin-right: 10px;
        }

        .btn-agregar {
            background: var(--gradient);
            color: white;
            padding: 10px 20px;
            border-radius: 25px;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s ease;
            border: none;
            cursor: pointer;
            font-size: 0.9rem;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }

        .btn-agregar:hover {
            transform: scale(1.05);
            box-shadow: 0 5px 20px rgba(247, 37, 133, 0.3);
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

        /* ====== TABLA ====== */
        .table-container {
            background: rgba(255, 255, 255, 0.03);
            backdrop-filter: blur(10px);
            border-radius: 16px;
            padding: 20px;
            border: 1px solid rgba(247, 37, 133, 0.1);
            overflow-x: auto;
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

        .table-container .acciones {
            display: flex;
            gap: 8px;
        }

        .btn-accion {
            padding: 5px 12px;
            border-radius: 15px;
            text-decoration: none;
            font-size: 0.75rem;
            font-weight: 600;
            transition: all 0.3s ease;
            border: none;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            gap: 5px;
        }

        .btn-editar {
            background: rgba(255, 165, 0, 0.15);
            color: #ffa502;
            border: 1px solid rgba(255, 165, 0, 0.2);
        }

        .btn-editar:hover {
            background: rgba(255, 165, 0, 0.25);
            transform: scale(1.05);
        }

        .btn-eliminar {
            background: rgba(255, 71, 87, 0.15);
            color: #ff4757;
            border: 1px solid rgba(255, 71, 87, 0.2);
        }

        .btn-eliminar:hover {
            background: rgba(255, 71, 87, 0.25);
            transform: scale(1.05);
        }

        /* ====== CONTADOR ====== */
        .contador {
            color: #b8a0c8;
            font-size: 0.85rem;
            margin-top: 15px;
            text-align: right;
        }

        .contador strong {
            color: var(--primary);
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

            .page-header {
                flex-direction: column;
                align-items: stretch;
                text-align: center;
            }

            .table-container th,
            .table-container td {
                font-size: 0.8rem;
                padding: 8px 6px;
            }

            .table-container .acciones {
                flex-direction: column;
                gap: 4px;
            }

            .btn-accion {
                text-align: center;
                justify-content: center;
            }
        }

        @media (max-width: 480px) {
            .table-container th,
            .table-container td {
                font-size: 0.7rem;
                padding: 6px 4px;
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

        <!-- ====== TÍTULO ====== -->
        <div class="page-header">
            <h1><i class="fas fa-chalkboard-teacher"></i> Gestión de Docentes</h1>
            <a href="nuevo-docente.jsp" class="btn-agregar">
                <i class="fas fa-plus"></i> Nuevo Docente
            </a>
            <a href="../dashboard.jsp" class="btn-agregar">
                Inicio
            </a>
        </div>

        <!-- ====== MENSAJES ====== -->
        <%
            String exito = request.getParameter("exito");
            String error = request.getParameter("error");
            String mensajeExito = "";
            String mensajeError = "";

            if ("guardado".equals(exito)) mensajeExito = "✅ Docente guardado exitosamente.";
            else if ("actualizado".equals(exito)) mensajeExito = "✅ Docente actualizado exitosamente.";
            else if ("eliminado".equals(exito)) mensajeExito = "✅ Docente eliminado exitosamente.";
            
            if ("sinid".equals(error)) mensajeError = "❌ ID de docente no especificado.";
            else if ("noencontrado".equals(error)) mensajeError = "❌ Docente no encontrado.";
            else if ("noeliminado".equals(error)) mensajeError = "❌ No se pudo eliminar el docente.";
            else if ("bd".equals(error)) mensajeError = "❌ Error al conectar con la base de datos.";
        %>

        <% if (!mensajeExito.isEmpty()) { %>
            <div class="mensaje-exito"><%= mensajeExito %></div>
        <% } %>

        <% if (!mensajeError.isEmpty()) { %>
            <div class="mensaje-error"><%= mensajeError %></div>
        <% } %>

        <!-- ====== TABLA DE DOCENTES ====== -->
        <div class="table-container">
            <table>
                <thead>
                    <tr>
                        <th>#</th>
                        <th>Código</th>
                        <th>DNI</th>
                        <th>Docente</th>
                        <th>Especialidad</th>
                        <th>Email</th>
                        <th>Teléfono</th>
                        <th>Acciones</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        Connection conn = null;
                        PreparedStatement ps = null;
                        ResultSet rs = null;
                        int contador = 0;

                        try {
                            Class.forName("com.mysql.cj.jdbc.Driver");
                            conn = DriverManager.getConnection(
                                (System.getenv("MYSQLHOST") != null ? "jdbc:mysql://" + System.getenv("MYSQLHOST") + ":" + System.getenv("MYSQLPORT") + "/" + System.getenv("MYSQLDATABASE") + "?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true" : "jdbc:mysql://localhost:3307/portafolio_shirleypr?useSSL=false&serverTimezone=UTC"),
            (System.getenv("MYSQLUSER") != null ? System.getenv("MYSQLUSER") : "root"),
            (System.getenv("MYSQLPASSWORD") != null ? System.getenv("MYSQLPASSWORD") : "")
                            );

                            String sql = "SELECT * FROM docentes ORDER BY id ASC";
                            ps = conn.prepareStatement(sql);
                            rs = ps.executeQuery();

                            while (rs.next()) {
                                contador++;
                    %>
                                <tr>
                                    <td><%= contador %></td>
                                    <td><%= rs.getString("codigo") %></td>
                                    <td><%= rs.getString("dni") %></td>
                                    <td><%= rs.getString("nombre_completo") %></td>
                                    <td><%= rs.getString("especialidad") %></td>
                                    <td><%= rs.getString("email") %></td>
                                    <td><%= rs.getString("telefono") %></td>
                                    <td>
                                        <div class="acciones">
                                            <!-- Botón Editar -->
                                            <a href="editar-docente.jsp?id=<%= rs.getInt("id") %>" class="btn-accion btn-editar">
                                                <i class="fas fa-edit"></i> 
                                            </a>
                                            <!-- Botón Eliminar -->
                                            <a href="eliminar-docente.jsp?id=<%= rs.getInt("id") %>" 
                                               class="btn-accion btn-eliminar"
                                               onclick="return confirm('¿Estás seguro de eliminar a <%= rs.getString("nombre_completo") %>?')">
                                                <i class="fas fa-trash"></i> 
                                            </a>
                                        </div>
                                    </td>
                                </tr>
                    <%
                            }
                        } catch (Exception e) {
                            System.err.println("❌ Error al cargar docentes: " + e.getMessage());
                            e.printStackTrace();
                    %>
                            <tr>
                                <td colspan="8" style="text-align: center; color: #ff4757; padding: 30px;">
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
            <div class="contador">
                <strong><%= contador %></strong> docentes registrados
            </div>
        </div>

        <!-- ====== FOOTER ====== -->
        <div class="footer">
            <p>
                ✨ Gestión de Docentes - Sistema de Asistencia ✨<br>
                <i class="fas fa-heart"></i> IESTP "Andrés Avelino Cáceres Dorregaray" - Cajas
            </p>
        </div>
    </div>

    <script>
        console.log('👨‍🏫 Gestión de Docentes cargada correctamente');
        console.log('👤 Usuario: <%= usuario %>');
    </script>
</body>
</html>