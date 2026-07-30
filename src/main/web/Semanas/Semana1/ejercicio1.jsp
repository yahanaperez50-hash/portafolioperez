<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>✨ Ejercicio 01 - Rectángulo ✨</title>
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
            max-width: 800px;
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

        /* ====== ESTILOS DEL EJERCICIO ====== */
        .ejercicio-header {
            text-align: center;
            padding: 30px 20px 40px;
            position: relative;
        }

        .ejercicio-badge {
            display: inline-block;
            background: var(--gradient);
            padding: 8px 25px;
            border-radius: 30px;
            font-size: 1rem;
            font-weight: 600;
            color: white;
            margin-bottom: 20px;
            box-shadow: 0 5px 25px rgba(247, 37, 133, 0.3);
        }

        .ejercicio-header h1 {
            font-size: 3rem;
            background: var(--gradient);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            margin-bottom: 10px;
        }

        .ejercicio-header .subtitle {
            font-size: 1.2rem;
            color: #b5179e;
            font-weight: 300;
            margin-bottom: 15px;
            letter-spacing: 1px;
        }

        .ejercicio-header .descripcion {
            max-width: 600px;
            margin: 0 auto;
            color: #d0b8e0;
            font-size: 1.1rem;
            line-height: 1.8;
        }

        /* ====== TARJETA DE FÓRMULAS ====== */
        .formulas-card {
            background: rgba(255, 255, 255, 0.03);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 30px;
            margin-bottom: 30px;
            border: 1px solid rgba(247, 37, 133, 0.1);
            transition: transform 0.3s ease;
        }

        .formulas-card:hover {
            transform: translateY(-5px);
        }

        .formulas-card h3 {
            color: #f8f0fc;
            font-size: 1.3rem;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .formulas-card h3 i {
            color: var(--primary);
        }

        .formula-item {
            background: rgba(0, 0, 0, 0.2);
            padding: 15px 20px;
            border-radius: 12px;
            margin-bottom: 12px;
            border-left: 4px solid var(--primary);
        }

        .formula-item .label {
            color: #b8a0c8;
            font-size: 0.9rem;
        }

        .formula-item .formula {
            color: #f8f0fc;
            font-size: 1.3rem;
            font-weight: 600;
            margin-top: 5px;
            font-family: 'Courier New', monospace;
        }

        /* ====== CALCULADORA ====== */
        .calculadora-card {
            background: rgba(255, 255, 255, 0.03);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 30px;
            margin-bottom: 30px;
            border: 1px solid rgba(247, 37, 133, 0.1);
            transition: transform 0.3s ease;
        }

        .calculadora-card:hover {
            transform: translateY(-5px);
        }

        .calculadora-card h3 {
            color: #f8f0fc;
            font-size: 1.3rem;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .calculadora-card h3 i {
            color: var(--primary);
        }

        .campo-grupo {
            margin-bottom: 20px;
        }

        .campo-grupo label {
            display: block;
            color: #d0b8e0;
            margin-bottom: 8px;
            font-weight: 500;
        }

        .campo-grupo input {
            width: 100%;
            padding: 12px 16px;
            background: rgba(255, 255, 255, 0.05);
            border: 1px solid rgba(247, 37, 133, 0.2);
            border-radius: 12px;
            color: #f8f0fc;
            font-size: 1rem;
            transition: all 0.3s ease;
        }

        .campo-grupo input:focus {
            outline: none;
            border-color: var(--primary);
            box-shadow: 0 0 20px rgba(247, 37, 133, 0.1);
        }

        .campo-grupo input::placeholder {
            color: #6a5a7a;
        }

        /* ====== BOTONES ====== */
        .project-buttons {
            display: flex;
            gap: 15px;
            margin-top: 20px;
            flex-wrap: wrap;
            justify-content: center;
        }

        .btn-calcular,
        .btn-limpiar,
        .btn-volver {
            display: inline-flex;
            align-items: center;
            gap: 10px;
            padding: 12px 28px;
            border-radius: 30px;
            font-size: 1rem;
            font-weight: 600;
            text-decoration: none;
            transition: all 0.3s ease;
            cursor: pointer;
            border: none;
        }

        .btn-calcular {
            background: var(--gradient);
            color: white;
            box-shadow: 0 4px 15px rgba(247, 37, 133, 0.3);
        }

        .btn-calcular:hover {
            transform: translateY(-3px) scale(1.05);
            box-shadow: 0 6px 25px rgba(247, 37, 133, 0.5);
        }

        .btn-calcular:active {
            transform: scale(0.95);
        }

        .btn-limpiar {
            background: rgba(247, 37, 133, 0.1);
            color: #f8f0fc;
            border: 2px solid rgba(247, 37, 133, 0.3);
        }

        .btn-limpiar:hover {
            background: rgba(247, 37, 133, 0.2);
            border-color: var(--primary);
            transform: translateY(-3px);
        }

        .btn-volver {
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

        .btn-calcular i,
        .btn-limpiar i {
            transition: transform 0.3s ease;
        }

        .btn-calcular:hover i {
            transform: translateX(5px);
        }

        .btn-limpiar:hover i {
            transform: rotate(-10deg) scale(1.1);
        }

        /* ====== RESULTADOS ====== */
        .resultados {
            margin-top: 25px;
            padding: 20px;
            background: rgba(0, 0, 0, 0.3);
            border-radius: 15px;
            border: 1px solid rgba(247, 37, 133, 0.1);
            display: none;
        }

        .resultados.visible {
            display: block;
            animation: fadeIn 0.5s ease;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .resultado-item {
            display: flex;
            justify-content: space-between;
            padding: 10px 0;
            border-bottom: 1px solid rgba(247, 37, 133, 0.1);
        }

        .resultado-item:last-child {
            border-bottom: none;
        }

        .resultado-item .label {
            color: #b8a0c8;
        }

        .resultado-item .valor {
            color: #f8f0fc;
            font-weight: 600;
            font-size: 1.1rem;
        }

        .resultado-item .valor i {
            color: var(--primary);
            margin-right: 8px;
        }

        /* ====== FOOTER ====== */
        .footer {
            text-align: center;
            padding: 20px 0;
            border-top: 1px solid rgba(247, 37, 133, 0.1);
            margin-top: 20px;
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
            .ejercicio-header h1 {
                font-size: 2.2rem;
            }

            .formulas-card,
            .calculadora-card {
                padding: 20px;
            }

            .project-buttons {
                flex-direction: column;
                align-items: center;
            }

            .btn-calcular,
            .btn-limpiar,
            .btn-volver {
                width: 100%;
                max-width: 280px;
                justify-content: center;
            }

            .resultado-item {
                flex-direction: column;
                align-items: center;
                gap: 5px;
                text-align: center;
            }
        }

        @media (max-width: 480px) {
            body {
                padding-top: 70px;
            }

            .ejercicio-header h1 {
                font-size: 1.8rem;
            }

            .formula-item .formula {
                font-size: 1rem;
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
            <a href="index.jsp"><i class="fas fa-hat-wizard"></i><span class="crumb-label">Semana 1</span></a>
            <span class="sep">/</span>
            <span class="current">Ejercicio 01</span>
        </div>
    </nav>
    

    <!-- ====== MENÚ DE NAVEGACIÓN ====== -->
    <nav class="navbar">
        <div class="nav-container">
            <div class="nav-logo">
                <a href="../../../index.jsp">
                    <i class="fas fa-hat-wizard"></i>
                    <span>Shirley.dev</span>
                </a>
            </div>
            
            <button class="nav-toggle" aria-label="Abrir menú">
                <i class="fas fa-bars"></i>
            </button>
            
            <ul class="nav-menu">
                <li><a href="../../../index.jsp#inicio" class="nav-link">
                    <i class="fas fa-home"></i> Inicio
                </a></li>
                <li><a href="../../../index.jsp#sobre-mi" class="nav-link">
                    <i class="fas fa-user-astronaut"></i> Sobre Mí
                </a></li>
                <li><a href="../../../index.jsp#habilidades" class="nav-link">
                    <i class="fas fa-hat-wizard"></i> Habilidades
                </a></li>
                <li><a href="../../../index.jsp#proyectos" class="nav-link active">
                    <i class="fas fa-book-sparkles"></i> Proyectos
                </a></li>
                <li><a href="../../../index.jsp#contacto" class="nav-link">
                    <i class="fas fa-envelope"></i> Contacto
                </a></li>
            </ul>
        </div>
    </nav>

    <div class="stars"></div>
    <div class="magic-particles"></div>

    <div class="container">
        <!-- ====== ENCABEZADO ====== -->
        <header class="ejercicio-header animate-on-scroll">
            <div class="ejercicio-badge">
                <i class="fas fa-hat-wizard"></i> Ejercicio 01
            </div>
            <h1>✦ Rectángulo ✦</h1>
            <p class="subtitle">🌸 Calcular área y perímetro</p>
            <p class="descripcion">
                Calcula el área y perímetro de un rectángulo conociendo su base y altura.
            </p>
        </header>

        <!-- ====== FÓRMULAS ====== -->
        <section class="formulas-card animate-on-scroll">
            <h3><i class="fas fa-calculator"></i> Fórmulas</h3>
            <div class="formula-item">
                <div class="label">Área</div>
                <div class="formula">Área = base × altura</div>
            </div>
            <div class="formula-item">
                <div class="label">Perímetro</div>
                <div class="formula">Perímetro = 2 × (base + altura)</div>
            </div>
        </section>

        <!-- ====== CALCULADORA ====== -->
        <section class="calculadora-card animate-on-scroll">
            <h3><i class="fas fa-wand-magic-sparkles"></i> Calculadora</h3>
            
            <div class="campo-grupo">
                <label for="base">📏 Base del rectángulo</label>
                <input type="number" id="base" placeholder="Ej: 5" step="any" min="0">
            </div>
            
            <div class="campo-grupo">
                <label for="altura">📐 Altura del rectángulo</label>
                <input type="number" id="altura" placeholder="Ej: 3" step="any" min="0">
            </div>

            <div class="project-buttons">
                <button class="btn-calcular" onclick="calcularRectangulo()">
                    <i class="fas fa-calculator"></i> Calcular
                </button>
                <button class="btn-limpiar" onclick="limpiarCampos()">
                    <i class="fas fa-undo"></i> Limpiar
                </button>
                <a href="index.jsp" class="btn-volver">
                    <i class="fas fa-arrow-left"></i> Volver
                </a>
            </div>

            <!-- ====== RESULTADOS ====== -->
            <div id="resultados" class="resultados">
                <h4 style="color: #f8f0fc; margin-bottom: 15px; text-align: center;">
                    <i class="fas fa-star" style="color: var(--primary);"></i>
                    Resultados
                    <i class="fas fa-star" style="color: var(--primary);"></i>
                </h4>
                <div class="resultado-item">
                    <span class="label">📏 Base</span>
                    <span class="valor" id="resultadoBase">-</span>
                </div>
                <div class="resultado-item">
                    <span class="label">📐 Altura</span>
                    <span class="valor" id="resultadoAltura">-</span>
                </div>
                <div class="resultado-item">
                    <span class="label"><i class="fas fa-arrows-alt-h"></i> Perímetro</span>
                    <span class="valor" id="resultadoPerimetro">-</span>
                </div>
                <div class="resultado-item">
                    <span class="label"><i class="fas fa-vector-square"></i> Área</span>
                    <span class="valor" id="resultadoArea">-</span>
                </div>
            </div>
        </section>

        <!-- ====== FOOTER ====== -->
        <footer class="footer">
            <p>
                ✨ Hecho con <i class="fas fa-heart"></i> y magia geométrica ✨
            </p>
            <p style="color: #6a5a7a; font-size: 0.8rem; margin-top: 5px;">
                Ejercicio 01 - Rectángulo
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

        // ====== FUNCIONES DE LA CALCULADORA ======
        function calcularRectangulo() {
            const base = parseFloat(document.getElementById('base').value);
            const altura = parseFloat(document.getElementById('altura').value);

            // Validar que los campos no estén vacíos
            if (isNaN(base) || isNaN(altura)) {
                alert('⚠️ Por favor, ingresa valores válidos para la base y la altura.');
                return;
            }

            // Validar que los valores sean positivos
            if (base <= 0 || altura <= 0) {
                alert('⚠️ La base y la altura deben ser mayores a 0.');
                return;
            }

            // Calcular
            const perimetro = 2 * (base + altura);
            const area = base * altura;

            // Mostrar resultados
            document.getElementById('resultadoBase').textContent = base + ' unidades';
            document.getElementById('resultadoAltura').textContent = altura + ' unidades';
            document.getElementById('resultadoPerimetro').textContent = perimetro + ' unidades';
            document.getElementById('resultadoArea').textContent = area + ' unidades²';

            // Mostrar el contenedor de resultados
            const resultadosDiv = document.getElementById('resultados');
            resultadosDiv.classList.add('visible');

            // Efecto de celebración
            console.log('✨ Cálculo realizado con éxito ✨');
        }

        function limpiarCampos() {
            document.getElementById('base').value = '';
            document.getElementById('altura').value = '';
            
            document.getElementById('resultadoBase').textContent = '-';
            document.getElementById('resultadoAltura').textContent = '-';
            document.getElementById('resultadoPerimetro').textContent = '-';
            document.getElementById('resultadoArea').textContent = '-';
            
            document.getElementById('resultados').classList.remove('visible');
            
            console.log('🧹 Campos limpiados');
        }

        // Permitir calcular con la tecla Enter
        document.addEventListener('keydown', function(e) {
            if (e.key === 'Enter') {
                const base = document.getElementById('base');
                const altura = document.getElementById('altura');
                if (document.activeElement === base || document.activeElement === altura) {
                    calcularRectangulo();
                }
            }
        });

        console.log('✨ Ejercicio 01 - Rectángulo cargado correctamente ✨');
    </script>

    <footer class="site-footer">
        ✨ Semana 1 · Shirley Yahana Pérez Ramos · <a href="../../index.jsp">Ver portafolio completo</a> ✨
    </footer>
</body>
</html>