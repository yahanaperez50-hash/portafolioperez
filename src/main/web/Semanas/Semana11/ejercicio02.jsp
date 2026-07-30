<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ejercicio 02 · Distancia Euclidiana | Shirley Yahana Pérez Ramos</title>
    
    <!-- ====== FUENTES MODERNAS ====== -->
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
    <link href="https://fonts.googleapis.com/css2?family=Inter:opsz,wght@14..32,400;14..32,500;14..32,600;14..32,700;14..32,800&family=JetBrains+Mono:wght@400;500;600;700&family=Orbitron:wght@400;500;600;700;800;900&display=swap" rel="stylesheet" />
    
    <!-- ====== FONT AWESOME ====== -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" />
    
    <style>
        /* ============================================================
           ROOT · TEMA DARK TECH
           ============================================================ */
        :root {
            --bg-primary: #0a0a1a;
            --bg-secondary: #120f1f;
            --bg-card: #1a1030;
            --bg-code: #12081f;
            --text-primary: #f8f0fc;
            --text-secondary: #b8a0c8;
            --text-muted: #6a5a7a;
            --accent-cyan: #f72585;
            --accent-purple: #7209b7;
            --accent-green: #10b981;
            --accent-red: #ef4444;
            --accent-orange: #fb923c;
            --accent-gold: #facc15;
            --border-subtle: rgba(255, 255, 255, 0.05);
            --border-hover: rgba(247, 37, 133, 0.25);
            --shadow-card: 0 12px 40px rgba(0, 0, 0, 0.6);
            --shadow-glow: 0 0 40px rgba(247, 37, 133, 0.08);
            --radius: 16px;
            --radius-sm: 10px;
            --font-sans: 'Inter', -apple-system, BlinkMacSystemFont, sans-serif;
            --font-mono: 'JetBrains Mono', 'Fira Code', monospace;
            --font-tech: 'Orbitron', 'Inter', monospace;
            --transition: all 0.3s cubic-bezier(0.25, 0.46, 0.45, 0.94);
        }

        /* ============================================================
           RESET & BASE
           ============================================================ */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: var(--font-sans);
            background: var(--bg-primary);
            color: var(--text-primary);
            min-height: 100vh;
            position: relative;
        }

        /* ============================================================
           FONDO
           ============================================================ */
        .bg-container {
            position: fixed;
            inset: 0;
            z-index: 0;
            pointer-events: none;
            background: 
                radial-gradient(ellipse at 20% 50%, rgba(247, 37, 133, 0.03) 0%, transparent 60%),
                radial-gradient(ellipse at 80% 20%, rgba(114, 9, 183, 0.02) 0%, transparent 50%),
                var(--bg-primary);
        }

        .bg-container .grid {
            position: absolute;
            inset: 0;
            background-image: 
                linear-gradient(rgba(255, 255, 255, 0.01) 1px, transparent 1px),
                linear-gradient(90deg, rgba(255, 255, 255, 0.01) 1px, transparent 1px);
            background-size: 60px 60px;
            opacity: 0.3;
        }

        /* ============================================================
           SIDEBAR
           ============================================================ */
        .tech-sidebar {
            position: fixed;
            top: 0;
            left: 0;
            height: 100vh;
            width: 70px;
            background: var(--bg-secondary);
            border-right: 1px solid var(--border-subtle);
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: space-between;
            padding: 20px 0;
            z-index: 100;
            transition: var(--transition);
        }

        .tech-sidebar:hover {
            width: 200px;
            background: rgba(18, 15, 31, 0.98);
            backdrop-filter: blur(10px);
        }

        .tech-sidebar:hover .nav-text {
            opacity: 1;
            width: auto;
        }

        .sidebar-logo {
            font-family: var(--font-tech);
            font-size: 0.6rem;
            color: var(--accent-cyan);
            opacity: 0.3;
            letter-spacing: 3px;
            text-transform: uppercase;
            writing-mode: vertical-rl;
            margin-bottom: 20px;
        }

        .nav-items {
            display: flex;
            flex-direction: column;
            gap: 12px;
            flex: 1;
            padding-top: 20px;
        }

        .nav-item {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 10px 12px;
            border-radius: var(--radius-sm);
            color: var(--text-muted);
            text-decoration: none;
            transition: var(--transition);
            white-space: nowrap;
            overflow: hidden;
            width: 100%;
        }

        .nav-item i {
            font-size: 1.1rem;
            min-width: 24px;
            text-align: center;
            color: var(--text-muted);
            transition: var(--transition);
        }

        .nav-item:hover {
            background: rgba(247, 37, 133, 0.04);
            color: var(--accent-cyan);
        }

        .nav-item:hover i {
            color: var(--accent-cyan);
        }

        .nav-item.active {
            background: rgba(247, 37, 133, 0.06);
            color: var(--accent-cyan);
            border-left: 2px solid var(--accent-cyan);
        }

        .nav-item.active i {
            color: var(--accent-cyan);
        }

        .nav-text {
            opacity: 0;
            width: 0;
            overflow: hidden;
            transition: var(--transition);
            font-size: 0.8rem;
            font-weight: 500;
        }

        .sidebar-footer {
            font-family: var(--font-mono);
            font-size: 0.7rem;
            color: var(--text-muted);
            opacity: 0.2;
            writing-mode: vertical-rl;
            letter-spacing: 2px;
        }

        /* ============================================================
           MAIN CONTENT
           ============================================================ */
        .main-content {
            margin-left: 70px;
            position: relative;
            z-index: 1;
            min-height: 100vh;
        }

        /* ============================================================
           BACK NAV
           ============================================================ */
        .back-nav {
            position: fixed;
            top: 30px;
            left: 100px;
            z-index: 50;
        }

        .back-nav a {
            display: inline-flex;
            align-items: center;
            gap: 10px;
            padding: 10px 20px;
            background: rgba(18, 15, 31, 0.8);
            border: 1px solid var(--border-subtle);
            border-radius: 40px;
            color: var(--text-secondary);
            text-decoration: none;
            font-size: 0.8rem;
            font-weight: 500;
            transition: var(--transition);
            backdrop-filter: blur(10px);
        }

        .back-nav a:hover {
            border-color: var(--accent-cyan);
            color: var(--accent-cyan);
            transform: translateX(-3px);
            box-shadow: 0 0 30px rgba(247, 37, 133, 0.05);
        }

        /* ============================================================
           HERO
           ============================================================ */
        .hero {
            min-height: 30vh;
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
            padding: 80px 40px 30px;
            position: relative;
        }

        .hero-number {
            font-family: var(--font-tech);
            font-size: 8rem;
            font-weight: 900;
            color: var(--accent-cyan);
            opacity: 0.06;
            line-height: 1;
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            z-index: 0;
            letter-spacing: -8px;
        }

        .hero-content {
            position: relative;
            z-index: 1;
        }

        .hero-badge {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 6px 18px;
            background: rgba(247, 37, 133, 0.04);
            border: 1px solid rgba(247, 37, 133, 0.08);
            border-radius: 40px;
            color: var(--accent-cyan);
            font-family: var(--font-mono);
            font-size: 0.7rem;
            letter-spacing: 3px;
            text-transform: uppercase;
            margin-bottom: 16px;
        }

        .hero-title {
            font-family: var(--font-tech);
            font-size: clamp(1.8rem, 4vw, 3rem);
            font-weight: 900;
            background: linear-gradient(135deg, var(--accent-cyan), var(--accent-purple));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            letter-spacing: 6px;
            margin-bottom: 10px;
            position: relative;
            z-index: 1;
        }

        .hero-subtitle {
            color: var(--text-secondary);
            font-size: 1rem;
            max-width: 550px;
            margin: 0 auto;
            line-height: 1.8;
            position: relative;
            z-index: 1;
        }

        .hero-subtitle strong {
            color: var(--accent-cyan);
            -webkit-text-fill-color: var(--accent-cyan);
        }

        .hero-subtitle .highlight-math {
            color: var(--accent-purple);
            -webkit-text-fill-color: var(--accent-purple);
        }

        /* ============================================================
           DIVIDER
           ============================================================ */
        .divider {
            max-width: 800px;
            margin: 0 auto;
            border: none;
            height: 1px;
            background: linear-gradient(90deg, transparent, var(--border-subtle), transparent);
        }

        /* ============================================================
           EJERCICIOS GRID
           ============================================================ */
        .ejercicios-grid {
            display: grid;
            grid-template-columns: 1fr;
            gap: 35px;
            padding: 40px 30px 60px;
            max-width: 700px;
            margin: 0 auto;
        }

        /* ============================================================
           CARTA (EJERCICIO CARD)
           ============================================================ */
        .carta-maldita {
            background: var(--bg-card);
            border: 1px solid var(--border-subtle);
            border-radius: var(--radius);
            padding: 0;
            position: relative;
            overflow: hidden;
            transition: var(--transition);
            display: flex;
            flex-direction: column;
        }

        .carta-maldita::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 2px;
            background: linear-gradient(90deg, var(--accent-purple), var(--accent-cyan));
            transform: scaleX(0);
            transition: transform 0.5s ease;
        }

        .carta-maldita:hover::before {
            transform: scaleX(1);
        }

        .carta-maldita:hover {
            transform: translateY(-8px);
            border-color: var(--border-hover);
            box-shadow: var(--shadow-glow);
        }

        .carta-header {
            padding: 30px 28px 20px;
            position: relative;
        }

        .dificultad {
            position: absolute;
            top: 18px;
            right: 20px;
            padding: 4px 14px;
            border-radius: 40px;
            font-family: var(--font-mono);
            font-size: 0.6rem;
            letter-spacing: 1px;
            text-transform: uppercase;
            font-weight: 600;
        }

        .dif-intermedio {
            background: rgba(251, 146, 60, 0.08);
            border: 1px solid rgba(251, 146, 60, 0.15);
            color: var(--accent-orange);
        }

        .carta-icono {
            width: 56px;
            height: 56px;
            border-radius: var(--radius-sm);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
            margin-bottom: 16px;
        }

        .icono-distancia {
            background: linear-gradient(135deg, rgba(114, 9, 183, 0.1), rgba(247, 37, 133, 0.05));
            color: var(--accent-purple);
        }

        .carta-titulo {
            font-family: var(--font-sans);
            font-size: 1.2rem;
            font-weight: 700;
            color: var(--text-primary);
            margin-bottom: 6px;
            letter-spacing: -0.3px;
        }

        .carta-desc {
            color: var(--text-muted);
            font-size: 0.85rem;
            line-height: 1.6;
        }

        .carta-desc strong {
            color: var(--accent-cyan);
            font-weight: 600;
        }

        .carta-desc .method {
            color: var(--accent-purple);
            font-family: var(--font-mono);
        }

        .carta-body {
            padding: 0 28px 30px;
            flex: 1;
        }

        /* ============================================================
           FORMULARIO
           ============================================================ */
        .form-group {
            margin-bottom: 12px;
        }

        .form-group label {
            display: block;
            color: var(--text-muted);
            font-size: 0.65rem;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            margin-bottom: 4px;
        }

        .form-group label i {
            color: var(--accent-cyan);
            opacity: 0.3;
            margin-right: 4px;
        }

        .form-group input {
            width: 100%;
            padding: 10px 14px;
            background: var(--bg-code);
            border: 1px solid var(--border-subtle);
            border-radius: var(--radius-sm);
            color: var(--text-primary);
            font-size: 0.9rem;
            font-family: var(--font-sans);
            transition: var(--transition);
            outline: none;
        }

        .form-group input:focus {
            border-color: var(--accent-cyan);
            box-shadow: 0 0 0 3px rgba(247, 37, 133, 0.04);
        }

        .form-group input::placeholder {
            color: var(--text-muted);
            opacity: 0.3;
            font-size: 0.8rem;
        }

        .puntos-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 16px;
            margin-bottom: 16px;
        }

        .punto-grupo {
            padding: 16px;
            background: rgba(0, 0, 0, 0.15);
            border-radius: var(--radius-sm);
            border: 1px solid var(--border-subtle);
            transition: var(--transition);
        }

        .punto-grupo:hover {
            border-color: var(--border-hover);
        }

        .punto-titulo {
            font-family: var(--font-mono);
            font-size: 0.65rem;
            font-weight: 600;
            color: var(--accent-purple);
            letter-spacing: 1px;
            text-transform: uppercase;
            margin-bottom: 10px;
            text-align: center;
        }

        .punto-titulo i {
            margin-right: 6px;
            opacity: 0.4;
        }

        .coordenadas-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 10px;
        }

        .btn-lanzar {
            width: 100%;
            padding: 14px;
            border: none;
            border-radius: var(--radius-sm);
            font-family: var(--font-sans);
            font-size: 0.85rem;
            font-weight: 700;
            cursor: pointer;
            transition: var(--transition);
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }

        .btn-distancia {
            background: linear-gradient(135deg, var(--accent-purple), var(--accent-cyan));
            color: #0a0a1a;
        }

        .btn-distancia:hover {
            transform: translateY(-2px);
            box-shadow: 0 0 40px rgba(114, 9, 183, 0.15);
        }

        .btn-distancia:active {
            transform: translateY(0);
        }

        /* ============================================================
           RESULTADOS
           ============================================================ */
        .resultado-caja {
            margin-top: 18px;
            padding: 22px;
            border-radius: var(--radius-sm);
            text-align: center;
            animation: aparecer 0.5s ease;
        }

        @keyframes aparecer {
            from { opacity: 0; transform: translateY(16px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .resultado-label {
            font-size: 0.65rem;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 1px;
            color: var(--text-muted);
            margin-bottom: 8px;
        }

        .res-distancia {
            background: rgba(114, 9, 183, 0.04);
            border: 1px solid rgba(114, 9, 183, 0.08);
        }

        .formula-display {
            font-family: var(--font-mono);
            font-size: 0.8rem;
            color: var(--text-secondary);
            padding: 8px 14px;
            background: rgba(0, 0, 0, 0.2);
            border-radius: var(--radius-sm);
            border: 1px solid var(--border-subtle);
            margin-bottom: 12px;
        }

        .resultado-valor {
            font-family: var(--font-mono);
            font-size: 2.2rem;
            font-weight: 700;
            color: var(--accent-purple);
            margin-bottom: 12px;
        }

        .puntos-resultado {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 10px;
        }

        .punto-res {
            padding: 12px;
            background: rgba(0, 0, 0, 0.2);
            border-radius: var(--radius-sm);
            border: 1px solid var(--border-subtle);
            transition: var(--transition);
        }

        .punto-res:hover {
            border-color: var(--border-hover);
        }

        .punto-res .punto-label {
            font-size: 0.55rem;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            color: var(--text-muted);
            font-family: var(--font-mono);
            margin-bottom: 3px;
        }

        .punto-res .punto-valor {
            font-family: var(--font-mono);
            font-size: 1rem;
            font-weight: 700;
            color: var(--accent-cyan);
        }

        .resultado-detalles {
            font-family: var(--font-mono);
            font-size: 0.75rem;
            color: var(--text-muted);
            opacity: 0.6;
            margin-top: 12px;
        }

        .resultado-detalles strong {
            color: var(--accent-orange);
            opacity: 1;
        }

        /* ============================================================
           ERROR
           ============================================================ */
        .error-msg {
            margin-top: 16px;
            padding: 12px 16px;
            background: rgba(239, 68, 68, 0.04);
            border: 1px solid rgba(239, 68, 68, 0.08);
            border-radius: var(--radius-sm);
            color: var(--accent-red);
            font-size: 0.85rem;
            display: flex;
            align-items: center;
            gap: 10px;
            animation: shake 0.4s ease;
        }

        .error-msg i {
            font-size: 0.9rem;
        }

        @keyframes shake {
            0%, 100% { transform: translateX(0); }
            20% { transform: translateX(-5px); }
            40% { transform: translateX(5px); }
            60% { transform: translateX(-3px); }
            80% { transform: translateX(3px); }
        }

        /* ============================================================
           FOOTER
           ============================================================ */
        .footer-tech {
            text-align: center;
            padding: 30px 40px;
            border-top: 1px solid var(--border-subtle);
            color: var(--text-muted);
            font-size: 0.7rem;
            font-family: var(--font-mono);
            margin-left: 70px;
        }

        .footer-tech p {
            margin: 4px 0;
            line-height: 1.6;
        }

        .footer-tech .mark {
            opacity: 0.3;
            letter-spacing: 2px;
        }

        .footer-tech i {
            color: var(--accent-cyan);
            opacity: 0.3;
            margin-right: 4px;
        }

        /* ============================================================
           RESPONSIVE
           ============================================================ */
        @media (max-width: 768px) {
            .tech-sidebar {
                width: 0;
                overflow: hidden;
            }

            .main-content {
                margin-left: 0;
            }

            .footer-tech {
                margin-left: 0;
                padding: 30px 20px;
            }

            .back-nav {
                position: relative;
                top: 0;
                left: 0;
                padding: 20px 20px 0;
            }

            .ejercicios-grid {
                padding: 30px 16px 40px;
            }

            .hero {
                padding: 40px 20px 25px;
                min-height: 25vh;
            }

            .hero-title {
                font-size: 2rem;
                letter-spacing: 4px;
            }

            .hero-number {
                font-size: 5rem;
                opacity: 0.04;
            }

            .carta-header {
                padding: 22px 20px 16px;
            }

            .carta-body {
                padding: 0 20px 24px;
            }

            .dificultad {
                top: 14px;
                right: 14px;
                font-size: 0.5rem;
                padding: 3px 10px;
            }

            .puntos-row {
                grid-template-columns: 1fr;
                gap: 12px;
            }

            .coordenadas-row {
                grid-template-columns: 1fr 1fr;
            }

            .puntos-resultado {
                grid-template-columns: 1fr 1fr;
            }
        }

        @media (max-width: 480px) {
            .hero-title {
                font-size: 1.6rem;
                letter-spacing: 2px;
            }

            .hero-subtitle {
                font-size: 0.9rem;
            }

            .hero-number {
                font-size: 4rem;
            }

            .carta-titulo {
                font-size: 1rem;
            }

            .carta-desc {
                font-size: 0.8rem;
            }

            .form-group input {
                font-size: 0.8rem;
                padding: 8px 12px;
            }

            .btn-lanzar {
                font-size: 0.8rem;
                padding: 12px;
            }

            .resultado-valor {
                font-size: 1.8rem;
            }

            .puntos-resultado {
                grid-template-columns: 1fr;
                gap: 8px;
            }

            .formula-display {
                font-size: 0.7rem;
            }

            .coordenadas-row {
                grid-template-columns: 1fr;
                gap: 0;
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
            <a href="semana11.jsp"><i class="fas fa-hat-wizard"></i><span class="crumb-label">Semana 11</span></a>
            <span class="sep">/</span>
            <span class="current">Ejercicio 02</span>
        </div>
    </nav>
    

    <!-- ============================================================
    FONDO
    ============================================================ -->
    <div class="bg-container">
        <div class="grid"></div>
    </div>

    <!-- ============================================================
    SIDEBAR
    ============================================================ -->
    <nav class="tech-sidebar">
        <div class="sidebar-logo">Dev</div>
        <div class="nav-items">
            <a href="../../index.jsp" class="nav-item">
                <i class="fas fa-home"></i>
                <span class="nav-text">Portafolio</span>
            </a>
            <a href="index.jsp" class="nav-item active">
                <i class="fas fa-layer-group"></i>
                <span class="nav-text">Ejercicios</span>
            </a>
            <a href="#" class="nav-item">
                <i class="fas fa-code"></i>
                <span class="nav-text">Semana 11</span>
            </a>
        </div>
        <div class="sidebar-footer">{ &lt;/&gt; }</div>
    </nav>

    <!-- ============================================================
    MAIN CONTENT
    ============================================================ -->
    <div class="main-content">

        <!-- ====== BACK NAV ====== -->
        <div class="back-nav">
            <a href="index.jsp">
                <i class="fas fa-arrow-left"></i> Volver a Semana 11
            </a>
        </div>

        <!-- ====== HERO ====== -->
        <section class="hero">
            <div class="hero-number">11</div>
            <div class="hero-content">
                <div class="hero-badge">
                    <i class="fas fa-ruler-combined"></i> Clase Math · Java
                </div>
                <h1 class="hero-title">DISTANCIA EUCLIDIANA</h1>
                <p class="hero-subtitle">
                    Calcula la distancia en línea recta entre dos puntos en el plano cartesiano
                    con <strong class="highlight-math">Math.hypot()</strong>.
                </p>
            </div>
        </section>

        <hr class="divider">

        <!-- ====== EJERCICIOS GRID ====== -->
        <div class="ejercicios-grid">

            <div class="carta-maldita">
                <div class="carta-header">
                    <span class="dificultad dif-intermedio"><i class="fas fa-chart-line"></i> Intermedio</span>
                    <div class="carta-icono icono-distancia">
                        <i class="fas fa-ruler-combined"></i>
                    </div>
                    <h3 class="carta-titulo">Calculadora de Distancia</h3>
                    <p class="carta-desc">
                        Ingresa las coordenadas de <strong>dos puntos</strong> y obtén la distancia
                        usando <span class="method">Math.hypot()</span>.
                    </p>
                </div>
                <div class="carta-body">
                    <form action="${pageContext.request.contextPath}/Semanas/Semana11/calcular02" method="POST">
                        <div class="puntos-row">
                            <div class="punto-grupo">
                                <div class="punto-titulo"><i class="fas fa-map-marker-alt"></i> Punto P₁</div>
                                <div class="coordenadas-row">
                                    <div class="form-group">
                                        <label for="x1">x₁</label>
                                        <input type="number" id="x1" name="x1" step="any"
                                               placeholder="Ej: 1" required>
                                    </div>
                                    <div class="form-group">
                                        <label for="y1">y₁</label>
                                        <input type="number" id="y1" name="y1" step="any"
                                               placeholder="Ej: 2" required>
                                    </div>
                                </div>
                            </div>
                            <div class="punto-grupo">
                                <div class="punto-titulo"><i class="fas fa-map-marker-alt"></i> Punto P₂</div>
                                <div class="coordenadas-row">
                                    <div class="form-group">
                                        <label for="x2">x₂</label>
                                        <input type="number" id="x2" name="x2" step="any"
                                               placeholder="Ej: 4" required>
                                    </div>
                                    <div class="form-group">
                                        <label for="y2">y₂</label>
                                        <input type="number" id="y2" name="y2" step="any"
                                               placeholder="Ej: 6" required>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <button type="submit" class="btn-lanzar btn-distancia">
                            <i class="fas fa-ruler"></i> Calcular distancia
                        </button>
                    </form>

                    <% 
                        String error = (String) request.getAttribute("error");
                        if (error != null) {
                    %>
                        <div class="error-msg"><i class="fas fa-exclamation-triangle"></i> <%= error %></div>
                    <% 
                        } else {
                            String x1 = (String) request.getAttribute("x1");
                            String y1 = (String) request.getAttribute("y1");
                            String x2 = (String) request.getAttribute("x2");
                            String y2 = (String) request.getAttribute("y2");
                            String distancia = (String) request.getAttribute("distancia");
                            String dx = (String) request.getAttribute("dx");
                            String dy = (String) request.getAttribute("dy");
                            
                            if (distancia != null) {
                    %>
                        <div class="resultado-caja res-distancia">
                            <div class="resultado-label">Distancia calculada</div>
                            <div class="formula-display">
                                d = √[(<%= x2 %> - <%= x1 %>)² + (<%= y2 %> - <%= y1 %>)²]
                            </div>
                            <div class="resultado-valor"><%= distancia %></div>
                            <div class="puntos-resultado">
                                <div class="punto-res">
                                    <div class="punto-label">Punto P₁</div>
                                    <div class="punto-valor">(<%= x1 %>, <%= y1 %>)</div>
                                </div>
                                <div class="punto-res">
                                    <div class="punto-label">Punto P₂</div>
                                    <div class="punto-valor">(<%= x2 %>, <%= y2 %>)</div>
                                </div>
                            </div>
                            <div class="resultado-detalles">
                                Δx = <strong><%= dx %></strong> &nbsp;|&nbsp; Δy = <strong><%= dy %></strong>
                            </div>
                        </div>
                    <% 
                            }
                        }
                    %>
                </div>
            </div>

        </div>

        <!-- ====== FOOTER ====== -->
        <footer class="footer-tech">
            <p><i class="fas fa-code"></i> // Shirley Yahana Pérez Ramos · Programación Web</p>
            <p><span class="mark">// Diseño &amp; Desarrollo · IESTP</span></p>
        </footer>

    </div>


    <footer class="site-footer">
        ✨ Semana 11 · Shirley Yahana Pérez Ramos · <a href="../../index.jsp">Ver portafolio completo</a> ✨
    </footer>
</body>
</html>