<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>✨ Semana 02 - Ejercicios de Aplicación ✨</title>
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
            line-height: 1.6;
            min-height: 100vh;
            padding-top: 80px;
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
            max-width: 1000px;
            margin: 0 auto;
            padding: 20px;
            position: relative;
            z-index: 1;
        }

        /* ====== MENÚ DE NAVEGACIÓN ====== */
        .navbar {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            z-index: 1000;
            background: rgba(10, 10, 26, 0.92);
            backdrop-filter: blur(20px);
            border-bottom: 1px solid rgba(247, 37, 133, 0.15);
            padding: 0 20px;
            transition: all 0.4s ease;
        }

        .navbar.scrolled {
            background: rgba(10, 10, 26, 0.98);
            box-shadow: 0 5px 30px rgba(0, 0, 0, 0.5);
            border-bottom-color: rgba(247, 37, 133, 0.3);
        }

        .nav-container {
            max-width: 1200px;
            margin: 0 auto;
            display: flex;
            justify-content: space-between;
            align-items: center;
            height: 70px;
        }

        .nav-logo a {
            display: flex;
            align-items: center;
            gap: 10px;
            text-decoration: none;
            color: #f8f0fc;
            font-size: 1.4rem;
            font-weight: 700;
            transition: all 0.3s ease;
        }

        .nav-logo a:hover {
            transform: scale(1.05);
        }

        .nav-logo i {
            font-size: 1.8rem;
            background: var(--gradient);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .nav-logo span {
            background: var(--gradient);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .nav-menu {
            display: flex;
            align-items: center;
            gap: 8px;
            list-style: none;
            margin: 0;
            padding: 0;
        }

        .nav-menu li {
            position: relative;
        }

        .nav-link {
            display: flex;
            align-items: center;
            gap: 8px;
            padding: 10px 18px;
            color: #b8a0c8;
            text-decoration: none;
            font-size: 0.95rem;
            font-weight: 500;
            border-radius: 12px;
            transition: all 0.3s ease;
            position: relative;
        }

        .nav-link i {
            font-size: 1rem;
            transition: all 0.3s ease;
        }

        .nav-link:hover {
            color: #f8f0fc;
            background: rgba(247, 37, 133, 0.1);
            transform: translateY(-2px);
        }

        .nav-link:hover i {
            transform: scale(1.2) rotate(-5deg);
        }

        .nav-link.active {
            color: #f8f0fc;
            background: rgba(247, 37, 133, 0.15);
            border: 1px solid rgba(247, 37, 133, 0.2);
        }

        .nav-link.active::after {
            content: '';
            position: absolute;
            bottom: 5px;
            left: 50%;
            transform: translateX(-50%);
            width: 20px;
            height: 3px;
            background: var(--gradient);
            border-radius: 2px;
            box-shadow: 0 0 15px rgba(247, 37, 133, 0.5);
        }

        .nav-toggle {
            display: none;
            background: rgba(247, 37, 133, 0.1);
            border: 1px solid rgba(247, 37, 133, 0.2);
            border-radius: 10px;
            padding: 10px 14px;
            color: #f8f0fc;
            font-size: 1.4rem;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .nav-toggle:hover {
            background: rgba(247, 37, 133, 0.2);
            border-color: var(--primary);
        }

        .nav-toggle.active {
            background: rgba(247, 37, 133, 0.2);
            border-color: var(--primary);
        }

        @media (max-width: 768px) {
            .nav-toggle {
                display: block;
            }

            .nav-menu {
                position: absolute;
                top: 70px;
                left: 0;
                width: 100%;
                flex-direction: column;
                background: rgba(10, 10, 26, 0.98);
                backdrop-filter: blur(20px);
                padding: 20px;
                gap: 5px;
                border-bottom: 1px solid rgba(247, 37, 133, 0.1);
                transform: translateY(-120%);
                transition: all 0.4s ease;
                box-shadow: 0 20px 40px rgba(0, 0, 0, 0.3);
                border-radius: 0 0 20px 20px;
            }

            .nav-menu.active {
                transform: translateY(0);
            }

            .nav-menu li {
                width: 100%;
            }

            .nav-link {
                justify-content: center;
                padding: 14px 20px;
                border-radius: 12px;
                font-size: 1rem;
            }

            .nav-link:hover {
                transform: translateX(5px);
            }

            .nav-link.active::after {
                bottom: 8px;
            }

            body {
                padding-top: 70px;
            }
        }

        /* ====== ESTILOS DE LA SEMANA 02 ====== */
        .semana-header {
            text-align: center;
            padding: 40px 20px 50px;
            position: relative;
        }

        .week-badge-large {
            display: inline-block;
            background: var(--gradient);
            padding: 10px 30px;
            border-radius: 30px;
            font-size: 1.1rem;
            font-weight: 600;
            color: white;
            margin-bottom: 25px;
            box-shadow: 0 5px 25px rgba(247, 37, 133, 0.3);
            letter-spacing: 1px;
        }

        .week-badge-large i {
            margin-right: 10px;
        }

        .semana-header h1 {
            font-size: 4rem;
            background: var(--gradient);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            margin-bottom: 15px;
            text-shadow: none;
            letter-spacing: 3px;
        }

        .semana-header .subtitle {
            font-size: 1.4rem;
            color: #b5179e;
            font-weight: 300;
            margin-bottom: 20px;
            letter-spacing: 2px;
        }

        .semana-header .descripcion {
            max-width: 650px;
            margin: 0 auto;
            color: #d0b8e0;
            font-size: 1.15rem;
            line-height: 1.9;
        }

        /* ====== TARJETA DE INFORMACIÓN ====== */
        .info-card {
            background: rgba(255, 255, 255, 0.03);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 40px;
            margin-bottom: 40px;
            border: 1px solid rgba(247, 37, 133, 0.1);
            transition: transform 0.3s ease;
            text-align: center;
        }

        .info-card:hover {
            transform: translateY(-5px);
        }

        .info-card .card-icon {
            font-size: 3rem;
            color: var(--primary);
            margin-bottom: 20px;
        }

        .info-card h2 {
            font-size: 1.8rem;
            margin-bottom: 20px;
            color: #f8f0fc;
        }

        .info-card p {
            color: #d0b8e0;
            font-size: 1.05rem;
            line-height: 1.8;
            max-width: 700px;
            margin: 0 auto;
        }

        /* ====== LISTA DE EJERCICIOS ====== */
        .ejercicios-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 20px;
            margin-top: 30px;
        }

        .ejercicio-item {
            background: rgba(247, 37, 133, 0.05);
            padding: 25px;
            border-radius: 15px;
            border: 1px solid rgba(247, 37, 133, 0.1);
            transition: all 0.3s ease;
            text-align: left;
            display: flex;
            flex-direction: column;
        }

        .ejercicio-item:hover {
            transform: scale(1.03);
            border-color: var(--primary);
            box-shadow: 0 5px 25px rgba(247, 37, 133, 0.15);
        }

        .ejercicio-item .ejercicio-icon {
            font-size: 2rem;
            color: var(--primary);
            margin-bottom: 10px;
        }

        .ejercicio-item h4 {
            color: #f8f0fc;
            font-size: 1.1rem;
            margin-bottom: 8px;
        }

        .ejercicio-item p {
            color: #b8a0c8;
            font-size: 0.9rem;
            margin-bottom: 15px;
            flex-grow: 1;
        }

        .ejercicio-item .btn-ejecutar {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 8px 20px;
            background: var(--gradient);
            color: white;
            border: none;
            border-radius: 20px;
            font-size: 0.85rem;
            font-weight: 600;
            text-decoration: none;
            transition: all 0.3s ease;
            cursor: pointer;
            box-shadow: 0 3px 15px rgba(247, 37, 133, 0.2);
            align-self: flex-start;
        }

        .ejercicio-item .btn-ejecutar:hover {
            transform: translateY(-2px) scale(1.05);
            box-shadow: 0 5px 25px rgba(247, 37, 133, 0.4);
        }

        .ejercicio-item .btn-ejecutar:active {
            transform: scale(0.95);
        }

        .ejercicio-item .btn-ejecutar i {
            font-size: 0.8rem;
            transition: transform 0.3s ease;
        }

        .ejercicio-item .btn-ejecutar:hover i {
            transform: scale(1.2);
        }

        .ejercicio-item .btn-ejecutar.disabled {
            background: rgba(247, 37, 133, 0.2);
            color: #6a5a7a;
            cursor: not-allowed;
            box-shadow: none;
        }

        .ejercicio-item .btn-ejecutar.disabled:hover {
            transform: none;
            box-shadow: none;
        }

        .ejercicio-item .btn-ejecutar.disabled i {
            color: #6a5a7a;
        }

        /* ====== BOTONES ====== */
        .project-buttons {
            display: flex;
            gap: 15px;
            margin-top: 30px;
            flex-wrap: wrap;
            justify-content: center;
        }

        .btn-volver {
            display: inline-flex;
            align-items: center;
            gap: 10px;
            padding: 14px 32px;
            border-radius: 30px;
            font-size: 1rem;
            font-weight: 600;
            text-decoration: none;
            transition: all 0.3s ease;
            cursor: pointer;
            border: none;
            background: rgba(247, 37, 133, 0.1);
            color: #f8f0fc;
            border: 2px solid rgba(247, 37, 133, 0.3);
        }

        .btn-volver:hover {
            background: rgba(247, 37, 133, 0.2);
            border-color: var(--primary);
            transform: translateY(-3px);
            box-shadow: 0 6px 25px rgba(247, 37, 133, 0.2);
        }

        .btn-volver i {
            transition: transform 0.3s ease;
        }

        .btn-volver:hover i {
            transform: translateX(-5px);
        }

        /* ====== FOOTER ====== */
        .footer {
            text-align: center;
            padding: 30px 0 20px;
            border-top: 1px solid rgba(247, 37, 133, 0.1);
            margin-top: 40px;
        }

        .footer p {
            color: #b8a0c8;
            font-size: 0.9rem;
        }

        .footer i {
            color: var(--primary);
        }

        /* ====== ANIMACIONES ====== */
        .animate-on-scroll {
            opacity: 0;
            transform: translateY(30px);
            transition: all 0.6s ease;
        }

        .animate-on-scroll.visible {
            opacity: 1;
            transform: translateY(0);
        }

        .magic-particles {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            pointer-events: none;
            z-index: 0;
        }

        @keyframes floatParticle {
            0%, 100% { transform: translate(0, 0) scale(1); opacity: 0.1; }
            25% { transform: translate(20px, -30px) scale(1.2); opacity: 0.3; }
            50% { transform: translate(-15px, -60px) scale(0.8); opacity: 0.2; }
            75% { transform: translate(25px, -40px) scale(1.1); opacity: 0.3; }
        }

        ::-webkit-scrollbar {
            width: 8px;
        }

        ::-webkit-scrollbar-track {
            background: rgba(10, 10, 26, 0.95);
        }

        ::-webkit-scrollbar-thumb {
            background: var(--gradient);
            border-radius: 4px;
        }

        ::-webkit-scrollbar-thumb:hover {
            background: linear-gradient(135deg, #b5179e, #f72585);
        }

        /* ====== RESPONSIVE ====== */
        @media (max-width: 768px) {
            .semana-header h1 {
                font-size: 2.8rem;
            }

            .semana-header .subtitle {
                font-size: 1.1rem;
            }

            .info-card {
                padding: 25px;
            }

            .ejercicios-grid {
                grid-template-columns: 1fr;
            }

            .ejercicio-item .btn-ejecutar {
                width: 100%;
                justify-content: center;
            }

            .project-buttons {
                flex-direction: column;
                align-items: center;
            }

            .btn-volver {
                width: 100%;
                max-width: 280px;
                justify-content: center;
            }
        }

        @media (max-width: 480px) {
            body {
                padding-top: 70px;
            }

            .semana-header h1 {
                font-size: 2.2rem;
            }

            .semana-header .descripcion {
                font-size: 1rem;
            }

            .week-badge-large {
                font-size: 0.9rem;
                padding: 8px 20px;
            }
        }
    </style>
    <link rel="stylesheet" href="../../assets/css/theme.css">
</head>
<body class="has-site-topbar has-site-footer">
    <nav class="site-topbar">
        <a href="../../index.jsp" class="site-logo"><i class="fas fa-hat-wizard"></i> Shirley.dev</a>
        <div class="site-crumbs">
            <a href="../../index.jsp"><i class="fas fa-home"></i><span class="crumb-label">Portafolio</span></a>
            <span class="sep">/</span>
            <span class="current"><i class="fas fa-hat-wizard"></i> Semana 2</span>
        </div>
    </nav>
    

    <!-- ====== MENÚ DE NAVEGACIÓN ====== -->
    <nav class="navbar">
        <div class="nav-container">
            <div class="nav-logo">
                <a href="../../index.jsp">
                    <i class="fas fa-hat-wizard"></i>
                    <span>Shirley.dev</span>
                </a>
            </div>
            
            <button class="nav-toggle" aria-label="Abrir menú">
                <i class="fas fa-bars"></i>
            </button>
            
            <ul class="nav-menu">
                <li><a href="../../index.jsp#inicio" class="nav-link">
                    <i class="fas fa-home"></i> Inicio
                </a></li>
                <li><a href="../../index.jsp#sobre-mi" class="nav-link">
                    <i class="fas fa-user-astronaut"></i> Sobre Mí
                </a></li>
                <li><a href="../../index.jsp#habilidades" class="nav-link">
                    <i class="fas fa-hat-wizard"></i> Habilidades
                </a></li>
                <li><a href="../../index.jsp#proyectos" class="nav-link active">
                    <i class="fas fa-book-sparkles"></i> Proyectos
                </a></li>
                <li><a href="../../index.jsp#contacto" class="nav-link">
                    <i class="fas fa-envelope"></i> Contacto
                </a></li>
            </ul>
        </div>
    </nav>

    <div class="stars"></div>
    <div class="magic-particles"></div>

    <div class="container">
        <!-- ====== ENCABEZADO ====== -->
        <header class="semana-header animate-on-scroll">
            <div class="week-badge-large">
                <i class="fas fa-hat-wizard"></i> Semana 02 - Ejercicios de Aplicación
            </div>
            <h1>✦ Semana 02 ✦</h1>
            <p class="subtitle">🌸 Cálculos Financieros y Laborales</p>
            <p class="descripcion">
                Cálculos de descuentos, sueldos y donaciones con Java y JSP.
            </p>
        </header>

        <!-- ====== TARJETA DE INFORMACIÓN ====== -->
        <section class="info-card animate-on-scroll">
            <div class="card-icon">
                <i class="fas fa-calculator"></i>
            </div>
            <h2>⚡ Ejercicios de Aplicación</h2>
            <p>
                Durante esta semana, desarrollarás habilidades en cálculos financieros y laborales
                utilizando Java y JSP. Cada ejercicio está diseñado para fortalecer tu lógica
                de programación y comprensión de conceptos de negocio.
            </p>
        </section>

        <!-- ====== LISTA DE EJERCICIOS ====== -->
        <div class="ejercicios-grid animate-on-scroll">
            <!-- Ejercicio 01: Descuento 11% + Caramelos -->
            <div class="ejercicio-item">
                <div class="week-badge-large" align="center">
                 Ejercicio 1
                </div>
                <div class="ejercicio-icon"><i class="fas fa-percent"></i></div>
                <h4>Descuento del 11% + Caramelos</h4>
                <p>Aplica un descuento del 11% y regala caramelos según el monto.</p>
                <a href="#" class="btn-ejecutar" onclick="alert('🔮 Ejercicio en desarrollo...')">
                    <i class="fas fa-play"></i> Ejecutar
                </a>
            </div>

            <!-- Ejercicio 02: Descuento 7% + 7% -->
            <div class="ejercicio-item">
                <div class="week-badge-large" align="center">
                 Ejercicio 2
                </div>
                <div class="ejercicio-icon"><i class="fas fa-percent"></i></div>
                <h4>Descuento 7% + 7%</h4>
                <p>Aplica dos descuentos sucesivos del 7%.</p>
                <a href="#" class="btn-ejecutar " onclick="alert('🔮 Ejercicio en desarrollo...')">
                    <i class="fas fa-play"></i> Ejecutar
                </a>
            </div>

            <!-- Ejercicio 03: Pago Mensual del Empleado -->
            <div class="ejercicio-item">
                <div class="week-badge-large" align="center">
                 Ejercicio 3
                </div>
                <div class="ejercicio-icon"><i class="fas fa-money-bill-wave"></i></div>
                <h4>Pago Mensual del Empleado</h4>
                <p>Calcula el pago mensual de un empleado con descuentos.</p>
                <a href="#" class="btn-ejecutar" onclick="alert('🔮 Ejercicio en desarrollo...')">
                    <i class="fas fa-play"></i> Ejecutar
                </a>
            </div>

            <!-- Ejercicio 04: Donación al Hospital -->
            <div class="ejercicio-item">
                <div class="week-badge-large" align="center">
                 Ejercicio 4
                </div>
                <div class="ejercicio-icon"><i class="fas fa-heart"></i></div>
                <h4>Donación al Hospital</h4>
                <p>Calcula el monto de donación según el sueldo del empleado.</p>
                <a href="#" class="btn-ejecutar " onclick="alert('🔮 Ejercicio en desarrollo...')">
                    <i class="fas fa-play"></i> Ejecutar
                </a>
            </div>

            <!-- Ejercicio 05: Sueldo de Vendedores -->
            <div class="ejercicio-item">
                <div class="week-badge-large" align="center">
                 Ejercicio 5
                </div>
                <div class="ejercicio-icon"><i class="fas fa-hand-holding-usd"></i></div>
                <h4>Sueldo de Vendedores</h4>
                <p>Calcula el sueldo de vendedores con comisiones y bonos.</p>
                <a href="#" class="btn-ejecutar " onclick="alert('🔮 Ejercicio en desarrollo...')">
                    <i class="fas fa-play"></i> Ejecutar
                </a>
            </div>

            <!-- Ejercicio 06: Sueldo con ESSALUD y AFP -->
            <div class="ejercicio-item">
                <div class="week-badge-large" align="center">
                 Ejercicio 6
                </div>
                <div class="ejercicio-icon"><i class="fas fa-shield-alt"></i></div>
                <h4>Sueldo con ESSALUD y AFP</h4>
                <p>Calcula el sueldo aplicando descuentos de ESSALUD y AFP.</p>
                <a href="#" class="btn-ejecutar " onclick="alert('🔮 Ejercicio en desarrollo...')">
                    <i class="fas fa-play"></i> Ejecutar
                </a>
            </div>
        </div>

        <!-- ====== BOTONES ====== -->
                <!-- ====== EJERCICIOS ADICIONALES (agregados) ====== -->
        <section class="info-card animate-on-scroll">
            <div class="card-icon">
                <i class="fas fa-star"></i>
            </div>
            <h2>🎯 Ejercicios Adicionales</h2>
            <div class="ejercicios-grid" style="margin-top:20px;">
            <div class="ejercicio-item">
                <div class="ejercicio-icon"><i class="fas fa-code"></i></div>
                <h4>Ejercicio 01 · Descuento 11%</h4>
                <a href="ejercicio01.jsp" class="btn-ejecutar">
                    <i class="fas fa-play"></i> Ejecutar
                </a>
            </div>

            <div class="ejercicio-item">
                <div class="ejercicio-icon"><i class="fas fa-square-root-alt"></i></div>
                <h4>Ejercicio 02 · Descuento 7% + 7%</h4>
                <a href="ejercicio02.jsp" class="btn-ejecutar">
                    <i class="fas fa-play"></i> Ejecutar
                </a>
            </div>

            <div class="ejercicio-item">
                <div class="ejercicio-icon"><i class="fas fa-calculator"></i></div>
                <h4>Ejercicio 03 · Pago Mensual</h4>
                <a href="ejercicio03.jsp" class="btn-ejecutar">
                    <i class="fas fa-play"></i> Ejecutar
                </a>
            </div>

            <div class="ejercicio-item">
                <div class="ejercicio-icon"><i class="fas fa-terminal"></i></div>
                <h4>Ejercicio 04 · Donación Hospitalaria</h4>
                <a href="ejercicio04.jsp" class="btn-ejecutar">
                    <i class="fas fa-play"></i> Ejecutar
                </a>
            </div>

            <div class="ejercicio-item">
                <div class="ejercicio-icon"><i class="fas fa-microchip"></i></div>
                <h4>Ejercicio 05 · Sueldo Vendedores</h4>
                <a href="ejercicio05.jsp" class="btn-ejecutar">
                    <i class="fas fa-play"></i> Ejecutar
                </a>
            </div>

            <div class="ejercicio-item">
                <div class="ejercicio-icon"><i class="fas fa-cogs"></i></div>
                <h4>Ejercicio 06 · Sueldo ESSALUD/AFP</h4>
                <a href="ejercicio06.jsp" class="btn-ejecutar">
                    <i class="fas fa-play"></i> Ejecutar
                </a>
            </div>
            </div>
        </section>

        <div class="project-buttons animate-on-scroll">
            <a href="../../index.jsp" class="btn-volver">
                <i class="fas fa-arrow-left"></i> Volver a Semanas
            </a>
            <a href="../../index.jsp" class="btn-volver">
                <i class="fas fa-home"></i> Volver al Portafolio
            </a>
        </div>

        <!-- ====== FOOTER ====== -->
        <footer class="footer">
            <p>
                ✨ Hecho con <i class="fas fa-heart"></i> y magia financiera ✨
            </p>
            <p style="color: #6a5a7a; font-size: 0.8rem; margin-top: 5px;">
                Semana 02 - Ejercicios de Aplicación
            </p>
        </footer>
    </div>

    <!-- ====== SCRIPTS ====== -->
    <script>
        // ====== MENÚ DE NAVEGACIÓN ======
        document.addEventListener('DOMContentLoaded', function() {
            const navToggle = document.querySelector('.nav-toggle');
            const navMenu = document.querySelector('.nav-menu');
            const navLinks = document.querySelectorAll('.nav-link');
            const navbar = document.querySelector('.navbar');

            navToggle.addEventListener('click', function() {
                navMenu.classList.toggle('active');
                navToggle.classList.toggle('active');
                
                const icon = navToggle.querySelector('i');
                if (navMenu.classList.contains('active')) {
                    icon.classList.remove('fa-bars');
                    icon.classList.add('fa-times');
                } else {
                    icon.classList.remove('fa-times');
                    icon.classList.add('fa-bars');
                }
            });

            navLinks.forEach(link => {
                link.addEventListener('click', function() {
                    navMenu.classList.remove('active');
                    navToggle.classList.remove('active');
                    const icon = navToggle.querySelector('i');
                    icon.classList.remove('fa-times');
                    icon.classList.add('fa-bars');
                });
            });

            window.addEventListener('scroll', function() {
                if (window.scrollY > 50) {
                    navbar.classList.add('scrolled');
                } else {
                    navbar.classList.remove('scrolled');
                }
            });

            document.addEventListener('click', function(e) {
                if (!navbar.contains(e.target) && navMenu.classList.contains('active')) {
                    navMenu.classList.remove('active');
                    navToggle.classList.remove('active');
                    const icon = navToggle.querySelector('i');
                    icon.classList.remove('fa-times');
                    icon.classList.add('fa-bars');
                }
            });
        });

        // ====== ANIMACIÓN SCROLL ======
        document.addEventListener('DOMContentLoaded', function() {
            const observerOptions = {
                threshold: 0.1,
                rootMargin: '0px 0px -50px 0px'
            };

            const observer = new IntersectionObserver(function(entries) {
                entries.forEach(entry => {
                    if (entry.isIntersecting) {
                        entry.target.classList.add('visible');
                    }
                });
            }, observerOptions);

            document.querySelectorAll('.animate-on-scroll').forEach(el => {
                observer.observe(el);
            });
        });

        // ====== PARTÍCULAS MÁGICAS ======
        function createMagicParticles() {
            const container = document.querySelector('.magic-particles');
            const colors = ['#f72585', '#b5179e', '#7209b7', '#ff6b9d'];

            for (let i = 0; i < 25; i++) {
                const particle = document.createElement('div');
                particle.style.cssText = `
                    position: absolute;
                    width: ${Math.random() * 3 + 2}px;
                    height: ${Math.random() * 3 + 2}px;
                    background: ${colors[Math.floor(Math.random() * colors.length)]};
                    border-radius: 50%;
                    left: ${Math.random() * 100}%;
                    top: ${Math.random() * 100}%;
                    opacity: ${Math.random() * 0.3 + 0.1};
                    animation: floatParticle ${Math.random() * 12 + 8}s infinite linear;
                    animation-delay: ${Math.random() * 5}s;
                `;
                container.appendChild(particle);
            }
        }
        createMagicParticles();

        console.log('✨ Semana 02 - Ejercicios de Aplicación cargada correctamente ✨');
    </script>

    <footer class="site-footer">
        ✨ Semana 2 · Shirley Yahana Pérez Ramos · <a href="../../index.jsp">Ver portafolio completo</a> ✨
    </footer>
</body>
</html>
