<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<%
    // ====== VERIFICAR SESIÓN ======
    String usuario = (String) session.getAttribute("usuario");
    if (usuario == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // ====== OBTENER ID DEL ALUMNO ======
    String idParam = request.getParameter("id");
    if (idParam == null || idParam.isEmpty()) {
        response.sendRedirect("estudiantes.jsp?error=sinid");
        return;
    }

    int id = Integer.parseInt(idParam);
    
    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;
    
    String codigo = "", dni = "", nombreCompleto = "", apellidos = "", nombres = "";
    String email = "", telefono = "", carrera = "", ciclo = "";
    
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(
            (System.getenv("MYSQLHOST") != null ? "jdbc:mysql://" + System.getenv("MYSQLHOST") + ":" + System.getenv("MYSQLPORT") + "/" + System.getenv("MYSQLDATABASE") + "?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true" : "jdbc:mysql://localhost:3307/portafolio_shirleypr?useSSL=false&serverTimezone=UTC"),
            (System.getenv("MYSQLUSER") != null ? System.getenv("MYSQLUSER") : "root"),
            (System.getenv("MYSQLPASSWORD") != null ? System.getenv("MYSQLPASSWORD") : "")
        );
        
        String sql = "SELECT * FROM estudiantes WHERE id = ?";
        ps = conn.prepareStatement(sql);
        ps.setInt(1, id);
        rs = ps.executeQuery();
        
        if (rs.next()) {
            codigo = rs.getString("codigo");
            dni = rs.getString("dni");
            nombreCompleto = rs.getString("nombre_completo");
            apellidos = rs.getString("apellidos");
            nombres = rs.getString("nombres");
            email = rs.getString("email");
            telefono = rs.getString("telefono") != null ? rs.getString("telefono") : "";
            carrera = rs.getString("carrera");
            ciclo = rs.getString("ciclo");
        } else {
            response.sendRedirect("alumnos.jsp?error=noencontrado");
            return;
        }
    } catch (Exception e) {
        System.err.println("❌ Error al cargar alumno: " + e.getMessage());
        e.printStackTrace();
        response.sendRedirect("estudiantes.jsp?error=bd");
        return;
    } finally {
        if (rs != null) try { rs.close(); } catch (SQLException e) {}
        if (ps != null) try { ps.close(); } catch (SQLException e) {}
        if (conn != null) try { conn.close(); } catch (SQLException e) {}
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>✏️ Editar Alumno</title>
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
            max-width: 700px;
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

        /* ====== FORMULARIO ====== */
        .form-container {
            background: rgba(255, 255, 255, 0.03);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 35px;
            border: 1px solid rgba(247, 37, 133, 0.1);
        }

        .form-container h1 {
            font-size: 1.8rem;
            margin-bottom: 25px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .form-container h1 i {
            color: var(--primary);
        }

        .form-container h1 span {
            background: var(--gradient);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            color: #d0b8e0;
            font-size: 0.9rem;
            font-weight: 500;
            margin-bottom: 6px;
        }

        .form-group label .requerido {
            color: #ff4757;
            margin-left: 3px;
        }

        .form-group input,
        .form-group select {
            width: 100%;
            padding: 12px 16px;
            background: rgba(255, 255, 255, 0.05);
            border: 1px solid rgba(247, 37, 133, 0.2);
            border-radius: 12px;
            color: #f8f0fc;
            font-size: 1rem;
            transition: all 0.3s ease;
        }

        .form-group input:focus,
        .form-group select:focus {
            outline: none;
            border-color: var(--primary);
            box-shadow: 0 0 20px rgba(247, 37, 133, 0.1);
        }

        .form-group input::placeholder {
            color: #6a5a7a;
        }

        .form-group select option {
            background: #1a1a2e;
            color: #f8f0fc;
        }

        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }

        /* ====== BOTONES ====== */
        .form-actions {
            display: flex;
            gap: 15px;
            margin-top: 25px;
            justify-content: flex-end;
        }

        .btn-cancelar {
            padding: 12px 30px;
            background: rgba(247, 37, 133, 0.1);
            color: #f8f0fc;
            border: 1px solid rgba(247, 37, 133, 0.2);
            border-radius: 30px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            text-decoration: none;
        }

        .btn-cancelar:hover {
            background: rgba(247, 37, 133, 0.2);
            transform: translateY(-2px);
        }

        .btn-actualizar {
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
        }

        .btn-actualizar:hover {
            transform: translateY(-3px);
            box-shadow: 0 6px 25px rgba(247, 37, 133, 0.5);
        }

        .btn-actualizar:active {
            transform: scale(0.95);
        }

        /* ====== MENSAJES ====== */
        .mensaje-error {
            background: rgba(255, 71, 87, 0.1);
            border: 1px solid #ff4757;
            border-radius: 12px;
            padding: 12px;
            margin-bottom: 20px;
            color: #ff4757;
            text-align: center;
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

            .form-container {
                padding: 20px;
            }

            .form-row {
                grid-template-columns: 1fr;
            }

            .form-actions {
                flex-direction: column;
                align-items: stretch;
            }

            .btn-cancelar,
            .btn-actualizar {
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

        <!-- ====== FORMULARIO ====== -->
        <div class="form-container">
            <h1><i class="fas fa-edit"></i> <span>Editar Alumno</span></h1>

            <!-- Mensajes de error -->
            <%
                String error = request.getParameter("error");
                String mensaje = "";
                if ("duplicado".equals(error)) {
                    mensaje = "❌ El código o DNI ya existe en el sistema.";
                } else if ("bd".equals(error)) {
                    mensaje = "❌ Error al conectar con la base de datos.";
                }
                if (!mensaje.isEmpty()) {
            %>
                <div class="mensaje-error"><%= mensaje %></div>
            <% } %>

            <form action="actualizar-estudiante.jsp" method="POST">
                <input type="hidden" name="id" value="<%= id %>">

                <!-- Código -->
                <div class="form-group">
                    <label>Código <span class="requerido">*</span></label>
                    <input type="text" name="codigo" value="<%= codigo %>" required>
                </div>

                <!-- DNI -->
                <div class="form-group">
                    <label>DNI <span class="requerido">*</span> <span class="ayuda">8 dígitos</span></label>
                    <input type="text" name="dni" value="<%= dni %>" maxlength="8" required pattern="[0-9]{8}">
                </div>

                <!-- Nombres y Apellidos -->
                <div class="form-row">
                    <div class="form-group">
                        <label>Nombres <span class="requerido">*</span></label>
                        <input type="text" name="nombres" value="<%= nombres %>" required>
                    </div>
                    <div class="form-group">
                        <label>Apellidos <span class="requerido">*</span></label>
                        <input type="text" name="apellidos" value="<%= apellidos %>" required>
                    </div>
                </div>

                <!-- Email y Teléfono -->
                <div class="form-row">
                    <div class="form-group">
                        <label>Email <span class="requerido">*</span></label>
                        <input type="email" name="email" value="<%= email %>" required>
                    </div>
                    <div class="form-group">
                        <label>Teléfono</label>
                        <input type="text" name="telefono" value="<%= telefono %>" maxlength="9" pattern="[0-9]{9}">
                    </div>
                </div>

                <!-- Carrera y Ciclo -->
                <div class="form-row">
                    <div class="form-group">
                        <label>Carrera <span class="requerido">*</span></label>
                        <select name="carrera" required>
                            <option value="">Seleccionar</option>
                            <option value="Diseño y Programación Web" <%= "Diseño y Programación Web".equals(carrera) ? "selected" : "" %>>Diseño y Programación Web</option>
                            <option value="Administración de Empresas" <%= "Administración de Empresas".equals(carrera) ? "selected" : "" %>>Administración de Empresas</option>
                            <option value="Contabilidad" <%= "Contabilidad".equals(carrera) ? "selected" : "" %>>Contabilidad</option>
                            <option value="Enfermería" <%= "Enfermería".equals(carrera) ? "selected" : "" %>>Enfermería</option>
                            <option value="Electrónica" <%= "Electrónica".equals(carrera) ? "selected" : "" %>>Electrónica</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label>Ciclo <span class="requerido">*</span></label>
                        <select name="ciclo" required>
                            <option value="">Seleccionar</option>
                            <option value="1° Ciclo" <%= "1° Ciclo".equals(ciclo) ? "selected" : "" %>>1° Ciclo</option>
                            <option value="2° Ciclo" <%= "2° Ciclo".equals(ciclo) ? "selected" : "" %>>2° Ciclo</option>
                            <option value="3° Ciclo" <%= "3° Ciclo".equals(ciclo) ? "selected" : "" %>>3° Ciclo</option>
                            <option value="4° Ciclo" <%= "4° Ciclo".equals(ciclo) ? "selected" : "" %>>4° Ciclo</option>
                            <option value="5° Ciclo" <%= "5° Ciclo".equals(ciclo) ? "selected" : "" %>>5° Ciclo</option>
                            <option value="6° Ciclo" <%= "6° Ciclo".equals(ciclo) ? "selected" : "" %>>6° Ciclo</option>
                        </select>
                    </div>
                </div>

                <!-- Botones -->
                <div class="form-actions">
                    <a href="estudiantes.jsp" class="btn-cancelar">
                        <i class="fas fa-times"></i> Cancelar
                    </a>
                    <button type="submit" class="btn-actualizar">
                        <i class="fas fa-save"></i> Actualizar
                    </button>
                </div>
            </form>
        </div>
    </div>

    <script>
        console.log('✏️ Formulario Editar Alumno cargado');
        console.log('👤 Usuario: <%= usuario %>');
    </script>
</body>
</html>