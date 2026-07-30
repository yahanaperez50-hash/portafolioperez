<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, java.util.*" %>
<%
    // ====== VERIFICAR SESIÓN ======
    String usuario = (String) session.getAttribute("usuario");
    String rol = (String) session.getAttribute("rol");
    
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
    <title>📊 Dashboard - Sistema de Asistencia</title>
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

        /* Fondo con estrellas */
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

        .navbar .user-info .badge-rol {
            background: rgba(247, 37, 133, 0.15);
            padding: 4px 12px;
            border-radius: 20px;
            color: var(--primary);
            font-size: 0.7rem;
            text-transform: uppercase;
            font-weight: 600;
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

        /* ====== TARJETAS DE ESTADÍSTICAS ====== */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }

        .stat-card {
            background: rgba(255, 255, 255, 0.03);
            backdrop-filter: blur(10px);
            border-radius: 16px;
            padding: 25px 20px;
            border: 1px solid rgba(247, 37, 133, 0.1);
            transition: all 0.3s ease;
            text-align: center;
        }

        .stat-card:hover {
            transform: translateY(-5px);
            border-color: var(--primary);
            box-shadow: 0 5px 25px rgba(247, 37, 133, 0.1);
        }

        .stat-card .stat-icon {
            font-size: 2rem;
            color: var(--primary);
            margin-bottom: 10px;
        }

        .stat-card .stat-number {
            font-size: 2.2rem;
            font-weight: 700;
            background: var(--gradient);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .stat-card .stat-label {
            color: #b8a0c8;
            font-size: 0.85rem;
            margin-top: 5px;
        }

        /* ====== SECCIONES ====== */
        .section-title {
            font-size: 1.5rem;
            margin: 30px 0 20px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .section-title i {
            color: var(--primary);
        }

        .section-title span {
            background: var(--gradient);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .cards-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 20px;
        }

        .module-card {
            background: rgba(255, 255, 255, 0.03);
            backdrop-filter: blur(10px);
            border-radius: 16px;
            padding: 25px;
            border: 1px solid rgba(247, 37, 133, 0.1);
            transition: all 0.3s ease;
        }

        .module-card:hover {
            transform: translateY(-5px);
            border-color: var(--primary);
            box-shadow: 0 5px 25px rgba(247, 37, 133, 0.1);
        }

        .module-card .module-icon {
            font-size: 2rem;
            color: var(--primary);
            margin-bottom: 15px;
        }

        .module-card h3 {
            font-size: 1.2rem;
            margin-bottom: 8px;
            color: #f8f0fc;
        }

        .module-card p {
            color: #b8a0c8;
            font-size: 0.9rem;
            line-height: 1.6;
            margin-bottom: 15px;
        }

        .module-card .btn-modulo {
            display: inline-block;
            padding: 8px 20px;
            background: var(--gradient);
            color: white;
            border-radius: 20px;
            text-decoration: none;
            font-size: 0.85rem;
            font-weight: 500;
            transition: all 0.3s ease;
        }

        .module-card .btn-modulo:hover {
            transform: scale(1.05);
            box-shadow: 0 3px 15px rgba(247, 37, 133, 0.3);
        }

        .module-card .btn-modulo.disabled {
            background: rgba(247, 37, 133, 0.2);
            color: #6a5a7a;
            cursor: not-allowed;
            pointer-events: none;
        }

        /* ====== TABLA RECIENTE ====== */
        .table-container {
            background: rgba(255, 255, 255, 0.03);
            backdrop-filter: blur(10px);
            border-radius: 16px;
            padding: 25px;
            border: 1px solid rgba(247, 37, 133, 0.1);
            overflow-x: auto;
        }

        .table-container table {
            width: 100%;
            border-collapse: collapse;
        }

        .table-container th {
            text-align: left;
            color: #b8a0c8;
            font-weight: 500;
            font-size: 0.8rem;
            text-transform: uppercase;
            letter-spacing: 1px;
            padding: 12px 10px;
            border-bottom: 1px solid rgba(247, 37, 133, 0.1);
        }

        .table-container td {
            padding: 12px 10px;
            color: #d0b8e0;
            border-bottom: 1px solid rgba(247, 37, 133, 0.05);
            font-size: 0.9rem;
        }

        .table-container tr:hover td {
            background: rgba(247, 37, 133, 0.03);
        }

        .estado-activo {
            color: #2ed573;
        }

        .estado-inactivo {
            color: #ff4757;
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

            .stats-grid {
                grid-template-columns: repeat(2, 1fr);
            }

            .cards-grid {
                grid-template-columns: 1fr;
            }
        }

        @media (max-width: 480px) {
            .stats-grid {
                grid-template-columns: 1fr;
            }

            .stat-card .stat-number {
                font-size: 1.8rem;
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
                    <span class="badge-rol"><%= rol != null ? rol : "usuario" %></span>
                    <a href="logout.jsp" class="btn-cerrar-sesion">
                        <i class="fas fa-sign-out-alt"></i> Cerrar Sesión
                    </a>
                </div>
            </div>
        </nav>

        <!-- ====== ESTADÍSTICAS ====== -->
        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-icon"><i class="fas fa-users"></i></div>
                <div class="stat-number">12</div>
                <div class="stat-label">Usuarios Activos</div>
            </div>
            <div class="stat-card">
                <div class="stat-icon"><i class="fas fa-calendar-check"></i></div>
                <div class="stat-number">87%</div>
                <div class="stat-label">Asistencia Promedio</div>
            </div>
            <div class="stat-card">
                <div class="stat-icon"><i class="fas fa-chalkboard-teacher"></i></div>
                <div class="stat-number">8</div>
                <div class="stat-label">Cursos Activos</div>
            </div>
            <div class="stat-card">
                <div class="stat-icon"><i class="fas fa-clock"></i></div>
                <div class="stat-number">24</div>
                <div class="stat-label">Horas Registradas</div>
            </div>
        </div>

        <!-- ====== MÓDULOS ====== -->
        <div class="section-title">
            <i class="fas fa-th-large"></i>
            <span>Módulos del Sistema</span>
        </div>

        <div class="cards-grid">
            <div class="module-card">
                <div class="module-icon"><i class="fas fa-user-graduate"></i></div>
                <h3>Gestión de Estudiantes</h3>
                <p>Registro, matrícula y seguimiento académico de estudiantes.</p>
                <a href="estudiantes.jsp" class="btn-modulo" >
                    <i class="fas fa-arrow-right"></i> Acceder
                </a>
            </div>
            
            <div class="module-card">
                <div class="module-icon"><i class="fas fa-user-graduate"></i></div>
                <h3>Gestión de Docentes</h3>
                <p>Registro de Docentes</p>
                <a href="Docente/docentes.jsp" class="btn-modulo" >
                    <i class="fas fa-arrow-right"></i> Acceder
                </a>
            </div>

            <div class="module-card">
                <div class="module-icon"><i class="fas fa-chalkboard"></i></div>
                <h3>Gestión de Cursos</h3>
                <p>Administración de cursos, horarios y asignación de docentes.</p>
                <a href="#" class="btn-modulo" onclick="alert('📖 Módulo de Cursos en desarrollo...')">
                    <i class="fas fa-arrow-right"></i> Acceder
                </a>
            </div>

            <div class="module-card">
                <div class="module-icon"><i class="fas fa-clipboard-check"></i></div>
                <h3>Control de Asistencia</h3>
                <p>Registro de asistencia diaria y reportes por curso.</p>
                <a href="Asistencia/asistencia.jsp" class="btn-modulo" onclick="alert('✅ Módulo de Asistencia en desarrollo...')">
                    <i class="fas fa-arrow-right"></i> Acceder
                </a>
            </div>

            <div class="module-card">
                <div class="module-icon"><i class="fas fa-file-alt"></i></div>
                <h3>Reportes Académicos</h3>
                <p>Generación de reportes, estadísticas y boletines.</p>
                <a href="#" class="btn-modulo disabled">
                    <i class="fas fa-arrow-right"></i> Próximamente
                </a>
            </div>
        </div>

        <!-- ====== ACTIVIDAD RECIENTE ====== -->
        <div class="section-title">
            <i class="fas fa-history"></i>
            <span>Actividad Reciente</span>
        </div>

        <div class="table-container">
            <table>
                <thead>
                    <tr>
                        <th>Usuario</th>
                        <th>Acción</th>
                        <th>Fecha</th>
                        <th>Estado</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td><i class="fas fa-user" style="color: var(--primary);"></i> admin</td>
                        <td>Inició sesión</td>
                        <td>2026-07-28 08:15</td>
                        <td><span class="estado-activo"><i class="fas fa-circle"></i> Activo</span></td>
                    </tr>
                    <tr>
                        <td><i class="fas fa-user" style="color: var(--primary);"></i> docente01</td>
                        <td>Registró asistencia</td>
                        <td>2026-07-28 07:50</td>
                        <td><span class="estado-activo"><i class="fas fa-circle"></i> Activo</span></td>
                    </tr>
                    <tr>
                        <td><i class="fas fa-user" style="color: var(--primary);"></i> admin</td>
                        <td>Actualizó curso "Matemáticas"</td>
                        <td>2026-07-27 16:20</td>
                        <td><span class="estado-inactivo"><i class="fas fa-circle"></i> Inactivo</span></td>
                    </tr>
                    <tr>
                        <td><i class="fas fa-user" style="color: var(--primary);"></i> docente02</td>
                        <td>Generó reporte de notas</td>
                        <td>2026-07-27 14:10</td>
                        <td><span class="estado-activo"><i class="fas fa-circle"></i> Activo</span></td>
                    </tr>
                </tbody>
            </table>
        </div>

        <!-- ====== FOOTER ====== -->
        <div class="footer">
            <p>
                ✨ Sistema de Asistencia y Control Académico ✨<br>
                <i class="fas fa-heart"></i> IESTP "Andrés Avelino Cáceres Dorregaray" - Cajas
            </p>
            <p style="margin-top: 5px; font-size: 0.75rem;">© 2026 - Todos los derechos reservados</p>
        </div>
    </div>

    <script>
        console.log('📊 Dashboard cargado correctamente');
        console.log('👤 Usuario: <%= usuario %>');
        console.log('🛡️ Rol: <%= rol != null ? rol : "usuario" %>');
    </script>

</body>
</html>