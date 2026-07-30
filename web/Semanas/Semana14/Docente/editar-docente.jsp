<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<%
    // ====== VERIFICAR SESIÓN ======
    String usuario = (String) session.getAttribute("usuario");
    if (usuario == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // ====== OBTENER ID DEL DOCENTE ======
    String idParam = request.getParameter("id");
    if (idParam == null || idParam.isEmpty()) {
        response.sendRedirect("docentes.jsp?error=sinid");
        return;
    }

    int id = Integer.parseInt(idParam);
    
    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;
    
    String codigo = "", dni = "", nombreCompleto = "", apellidos = "", nombres = "";
    String email = "", telefono = "", especialidad = "", direccion = "", fechaContratacion = "";
    
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(
            (System.getenv("MYSQLHOST") != null ? "jdbc:mysql://" + System.getenv("MYSQLHOST") + ":" + System.getenv("MYSQLPORT") + "/" + System.getenv("MYSQLDATABASE") + "?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true" : "jdbc:mysql://localhost:3307/portafolio_shirleypr?useSSL=false&serverTimezone=UTC"),
            (System.getenv("MYSQLUSER") != null ? System.getenv("MYSQLUSER") : "root"),
            (System.getenv("MYSQLPASSWORD") != null ? System.getenv("MYSQLPASSWORD") : "")
        );
        
        String sql = "SELECT * FROM docentes WHERE id = ?";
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
            especialidad = rs.getString("especialidad");
            direccion = rs.getString("direccion") != null ? rs.getString("direccion") : "";
            fechaContratacion = rs.getString("fecha_contratacion") != null ? rs.getString("fecha_contratacion") : "";
        } else {
            response.sendRedirect("docentes.jsp?error=noencontrado");
            return;
        }
    } catch (Exception e) {
        System.err.println("❌ Error al cargar docente: " + e.getMessage());
        e.printStackTrace();
        response.sendRedirect("docentes.jsp?error=bd");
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
    <title>✏️ Editar Docente</title>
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

        .form-group label .ayuda {
            color: #6a5a7a;
            font-size: 0.8rem;
            font-weight: 400;
        }

        .form-group input,
        .form-group select,
        .form-group textarea {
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
        .form-group select:focus,
        .form-group textarea:focus {
            outline: none;
            border-color: var(--primary);
            box-shadow: 0 0 20px rgba(247, 37, 133, 0.1);
        }

        .form-group input::placeholder,
        .form-group textarea::placeholder {
            color: #6a5a7a;
        }

        .form-group select option {
            background: #1a1a2e;
            color: #f8f0fc;
        }

        .form-group textarea {
            resize: vertical;
            min-height: 80px;
        }

        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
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
            display: inline-flex;
            align-items: center;
            gap: 8px;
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
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }

        .btn-actualizar:hover {
            transform: translateY(-3px);
            box-shadow: 0 6px 25px rgba(247, 37, 133, 0.5);
        }

        .btn-actualizar:active {
            transform: scale(0.95);
        }

        .btn-actualizar:disabled {
            opacity: 0.5;
            cursor: not-allowed;
            transform: none;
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
                justify-content: center;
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
            <h1><i class="fas fa-edit"></i> <span>Editar Docente</span></h1>

            <!-- Mensajes de error -->
            <%
                String error = request.getParameter("error");
                String mensaje = "";
                if ("duplicado".equals(error)) mensaje = "❌ El código o DNI ya existe en el sistema.";
                else if ("bd".equals(error)) mensaje = "❌ Error al conectar con la base de datos.";
                else if ("guardar".equals(error)) mensaje = "❌ No se pudo actualizar el docente.";
                
                if (!mensaje.isEmpty()) {
            %>
                <div class="mensaje-error"><%= mensaje %></div>
            <% } %>

            <form action="actualizar-docente.jsp" method="POST" id="formDocente">
                <input type="hidden" name="id" value="<%= id %>">

                <!-- ====== CÓDIGO ====== -->
                <div class="form-group">
                    <label>Código <span class="requerido">*</span></label>
                    <input type="text" name="codigo" id="codigo" value="<%= codigo %>" required>
                </div>

                <!-- ====== DNI ====== -->
                <div class="form-group">
                    <label>DNI <span class="requerido">*</span> <span class="ayuda">8 dígitos</span></label>
                    <input type="text" name="dni" id="dni" value="<%= dni %>" maxlength="8" required pattern="[0-9]{8}">
                </div>

                <!-- ====== NOMBRES Y APELLIDOS ====== -->
                <div class="form-row">
                    <div class="form-group">
                        <label>Nombres <span class="requerido">*</span></label>
                        <input type="text" name="nombres" id="nombres" value="<%= nombres %>" required>
                    </div>
                    <div class="form-group">
                        <label>Apellidos <span class="requerido">*</span></label>
                        <input type="text" name="apellidos" id="apellidos" value="<%= apellidos %>" required>
                    </div>
                </div>

                <!-- ====== EMAIL Y TELÉFONO ====== -->
                <div class="form-row">
                    <div class="form-group">
                        <label>Email <span class="requerido">*</span></label>
                        <input type="email" name="email" id="email" value="<%= email %>" required>
                    </div>
                    <div class="form-group">
                        <label>Teléfono <span class="ayuda">9 dígitos</span></label>
                        <input type="text" name="telefono" id="telefono" value="<%= telefono %>" maxlength="9" pattern="[0-9]{9}">
                    </div>
                </div>

                <!-- ====== ESPECIALIDAD ====== -->
                <div class="form-group">
                    <label>Especialidad <span class="requerido">*</span></label>
                    <select name="especialidad" id="especialidad" required>
                        <option value="">Seleccionar</option>
                        <option value="Matemáticas" <%= "Matemáticas".equals(especialidad) ? "selected" : "" %>>Matemáticas</option>
                        <option value="Programación" <%= "Programación".equals(especialidad) ? "selected" : "" %>>Programación</option>
                        <option value="Física" <%= "Física".equals(especialidad) ? "selected" : "" %>>Física</option>
                        <option value="Química" <%= "Química".equals(especialidad) ? "selected" : "" %>>Química</option>
                        <option value="Biología" <%= "Biología".equals(especialidad) ? "selected" : "" %>>Biología</option>
                        <option value="Historia" <%= "Historia".equals(especialidad) ? "selected" : "" %>>Historia</option>
                        <option value="Literatura" <%= "Literatura".equals(especialidad) ? "selected" : "" %>>Literatura</option>
                        <option value="Inglés" <%= "Inglés".equals(especialidad) ? "selected" : "" %>>Inglés</option>
                        <option value="Arte" <%= "Arte".equals(especialidad) ? "selected" : "" %>>Arte</option>
                        <option value="Educación Física" <%= "Educación Física".equals(especialidad) ? "selected" : "" %>>Educación Física</option>
                        <option value="Diseño Web" <%= "Diseño Web".equals(especialidad) ? "selected" : "" %>>Diseño Web</option>
                    </select>
                </div>

                <!-- ====== DIRECCIÓN ====== -->
                <div class="form-group">
                    <label>Dirección <span class="ayuda">Opcional</span></label>
                    <textarea name="direccion" id="direccion" placeholder="Dirección del docente"><%= direccion %></textarea>
                </div>

                <!-- ====== FECHA DE CONTRATACIÓN ====== -->
                <div class="form-group">
                    <label>Fecha de Contratación <span class="ayuda">Opcional</span></label>
                    <input type="date" name="fecha_contratacion" id="fecha_contratacion" value="<%= fechaContratacion %>">
                </div>

                <!-- ====== BOTONES ====== -->
                <div class="form-actions">
                    <a href="docentes.jsp" class="btn-cancelar">
                        <i class="fas fa-times"></i> Cancelar
                    </a>
                    <button type="submit" class="btn-actualizar" id="btnActualizar">
                        <i class="fas fa-save"></i> Actualizar
                    </button>
                </div>
            </form>
        </div>
    </div>

    <!-- ====== SCRIPTS ====== -->
    <script>
        // ====== VALIDACIÓN DEL FORMULARIO ======
        document.getElementById('formDocente').addEventListener('submit', function(e) {
            const dni = document.getElementById('dni').value;
            const codigo = document.getElementById('codigo').value;
            const nombres = document.getElementById('nombres').value;
            const apellidos = document.getElementById('apellidos').value;
            const email = document.getElementById('email').value;
            const especialidad = document.getElementById('especialidad').value;

            if (dni.length !== 8 || isNaN(dni)) {
                alert('⚠️ El DNI debe tener 8 dígitos numéricos.');
                e.preventDefault();
                return false;
            }

            if (codigo.trim() === '') {
                alert('⚠️ El código es obligatorio.');
                e.preventDefault();
                return false;
            }

            if (nombres.trim() === '' || apellidos.trim() === '') {
                alert('⚠️ Los nombres y apellidos son obligatorios.');
                e.preventDefault();
                return false;
            }

            if (email.trim() === '' || !email.includes('@')) {
                alert('⚠️ Ingrese un email válido.');
                e.preventDefault();
                return false;
            }

            if (especialidad === '') {
                alert('⚠️ Seleccione una especialidad.');
                e.preventDefault();
                return false;
            }

            // Deshabilitar el botón para evitar doble envío
            document.getElementById('btnActualizar').disabled = true;
            document.getElementById('btnActualizar').innerHTML = '<i class="fas fa-spinner fa-spin"></i> Actualizando...';
        });

        // ====== VALIDACIÓN DE DNI EN TIEMPO REAL ======
        document.getElementById('dni').addEventListener('input', function() {
            this.value = this.value.replace(/\D/g, ''); // Solo números
            if (this.value.length === 8) {
                this.style.borderColor = '#2ed573';
            } else if (this.value.length > 0) {
                this.style.borderColor = '#ff4757';
            } else {
                this.style.borderColor = 'rgba(247, 37, 133, 0.2)';
            }
        });

        // ====== VALIDACIÓN DE TELÉFONO ======
        document.getElementById('telefono').addEventListener('input', function() {
            this.value = this.value.replace(/\D/g, '');
        });

        console.log('✏️ Formulario Editar Docente cargado');
        console.log('👤 Usuario: <%= usuario %>');
    </script>
</body>
</html>