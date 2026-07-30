<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>🔐 Iniciar Sesión - Sistema de Asistencia</title>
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
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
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

        .login-container {
            max-width: 420px;
            width: 100%;
            background: rgba(255, 255, 255, 0.03);
            backdrop-filter: blur(20px);
            border-radius: 24px;
            padding: 40px 35px;
            border: 1px solid rgba(247, 37, 133, 0.15);
            box-shadow: 0 15px 50px rgba(0, 0, 0, 0.5);
            position: relative;
            z-index: 1;
        }

        .login-header {
            text-align: center;
            margin-bottom: 30px;
        }

        .login-header .institucion {
            font-size: 0.8rem;
            color: #b8a0c8;
            text-transform: uppercase;
            letter-spacing: 2px;
            margin-bottom: 5px;
        }

        .login-header .institucion strong {
            color: #f8f0fc;
        }

        .login-header .slogan {
            font-size: 0.75rem;
            color: #6a5a7a;
            margin-bottom: 15px;
        }

        .login-header .marca {
            font-size: 2.5rem;
            font-weight: 700;
            background: var(--gradient);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            letter-spacing: 4px;
        }

        .login-header h1 {
            font-size: 1.8rem;
            color: #f8f0fc;
            margin-top: 10px;
            font-weight: 300;
        }

        .login-header p {
            color: #b8a0c8;
            font-size: 0.9rem;
            margin-top: 8px;
        }

        /* ====== FORMULARIO ====== */
        .login-form .campo {
            margin-bottom: 20px;
        }

        .login-form .campo label {
            display: block;
            color: #d0b8e0;
            font-size: 0.85rem;
            font-weight: 500;
            margin-bottom: 6px;
        }

        .login-form .campo input {
            width: 100%;
            padding: 12px 16px;
            background: rgba(255, 255, 255, 0.05);
            border: 1px solid rgba(247, 37, 133, 0.2);
            border-radius: 12px;
            color: #f8f0fc;
            font-size: 1rem;
            transition: all 0.3s ease;
        }

        .login-form .campo input:focus {
            outline: none;
            border-color: var(--primary);
            box-shadow: 0 0 20px rgba(247, 37, 133, 0.1);
        }

        .login-form .campo input::placeholder {
            color: #6a5a7a;
        }

        .login-form .opciones {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
            font-size: 0.85rem;
        }

        .login-form .opciones label {
            color: #b8a0c8;
            display: flex;
            align-items: center;
            gap: 6px;
            cursor: pointer;
        }

        .login-form .opciones label input[type="checkbox"] {
            accent-color: var(--primary);
            width: 16px;
            height: 16px;
            cursor: pointer;
        }

        .login-form .opciones a {
            color: var(--primary);
            text-decoration: none;
            transition: color 0.3s ease;
        }

        .login-form .opciones a:hover {
            color: #f8f0fc;
            text-decoration: underline;
        }

        .btn-ingresar {
            width: 100%;
            padding: 14px;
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

        .btn-ingresar:hover {
            transform: translateY(-3px);
            box-shadow: 0 6px 25px rgba(247, 37, 133, 0.5);
        }

        .btn-ingresar:active {
            transform: scale(0.98);
        }

        .login-footer {
            text-align: center;
            margin-top: 25px;
            color: #6a5a7a;
            font-size: 0.75rem;
            border-top: 1px solid rgba(247, 37, 133, 0.1);
            padding-top: 20px;
        }

        .login-footer span {
            color: #b8a0c8;
        }

        /* ====== RESPONSIVE ====== */
        @media (max-width: 480px) {
            .login-container {
                padding: 30px 20px;
            }

            .login-header .marca {
                font-size: 2rem;
            }

            .login-header h1 {
                font-size: 1.4rem;
            }

            .login-form .opciones {
                flex-direction: column;
                gap: 10px;
                align-items: flex-start;
            }
        }
    </style>
</head>
<body>

    <div class="stars"></div>

    <div class="login-container">
        <!-- ====== HEADER ====== -->
        <div class="login-header">
            <div class="institucion">
                <strong>IESTP</strong> "ANDRÉS AVELINO CÁCERES DORREGARAY"
            </div>
            <div class="slogan">Formando técnicos líderes para el desarrollo del país</div>
            <div class="marca">✦ CAJAS ✦</div>
            <h1>Bienvenido</h1>
            <p>Ingresa tus credenciales para acceder al sistema</p>
        </div>

        <!-- ====== FORMULARIO ====== -->
        <form class="login-form" action="validarLogin.jsp" method="POST">
            <div class="campo">
                <label for="usuario"><i class="fas fa-user" style="color: var(--primary); margin-right: 8px;"></i> Usuario</label>
                <input type="text" id="usuario" name="usuario" placeholder="Ingresa tu usuario" required>
            </div>

            <div class="campo">
                <label for="password"><i class="fas fa-lock" style="color: var(--primary); margin-right: 8px;"></i> Contraseña</label>
                <input type="password" id="password" name="password" placeholder="Ingresa tu contraseña" required>
            </div>

            <div class="opciones">
                <label>
                    <input type="checkbox" name="recordar"> Recordarme
                </label>
                <a href="#">¿Olvidaste tu contraseña?</a>
            </div>

            <button type="submit" class="btn-ingresar">
                <i class="fas fa-sign-in-alt"></i> Iniciar Sesión
            </button>
        </form>

        <!-- ====== FOOTER ====== -->
        <div class="login-footer">
            <span>Sistema de Asistencia y Control Académico</span><br>
            © 2026 IESTP Cajas - Todos los derechos reservados
        </div>
    </div>

    <script>
        // ====== MENSAJE DE CONSOLA ======
        console.log('🔐 Sistema de Asistencia y Control Académico');
        console.log('📚 IESTP "Andrés Avelino Cáceres Dorregaray" - Cajas');
        console.log('✨ Desarrollado con magia digital ✨');
    </script>

</body>
</html>
