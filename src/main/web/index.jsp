<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, java.util.*" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Shirley Perez Ramos ✨ FullCode</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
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
            overflow-x: hidden;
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

        /* Partículas mágicas */
        .magic-particles {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            pointer-events: none;
            z-index: 0;
        }

        /* Header */
        .hero {
            text-align: center;
            padding: 60px 20px 40px;
            position: relative;
        }

        .profile-pic {
            width: 150px;
            height: 150px;
            border-radius: 50%;
            border: 3px solid var(--primary);
            box-shadow: 0 0 30px rgba(247, 37, 133, 0.3);
            margin: 0 auto 20px;
            background: var(--gradient);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 60px;
            color: white;
            animation: float 3s ease-in-out infinite;
        }

        @keyframes float {
            0%, 100% { transform: translateY(0); }
            50% { transform: translateY(-10px); }
        }

        .hero h1 {
            font-size: 3rem;
            background: var(--gradient);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            margin-bottom: 10px;
            text-shadow: none;
        }

        .hero .subtitle {
            font-size: 1.4rem;
            color: #b5179e;
            font-weight: 300;
            margin-bottom: 15px;
            letter-spacing: 2px;
        }

        .hero p {
            max-width: 600px;
            margin: 0 auto;
            color: #d0b8e0;
            font-size: 1.1rem;
            line-height: 1.8;
        }

        .stats {
            display: flex;
            justify-content: center;
            gap: 40px;
            margin-top: 30px;
            flex-wrap: wrap;
        }

        .stat-item {
            text-align: center;
        }

        .stat-item i {
            font-size: 2rem;
            color: var(--primary);
            margin-bottom: 5px;
        }

        .stat-item .number {
            font-size: 2.2rem;
            font-weight: bold;
            background: var(--gradient);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .stat-item .label {
            font-size: 0.9rem;
            color: #b8a0c8;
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

/* Logo */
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

/* Menú de navegación */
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

/* Efecto hover */
.nav-link:hover {
    color: #f8f0fc;
    background: rgba(247, 37, 133, 0.1);
    transform: translateY(-2px);
}

.nav-link:hover i {
    transform: scale(1.2) rotate(-5deg);
}

/* Efecto activo */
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

/* Botón toggle para móvil */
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

/* Efecto de línea decorativa en el menú */
.nav-link::before {
    content: '';
    position: absolute;
    top: 0;
    left: 50%;
    transform: translateX(-50%);
    width: 0;
    height: 3px;
    background: var(--gradient);
    border-radius: 0 0 3px 3px;
    transition: width 0.3s ease;
}

.nav-link:hover::before {
    width: 60%;
}

.nav-link.active::before {
    width: 60%;
}

/* ====== RESPONSIVE MENÚ ====== */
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

    /* Ajuste del padding del body para el menú fijo */
    body {
        padding-top: 70px;
    }
}

/* Scrollbar personalizada */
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

        /* Secciones */
        .section {
            background: rgba(255, 255, 255, 0.03);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 40px;
            margin-bottom: 40px;
            border: 1px solid rgba(247, 37, 133, 0.1);
            transition: transform 0.3s ease;
        }

        .section:hover {
            transform: translateY(-5px);
        }

        .section-title {
            font-size: 2rem;
            margin-bottom: 30px;
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .section-title i {
            color: var(--primary);
            font-size: 2rem;
        }

        /* Habilidades */
        .skills-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(150px, 1fr));
            gap: 20px;
        }

        .skill-item {
            background: rgba(247, 37, 133, 0.05);
            padding: 20px;
            border-radius: 15px;
            text-align: center;
            border: 1px solid rgba(247, 37, 133, 0.1);
            transition: all 0.3s ease;
        }

        .skill-item:hover {
            background: rgba(247, 37, 133, 0.1);
            transform: scale(1.05);
            border-color: var(--primary);
        }

        .skill-item i {
            font-size: 2.5rem;
            color: var(--primary);
            margin-bottom: 10px;
        }

        .skill-item .skill-name {
            font-size: 0.9rem;
            font-weight: 500;
        }

        .skill-bar {
            width: 100%;
            height: 4px;
            background: rgba(255,255,255,0.1);
            border-radius: 2px;
            margin-top: 10px;
            overflow: hidden;
        }

        .skill-bar-fill {
            height: 100%;
            background: var(--gradient);
            border-radius: 2px;
            transition: width 1s ease;
        }

        /* Proyectos */
        .projects-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 25px;
        }

        .project-card {
            background: rgba(255, 255, 255, 0.05);
            border-radius: 15px;
            padding: 25px;
            border: 1px solid rgba(247, 37, 133, 0.1);
            transition: all 0.3s ease;
        }

        .project-card:hover {
            transform: translateY(-5px) scale(1.02);
            box-shadow: 0 10px 30px rgba(247, 37, 133, 0.15);
            border-color: var(--primary);
        }

        .project-card .week-badge {
            display: inline-block;
            background: var(--gradient);
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 0.8rem;
            margin-bottom: 10px;
        }

        .project-card h3 {
            font-size: 1.3rem;
            margin-bottom: 10px;
            color: #f8f0fc;
        }

        .project-card p {
            color: #b8a0c8;
            font-size: 0.95rem;
            margin-bottom: 15px;
        }

        .project-card .tech-tag {
            display: inline-block;
            background: rgba(247, 37, 133, 0.15);
            padding: 3px 10px;
            border-radius: 12px;
            font-size: 0.8rem;
            color: var(--primary);
            margin-right: 5px;
        }
        
        /* Estilos para los botones de proyectos */
.project-buttons {
    display: flex;
    gap: 12px;
    margin-top: 18px;
    flex-wrap: wrap;
}

.btn-ingresar,
.btn-manual {
    display: inline-flex;
    align-items: center;
    gap: 8px;
    padding: 10px 22px;
    border-radius: 25px;
    font-size: 0.9rem;
    font-weight: 600;
    text-decoration: none;
    transition: all 0.3s ease;
    cursor: pointer;
    border: none;
}

/* Botón INGRESAR */
.btn-ingresar {
    background: var(--gradient);
    color: white;
    box-shadow: 0 4px 15px rgba(247, 37, 133, 0.3);
}

.btn-ingresar:hover {
    transform: translateY(-3px) scale(1.05);
    box-shadow: 0 6px 25px rgba(247, 37, 133, 0.5);
}

.btn-ingresar:active {
    transform: scale(0.95);
}

/* Botón MANUAL */
.btn-manual {
    background: rgba(247, 37, 133, 0.1);
    color: #f8f0fc;
    border: 2px solid rgba(247, 37, 133, 0.3);
    backdrop-filter: blur(5px);
}

.btn-manual:hover {
    background: rgba(247, 37, 133, 0.2);
    border-color: var(--primary);
    transform: translateY(-3px) scale(1.05);
    box-shadow: 0 6px 25px rgba(247, 37, 133, 0.2);
}

.btn-manual:active {
    transform: scale(0.95);
}

/* Responsive para botones */
@media (max-width: 480px) {
    .project-buttons {
        flex-direction: column;
        gap: 10px;
    }
    
    .btn-ingresar,
    .btn-manual {
        justify-content: center;
        width: 100%;
        padding: 12px 20px;
    }
}

        /* Formulario de contacto */
        .contact-form input,
        .contact-form textarea {
            width: 100%;
            padding: 12px 16px;
            margin-bottom: 15px;
            background: rgba(255,255,255,0.05);
            border: 1px solid rgba(247, 37, 133, 0.2);
            border-radius: 10px;
            color: white;
            font-size: 1rem;
            transition: all 0.3s ease;
        }

        .contact-form input:focus,
        .contact-form textarea:focus {
            outline: none;
            border-color: var(--primary);
            box-shadow: 0 0 20px rgba(247, 37, 133, 0.1);
        }

        .contact-form textarea {
            min-height: 120px;
            resize: vertical;
        }

        .btn-magic {
            background: var(--gradient);
            color: white;
            border: none;
            padding: 14px 40px;
            border-radius: 30px;
            font-size: 1.1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 5px 20px rgba(247, 37, 133, 0.3);
        }

        .btn-magic:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 30px rgba(247, 37, 133, 0.5);
        }

        /* Footer */
        .footer {
            text-align: center;
            padding: 30px 0;
            border-top: 1px solid rgba(247, 37, 133, 0.1);
            margin-top: 40px;
        }

        .social-links {
            display: flex;
            justify-content: center;
            gap: 20px;
            margin-top: 15px;
        }

        .social-links a {
            color: #b8a0c8;
            font-size: 1.5rem;
            transition: all 0.3s ease;
        }

        .social-links a:hover {
            color: var(--primary);
            transform: translateY(-3px) scale(1.1);
        }

        /* Responsive */
        @media (max-width: 768px) {
            .hero h1 {
                font-size: 2rem;
            }

            .stats {
                gap: 20px;
            }

            .stat-item .number {
                font-size: 1.8rem;
            }

            .section {
                padding: 25px;
            }

            .projects-grid {
                grid-template-columns: 1fr;
            }

            .skills-grid {
                grid-template-columns: repeat(2, 1fr);
            }
        }

        /* Animaciones al hacer scroll */
        .animate-on-scroll {
            opacity: 0;
            transform: translateY(30px);
            transition: all 0.6s ease;
        }

        .animate-on-scroll.visible {
            opacity: 1;
            transform: translateY(0);
        }
    </style>
</head>
<body>
    <div class="stars"></div>
    <div class="magic-particles"></div>
    <!-- Menu -->
    <body>
    <div class="stars"></div>
    <div class="magic-particles"></div>

    <!-- ====== MENÚ DE NAVEGACIÓN ====== -->
    <nav class="navbar">
        <div class="nav-container">
            <div class="nav-logo">
                <a href="#">
                    <i class="fas fa-hat-wizard"></i>
                    <span>Shirley.dev</span>
                </a>
            </div>
            
            <button class="nav-toggle" aria-label="Abrir menú">
                <i class="fas fa-bars"></i>
            </button>
            
            <ul class="nav-menu">
                <li><a href="#inicio" class="nav-link active">
                    <i class="fas fa-home"></i> Inicio
                </a></li>
                <li><a href="#sobre-mi" class="nav-link">
                    <i class="fas fa-user-astronaut"></i> Sobre Mí
                </a></li>
                <li><a href="#habilidades" class="nav-link">
                    <i class="fas fa-hat-wizard"></i> Habilidades
                </a></li>
                <li><a href="#proyectos" class="nav-link">
                    <i class="fas fa-book-sparkles"></i> Proyectos
                </a></li>
                <li><a href="#contacto" class="nav-link">
                    <i class="fas fa-envelope"></i> Contacto
                </a></li>
            </ul>
        </div>
    </nav>
    <!-- ====== FIN MENÚ ====== -->

    

    <div class="container">
        <!-- Hero -->
        <section class="hero">
            <div class="profile-pic">
                <i class="fas fa-user-astronaut"></i>
            </div>
            <h1>✦ Shirley Perez Ramos ✦</h1>
            <p class="subtitle">🌸 FullCode & Desarrolladora Web</p>
            <p>No nací con poderes mágicos, pero descubrí que el código es mi varita mágica. Cada línea de código es un hechizo que transforma ideas en experiencias digitales extraordinarias.</p>

            <div class="stats">
                <div class="stat-item">
                    <i class="fas fa-calendar-alt"></i>
                    <div class="number">16</div>
                    <div class="label">Semanas de Entrenamiento</div>
                </div>
                <div class="stat-item">
                    <i class="fas fa-project-diagram"></i>
                    <div class="number">96+</div>
                    <div class="label">Proyectos </div>
                </div>
                <div class="stat-item">
                    <i class="fas fa-star"></i>
                    <div class="number">100%</div>
                    <div class="label">FullCode</div>
                </div>
            </div>
        </section>

        <!-- Sobre Mí -->
        <section class="section animate-on-scroll" id="sobre-mi">
            <div class="section-title">
                <i class="fas fa-wand-magic-sparkles"></i>
                <span>Sobre Mí</span>
            </div>
            <p style="font-size: 1.1rem; color: #d0b8e0; max-width: 800px;">
                Soy una apasionada del diseño y desarrollo web. Mi enfoque combina la estética visual con la funcionalidad, creando interfaces que no solo son hermosas sino también intuitivas y accesibles. Me especializo en frontend, pero me encanta explorar todo el ecosistema del desarrollo web.
            </p>
            <div style="margin-top: 20px; display: flex; flex-wrap: wrap; gap: 15px;">
                <span style="background: rgba(247,37,133,0.1); padding: 8px 16px; border-radius: 20px; border: 1px solid rgba(247,37,133,0.2);">
                    <i class="fas fa-map-pin" style="color: var(--primary);"></i> Huancayo - Perú
                </span>
                <span style="background: rgba(247,37,133,0.1); padding: 8px 16px; border-radius: 20px; border: 1px solid rgba(247,37,133,0.2);">
                    <i class="fas fa-envelope" style="color: var(--primary);"></i> Shirleypr@email.com
                </span>
                <span style="background: rgba(247,37,133,0.1); padding: 8px 16px; border-radius: 20px; border: 1px solid rgba(247,37,133,0.2);">
                    <i class="fas fa-code" style="color: var(--primary);"></i> Frontend Developer
                </span>
            </div>
        </section>

        <!-- Habilidades -->
        <section class="section animate-on-scroll" id="habilidades">
            <div class="section-title">
                <i class="fas fa-hat-wizard"></i>
                <span>Mis capacidades</span>
            </div>
            <div class="skills-grid">
                <div class="skill-item">
                    <i class="fab fa-html5"></i>
                    <div class="skill-name">HTML5</div>
                    <div class="skill-bar"><div class="skill-bar-fill" style="width: 95%;"></div></div>
                </div>
                <div class="skill-item">
                    <i class="fab fa-css3-alt"></i>
                    <div class="skill-name">CSS3</div>
                    <div class="skill-bar"><div class="skill-bar-fill" style="width: 90%;"></div></div>
                </div>
                <div class="skill-item">
                    <i class="fab fa-js"></i>
                    <div class="skill-name">JavaScript</div>
                    <div class="skill-bar"><div class="skill-bar-fill" style="width: 85%;"></div></div>
                </div>
                <div class="skill-item">
                    <i class="fab fa-react"></i>
                    <div class="skill-name">React</div>
                    <div class="skill-bar"><div class="skill-bar-fill" style="width: 80%;"></div></div>
                </div>
                <div class="skill-item">
                    <i class="fas fa-wind"></i>
                    <div class="skill-name">Tailwind</div>
                    <div class="skill-bar"><div class="skill-bar-fill" style="width: 75%;"></div></div>
                </div>
                <div class="skill-item">
                    <i class="fab fa-figma"></i>
                    <div class="skill-name">Figma</div>
                    <div class="skill-bar"><div class="skill-bar-fill" style="width: 85%;"></div></div>
                </div>
                <div class="skill-item">
                    <i class="fas fa-pencil-ruler"></i>
                    <div class="skill-name">UI/UX</div>
                    <div class="skill-bar"><div class="skill-bar-fill" style="width: 88%;"></div></div>
                </div>
                <div class="skill-item">
                    <i class="fas fa-mobile-alt"></i>
                    <div class="skill-name">Responsive</div>
                    <div class="skill-bar"><div class="skill-bar-fill" style="width: 90%;"></div></div>
                </div>
            </div>
        </section>

        <!-- Proyectos -->
        <section class="section animate-on-scroll" id="proyectos">
            <div class="section-title">
                <i class="fas fa-book-sparkles"></i>
                <span>Portafolio de Entrenamiento</span>
            </div>
            <div class="projects-grid">
                <div class="project-card">
                    <span class="week-badge">Semana 01</span>
                    <h3>El Bosque Encantado</h3>
                    <p>Página web interactiva con efectos de bosque animado usando CSS puro</p>
                    <span class="tech-tag">HTML</span>
                    <span class="tech-tag">CSS</span>
                    <span class="tech-tag">JS</span>
                    <!-- BOTONES -->
                    <div class="project-buttons">
                        <a href="Semanas/Semana1/index.jsp" class="btn-ingresar">
                            <i class="fas fa-sign-in-alt"></i> Ingresar
                        </a>
                        <a href="Manuales/Manual01.pdf" class="btn-manual">
                            <i class="fas fa-book"></i> Manual
                        </a>
                    </div>
                </div>
                <div class="project-card">
                    <span class="week-badge">Semana 02</span>
                    <h3>Poción Mágica</h3>
                    <p>Generador aleatorio de recetas de pociones con JavaScript</p>
                    <span class="tech-tag">JavaScript</span>
                    <span class="tech-tag">HTML</span>
                    <span class="tech-tag">CSS</span>
                    
                    <!-- BOTONES -->
                    <div class="project-buttons">
                        <a href="Semanas/Semana2/semana2.jsp" class="btn-ingresar">
                            <i class="fas fa-sign-in-alt"></i> Ingresar
                        </a>
                        <a href="Manuales/Manual02.pdf" class="btn-manual">
                            <i class="fas fa-book"></i> Manual
                        </a>
                    </div>
                </div>
                <div class="project-card">
                    <span class="week-badge">Semana 03</span>
                    <h3>Cristales de Energía</h3>
                    <p>Dashboard con animaciones de cristales usando SVG y CSS</p>
                    <span class="tech-tag">CSS</span>
                    <span class="tech-tag">SVG</span>
                    <span class="tech-tag">JS</span>
                    <!-- BOTONES -->
                    <div class="project-buttons">
                        <a href="Semanas/Semana3/semana3.jsp" class="btn-ingresar">
                            <i class="fas fa-sign-in-alt"></i> Ingresar
                        </a>
                        <a href="Manuales/Manual03.pdf" class="btn-manual">
                            <i class="fas fa-book"></i> Manual
                        </a>
                    </div>
                </div>
                <div class="project-card">
                    <span class="week-badge">Semana 04</span>
                    <h3>Hechizo de Conversión</h3>
                    <p>Convertidor de unidades con temática de alquimia</p>
                    <span class="tech-tag">JavaScript</span>
                    <span class="tech-tag">CSS</span>
                    <!-- BOTONES -->
                    <div class="project-buttons">
                        <a href="Semanas/Semana4/semana4.jsp" class="btn-ingresar">
                            <i class="fas fa-sign-in-alt"></i> Ingresar
                        </a>
                        <a href="Manuales/Manual04.pdf" class="btn-manual">
                            <i class="fas fa-book"></i> Manual
                        </a>
                    </div>
                </div>
                <div class="project-card">
                    <span class="week-badge">Semana 05</span>
                    <h3>Grimorio Digital</h3>
                    <p>CRUD de hechizos con almacenamiento local</p>
                    <span class="tech-tag">HTML</span>
                    <span class="tech-tag">CSS</span>
                    <span class="tech-tag">JS</span>
                    <!-- BOTONES -->
                    <div class="project-buttons">
                        <a href="Semanas/Semana5/semana5.jsp" class="btn-ingresar">
                            <i class="fas fa-sign-in-alt"></i> Ingresar
                        </a>
                        <a href="Manuales/Manual05.pdf" class="btn-manual">
                            <i class="fas fa-book"></i> Manual
                        </a>
                    </div>
                </div>
                <div class="project-card">
                    <span class="week-badge">Semana 06</span>
                    <h3>Calcetines Mágicos</h3>
                    <p>E-commerce de calcetines mágicos responsivo</p>
                    <span class="tech-tag">HTML</span>
                    <span class="tech-tag">CSS</span>
                    <span class="tech-tag">Responsive</span>
                    <!-- BOTONES -->
                    <div class="project-buttons">
                        <a href="Semanas/Semana6/semana6.jsp" class="btn-ingresar">
                            <i class="fas fa-sign-in-alt"></i> Ingresar
                        </a>
                        <a href="Manuales/Manual06.pdf" class="btn-manual">
                            <i class="fas fa-book"></i> Manual
                        </a>
                    </div>
                </div>
                
                <div class="project-card">
                    <span class="week-badge">Semana 07</span>
                    <h3>El Bosque Encantado</h3>
                    <p>Página web interactiva con efectos de bosque animado usando CSS puro</p>
                    <span class="tech-tag">HTML</span>
                    <span class="tech-tag">CSS</span>
                    <span class="tech-tag">JS</span>
                    <!-- BOTONES -->
                    <div class="project-buttons">
                        <a href="Semanas/Semana7/semana7.jsp" class="btn-ingresar">
                            <i class="fas fa-sign-in-alt"></i> Ingresar
                        </a>
                        <a href="Manuales/Manual07.pdf" class="btn-manual">
                            <i class="fas fa-book"></i> Manual
                        </a>
                    </div>
                </div>
                <div class="project-card">
                    <span class="week-badge">Semana 08</span>
                    <h3>Poción Mágica</h3>
                    <p>Generador aleatorio de recetas de pociones con JavaScript</p>
                    <span class="tech-tag">JavaScript</span>
                    <span class="tech-tag">HTML</span>
                    <span class="tech-tag">CSS</span>
                    <!-- BOTONES -->
                    <div class="project-buttons">
                        <a href="Semanas/Semana8/semana8.jsp" class="btn-ingresar">
                            <i class="fas fa-sign-in-alt"></i> Ingresar
                        </a>
                        <a href="Manuales/Manual08.pdf" class="btn-manual">
                            <i class="fas fa-book"></i> Manual
                        </a>
                    </div>
                </div>
                <div class="project-card">
                    <span class="week-badge">Semana 09</span>
                    <h3>Cristales de Energía</h3>
                    <p>Dashboard con animaciones de cristales usando SVG y CSS</p>
                    <span class="tech-tag">CSS</span>
                    <span class="tech-tag">SVG</span>
                    <span class="tech-tag">JS</span>
                    <!-- BOTONES -->
                    <div class="project-buttons">
                        <a href="Semanas/Semana9/semana9.jsp" class="btn-ingresar">
                            <i class="fas fa-sign-in-alt"></i> Ingresar
                        </a>
                        <a href="Manuales/Manual09.pdf" class="btn-manual">
                            <i class="fas fa-book"></i> Manual
                        </a>
                    </div>
                </div>
                <div class="project-card">
                    <span class="week-badge">Semana 10</span>
                    <h3>Hechizo de Conversión</h3>
                    <p>Convertidor de unidades con temática de alquimia</p>
                    <span class="tech-tag">JavaScript</span>
                    <span class="tech-tag">CSS</span>
                    <!-- BOTONES -->
                    <div class="project-buttons">
                        <a href="Semanas/Semana10/semana10.jsp" class="btn-ingresar">
                            <i class="fas fa-sign-in-alt"></i> Ingresar
                        </a>
                        <a href="Manuales/Manual10.pdf" class="btn-manual">
                            <i class="fas fa-book"></i> Manual
                        </a>
                    </div>
                </div>
                <div class="project-card">
                    <span class="week-badge">Semana 11</span>
                    <h3>Grimorio Digital</h3>
                    <p>CRUD de hechizos con almacenamiento local</p>
                    <span class="tech-tag">HTML</span>
                    <span class="tech-tag">CSS</span>
                    <span class="tech-tag">JS</span>
                    <!-- BOTONES -->
                    <div class="project-buttons">
                        <a href="Semanas/Semana11/semana11.jsp" class="btn-ingresar">
                            <i class="fas fa-sign-in-alt"></i> Ingresar
                        </a>
                        <a href="Manuales/Manual11.pdf" class="btn-manual">
                            <i class="fas fa-book"></i> Manual
                        </a>
                    </div>
                </div>
                <div class="project-card">
                    <span class="week-badge">Semana 12</span>
                    <h3>Calcetines Mágicos</h3>
                    <p>E-commerce de calcetines mágicos responsivo</p>
                    <span class="tech-tag">HTML</span>
                    <span class="tech-tag">CSS</span>
                    <span class="tech-tag">Responsive</span>
                    <!-- BOTONES -->
                    <div class="project-buttons">
                        <a href="Semanas/Semana12/semana12.jsp" class="btn-ingresar">
                            <i class="fas fa-sign-in-alt"></i> Ingresar
                        </a>
                        <a href="Manuales/Manual12.pdf" class="btn-manual">
                            <i class="fas fa-book"></i> Manual
                        </a>
                    </div>
                </div>
                
                <div class="project-card">
                    <span class="week-badge">Semana 13</span>
                    <h3>El Bosque Encantado</h3>
                    <p>Página web interactiva con efectos de bosque animado usando CSS puro</p>
                    <span class="tech-tag">HTML</span>
                    <span class="tech-tag">CSS</span>
                    <span class="tech-tag">JS</span>
                    <!-- BOTONES -->
                    <div class="project-buttons">
                        <a href="Semanas/Semana13/semana13.jsp" class="btn-ingresar">
                            <i class="fas fa-sign-in-alt"></i> Ingresar
                        </a>
                        <a href="Manuales/Manual13.pdf" class="btn-manual">
                            <i class="fas fa-book"></i> Manual
                        </a>
                    </div>
                </div>
                <div class="project-card">
                    <span class="week-badge">Semana 14</span>
                    <h3>Poción Mágica</h3>
                    <p>Generador aleatorio de recetas de pociones con JavaScript</p>
                    <span class="tech-tag">JavaScript</span>
                    <span class="tech-tag">HTML</span>
                    <span class="tech-tag">CSS</span>
                    <!-- BOTONES -->
                    <div class="project-buttons">
                        <a href="Semanas/Semana14/login.jsp" class="btn-ingresar">
                            <i class="fas fa-sign-in-alt"></i> Ingresar
                        </a>
                        <a href="Manuales/Manual14.pdf" class="btn-manual">
                            <i class="fas fa-book"></i> Manual
                        </a>
                    </div>
                </div>
                
                
                
            </div>
        </section>

        <!-- Contacto -->
        <section class="section animate-on-scroll" id="contacto">
            <div class="section-title">
                <i class="fas fa-paper-plane"></i>
                <span>Envía un Mensaje</span>
            </div>
            <form class="contact-form" action="send-message.jsp" method="POST">
                <input type="text" name="nombre" placeholder="✨ Tu nombre mágico" required>
                <input type="email" name="email" placeholder="📧 Tu correo electrónico" required>
                <input type="text" name="asunto" placeholder="🔮 Asunto del mensaje" required>
                <textarea name="mensaje" placeholder="✍️ Escribe tu mensaje aquí..." required></textarea>
                <button type="submit" class="btn-magic">
                    <i class="fas fa-paper-plane"></i> Enviar
                </button>
            </form>
        </section>

        <!-- Footer -->
        <footer class="footer">
            <p style="color: #b8a0c8;">✨ Hecho con <i class="fas fa-heart" style="color: var(--primary);"></i> y mucha magia digital ✨</p>
            <div class="social-links">
                <a href="#" aria-label="GitHub"><i class="fab fa-github"></i></a>
                <a href="#" aria-label="LinkedIn"><i class="fab fa-linkedin-in"></i></a>
                <a href="#" aria-label="Instagram"><i class="fab fa-instagram"></i></a>
                <a href="#" aria-label="Twitter"><i class="fab fa-twitter"></i></a>
            </div>
            <p style="font-size: 0.8rem; color: #6a5a7a; margin-top: 15px;">&copy; 2026 Shirley Peres Ramos - Todos los derechos reservados</p>
        </footer>
    </div>

    <script>
        // Animación al hacer scroll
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

        // Partículas mágicas (efecto visual)
        function createMagicParticles() {
            const container = document.querySelector('.magic-particles');
            const colors = ['#f72585', '#b5179e', '#7209b7', '#ff6b9d'];

            for (let i = 0; i < 30; i++) {
                const particle = document.createElement('div');
                particle.style.cssText = `
                    position: absolute;
                    width: ${Math.random() * 4 + 2}px;
                    height: ${Math.random() * 4 + 2}px;
                    background: ${colors[Math.floor(Math.random() * colors.length)]};
                    border-radius: 50%;
                    left: ${Math.random() * 100}%;
                    top: ${Math.random() * 100}%;
                    opacity: ${Math.random() * 0.3 + 0.1};
                    animation: floatParticle ${Math.random() * 10 + 10}s infinite linear;
                    animation-delay: ${Math.random() * 5}s;
                `;
                container.appendChild(particle);
            }
        }
        
        
    // ====== MENÚ DE NAVEGACIÓN ======
    document.addEventListener('DOMContentLoaded', function() {
        // Elementos del menú
        const navToggle = document.querySelector('.nav-toggle');
        const navMenu = document.querySelector('.nav-menu');
        const navLinks = document.querySelectorAll('.nav-link');
        const navbar = document.querySelector('.navbar');

        // Toggle del menú móvil
        navToggle.addEventListener('click', function() {
            navMenu.classList.toggle('active');
            navToggle.classList.toggle('active');
            
            // Cambiar icono
            const icon = navToggle.querySelector('i');
            if (navMenu.classList.contains('active')) {
                icon.classList.remove('fa-bars');
                icon.classList.add('fa-times');
            } else {
                icon.classList.remove('fa-times');
                icon.classList.add('fa-bars');
            }
        });

        // Cerrar menú al hacer clic en un enlace
        navLinks.forEach(link => {
            link.addEventListener('click', function(e) {
                // Cerrar menú en móvil
                navMenu.classList.remove('active');
                navToggle.classList.remove('active');
                const icon = navToggle.querySelector('i');
                icon.classList.remove('fa-times');
                icon.classList.add('fa-bars');

                // Remover clase active de todos
                navLinks.forEach(l => l.classList.remove('active'));
                // Agregar clase active al clicado
                this.classList.add('active');

                // Scroll suave
                const targetId = this.getAttribute('href');
                if (targetId && targetId.startsWith('#')) {
                    e.preventDefault();
                    const target = document.querySelector(targetId);
                    if (target) {
                        const offsetTop = target.offsetTop - 80;
                        window.scrollTo({
                            top: offsetTop,
                            behavior: 'smooth'
                        });
                    }
                }
            });
        });

        // Efecto de scroll en navbar
        window.addEventListener('scroll', function() {
            if (window.scrollY > 50) {
                navbar.classList.add('scrolled');
            } else {
                navbar.classList.remove('scrolled');
            }

            // Marcar enlace activo según scroll
            const sections = document.querySelectorAll('section[id]');
            sections.forEach(section => {
                const sectionTop = section.offsetTop - 100;
                const sectionBottom = sectionTop + section.offsetHeight;
                const scrollPosition = window.scrollY;

                if (scrollPosition >= sectionTop && scrollPosition < sectionBottom) {
                    const id = section.getAttribute('id');
                    navLinks.forEach(link => {
                        link.classList.remove('active');
                        if (link.getAttribute('href') === '#' + id) {
                            link.classList.add('active');
                        }
                    });
                }
            });
        });

        // Cerrar menú al hacer clic fuera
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
    

    // ... resto del código existente (partículas, animaciones, etc.) ...


        // Agregar keyframe para partículas
        const style = document.createElement('style');
        style.textContent = `
            @keyframes floatParticle {
                0% { transform: translate(0, 0) scale(1); opacity: 0.1; }
                25% { transform: translate(${Math.random() * 100 - 50}px, ${Math.random() * -50}px) scale(1.2); opacity: 0.3; }
                50% { transform: translate(${Math.random() * 100 - 50}px, ${Math.random() * -100}px) scale(0.8); opacity: 0.2; }
                75% { transform: translate(${Math.random() * 100 - 50}px, ${Math.random() * -50}px) scale(1.1); opacity: 0.3; }
                100% { transform: translate(0, 0) scale(1); opacity: 0.1; }
            }
        `;
        document.head.appendChild(style);

        createMagicParticles();
    </script>
</body>
</html>