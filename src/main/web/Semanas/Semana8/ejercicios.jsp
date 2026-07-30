<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Semana 08 · Ejercicios Math | Shirley Yahana Pérez Ramos</title>
    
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
            --accent-yellow: #facc15;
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
            padding: 30px 40px 0;
        }

        .back-nav a {
            display: inline-flex;
            align-items: center;
            gap: 10px;
            padding: 10px 20px;
            background: rgba(18, 15, 31, 0.5);
            border: 1px solid var(--border-subtle);
            border-radius: 40px;
            color: var(--text-secondary);
            text-decoration: none;
            font-size: 0.85rem;
            font-weight: 500;
            transition: var(--transition);
        }

        .back-nav a:hover {
            border-color: var(--accent-cyan);
            color: var(--accent-cyan);
            transform: translateX(-3px);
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
            padding: 60px 40px 40px;
            position: relative;
        }

        .hero::before {
            content: '';
            position: absolute;
            top: 50%;
            left: 50%;
            width: 400px;
            height: 400px;
            background: radial-gradient(circle, rgba(247, 37, 133, 0.04) 0%, transparent 70%);
            transform: translate(-50%, -50%);
            animation: glowPulse 4s ease-in-out infinite;
        }

        @keyframes glowPulse {
            0%, 100% { transform: translate(-50%, -50%) scale(1); opacity: 0.5; }
            50% { transform: translate(-50%, -50%) scale(1.2); opacity: 0.8; }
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
            letter-spacing: -10px;
        }

        .hero-title {
            font-family: var(--font-tech);
            font-size: clamp(2rem, 5vw, 3.5rem);
            font-weight: 900;
            background: linear-gradient(135deg, var(--accent-cyan), var(--accent-purple));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            letter-spacing: 6px;
            margin-bottom: 12px;
            position: relative;
            z-index: 1;
        }

        .hero-subtitle {
            color: var(--text-secondary);
            font-size: 1.05rem;
            max-width: 600px;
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
            max-width: 900px;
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
            grid-template-columns: repeat(auto-fit, minmax(420px, 1fr));
            gap: 30px;
            padding: 40px 40px 60px;
            max-width: 1200px;
            margin: 0 auto;
        }

        /* ============================================================
           EJERCICIO CARD
           ============================================================ */
        .ejercicio-card {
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

        .ejercicio-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 2px;
            background: linear-gradient(90deg, var(--accent-cyan), var(--accent-purple));
            transform: scaleX(0);
            transition: transform 0.5s ease;
        }

        .ejercicio-card:hover::before {
            transform: scaleX(1);
        }

        .ejercicio-card:hover {
            transform: translateY(-6px);
            border-color: var(--border-hover);
            box-shadow: var(--shadow-glow);
        }

        .card-header {
            padding: 28px 28px 18px;
            position: relative;
        }

        .difficulty-badge {
            position: absolute;
            top: 20px;
            right: 20px;
            padding: 4px 14px;
            border-radius: 40px;
            font-family: var(--font-mono);
            font-size: 0.6rem;
            letter-spacing: 1px;
            text-transform: uppercase;
            font-weight: 600;
        }

        .badge-easy {
            background: rgba(16, 185, 129, 0.08);
            border: 1px solid rgba(16, 185, 129, 0.15);
            color: var(--accent-green);
        }

        .badge-medium {
            background: rgba(251, 146, 60, 0.08);
            border: 1px solid rgba(251, 146, 60, 0.15);
            color: var(--accent-orange);
        }

        .card-icon {
            width: 48px;
            height: 48px;
            border-radius: var(--radius-sm);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.3rem;
            margin-bottom: 16px;
        }

        .icon-math1 {
            background: linear-gradient(135deg, rgba(247, 37, 133, 0.1), rgba(114, 9, 183, 0.05));
            color: var(--accent-cyan);
        }

        .icon-math2 {
            background: linear-gradient(135deg, rgba(114, 9, 183, 0.1), rgba(247, 37, 133, 0.05));
            color: var(--accent-purple);
        }

        .card-title {
            font-family: var(--font-sans);
            font-size: 1.2rem;
            font-weight: 700;
            color: var(--text-primary);
            margin-bottom: 8px;
            letter-spacing: -0.3px;
        }

        .card-desc {
            color: var(--text-muted);
            font-size: 0.85rem;
            line-height: 1.6;
        }

        .card-desc strong {
            color: var(--accent-cyan);
            font-weight: 600;
        }

        .card-body {
            padding: 0 28px 28px;
            flex: 1;
        }

        /* ============================================================
           FORMULARIO
           ============================================================ */
        .form-group {
            margin-bottom: 16px;
        }

        .form-group label {
            display: block;
            color: var(--text-muted);
            font-size: 0.7rem;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            margin-bottom: 6px;
        }

        .form-group label i {
            color: var(--accent-cyan);
            opacity: 0.3;
            margin-right: 6px;
        }

        .form-group input {
            width: 100%;
            padding: 12px 16px;
            background: var(--bg-code);
            border: 1px solid var(--border-subtle);
            border-radius: var(--radius-sm);
            color: var(--text-primary);
            font-size: 0.95rem;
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
            font-size: 0.85rem;
        }

        .catetos-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 14px;
        }

        .submit-btn {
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

        .btn-cyan {
            background: linear-gradient(135deg, var(--accent-cyan), var(--accent-purple));
            color: #0a0a1a;
        }

        .btn-cyan:hover {
            transform: translateY(-2px);
            box-shadow: 0 0 40px rgba(247, 37, 133, 0.15);
        }

        .btn-purple {
            background: linear-gradient(135deg, var(--accent-purple), var(--accent-cyan));
            color: #0a0a1a;
        }

        .btn-purple:hover {
            transform: translateY(-2px);
            box-shadow: 0 0 40px rgba(114, 9, 183, 0.15);
        }

        .btn-cyan:active,
        .btn-purple:active {
            transform: translateY(0);
        }

        /* ============================================================
           RESULTADOS
           ============================================================ */
        .resultado-box {
            margin-top: 18px;
            padding: 22px;
            border-radius: var(--radius-sm);
            text-align: center;
            animation: resultAppear 0.5s ease;
        }

        @keyframes resultAppear {
            from { opacity: 0; transform: translateY(16px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .resultado-label {
            font-size: 0.65rem;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 1px;
            color: var(--text-muted);
            margin-bottom: 6px;
        }

        .resultado-valor {
            font-family: var(--font-mono);
            font-size: 2rem;
            font-weight: 700;
            margin-bottom: 4px;
        }

        .resultado-formula {
            font-family: var(--font-mono);
            font-size: 0.75rem;
            color: var(--text-muted);
            opacity: 0.6;
        }

        .res-area {
            background: rgba(247, 37, 133, 0.04);
            border: 1px solid rgba(247, 37, 133, 0.08);
        }

        .res-area .resultado-valor {
            color: var(--accent-cyan);
        }

        .res-hipotenusa {
            background: rgba(114, 9, 183, 0.04);
            border: 1px solid rgba(114, 9, 183, 0.08);
        }

        .res-hipotenusa .resultado-valor {
            color: var(--accent-purple);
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
            animation: fadeIn 0.4s ease;
        }

        .error-msg i {
            font-size: 0.9rem;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(8px); }
            to { opacity: 1; transform: translateY(0); }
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
        @media (max-width: 992px) {
            .ejercicios-grid {
                grid-template-columns: 1fr 1fr;
                padding: 30px 20px 40px;
            }
        }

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

            .ejercicios-grid {
                grid-template-columns: 1fr;
                padding: 30px 16px 40px;
            }

            .back-nav {
                padding: 20px 20px 0;
            }

            .hero {
                padding: 40px 20px 30px;
                min-height: 20vh;
            }

            .hero-title {
                font-size: 2rem;
                letter-spacing: 3px;
            }

            .hero-number {
                font-size: 5rem;
                opacity: 0.04;
            }

            .catetos-row {
                grid-template-columns: 1fr;
                gap: 0;
            }

            .card-header {
                padding: 22px 20px 14px;
            }

            .card-body {
                padding: 0 20px 22px;
            }

            .difficulty-badge {
                top: 14px;
                right: 14px;
                font-size: 0.5rem;
                padding: 3px 10px;
            }

            .resultado-valor {
                font-size: 1.6rem;
            }
        }

        @media (max-width: 400px) {
            .hero-title {
                font-size: 1.6rem;
                letter-spacing: 2px;
            }

            .hero-subtitle {
                font-size: 0.9rem;
            }

            .form-group input {
                font-size: 0.85rem;
                padding: 10px 14px;
            }

            .submit-btn {
                font-size: 0.8rem;
                padding: 12px;
            }

            .resultado-valor {
                font-size: 1.4rem;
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
            <a href="semana8.jsp"><i class="fas fa-hat-wizard"></i><span class="crumb-label">Semana 8</span></a>
            <span class="sep">/</span>
            <span class="current">Ejercicios</span>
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
            <a href="../../index.jsp#semanas" class="nav-item active">
                <i class="fas fa-layer-group"></i>
                <span class="nav-text">Semanas</span>
            </a>
            <a href="#" class="nav-item">
                <i class="fas fa-code"></i>
                <span class="nav-text">Ejercicios</span>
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
            <a href="../../index.jsp#semanas">
                <i class="fas fa-arrow-left"></i> Volver al portafolio
            </a>
        </div>

        <!-- ====== HERO ====== -->
        <section class="hero">
            <div class="hero-number">08</div>
            <div class="hero-content">
                <div class="hero-badge">
                    <i class="fas fa-fist-raised"></i> Clase Math · Java
                </div>
                <h1 class="hero-title">SEMANA 08</h1>
                <p class="hero-subtitle">
                    Dominio de métodos matemáticos de Java. Calcula áreas, hipotenusas y desata
                    el poder de <strong>Math.PI</strong> y <strong class="highlight-math">Math.hypot()</strong>.
                </p>
            </div>
        </section>

        <hr class="divider">

        <!-- ====== EJERCICIOS GRID ====== -->
        <div class="ejercicios-grid">

            <!-- ====== EJERCICIO 1: ÁREA DE CÍRCULO ====== -->
            <div class="ejercicio-card">
                <div class="card-header">
                    <span class="difficulty-badge badge-easy"><i class="fas fa-bolt"></i> Fácil</span>
                    <div class="card-icon icon-math1">
                        <i class="fas fa-circle-notch"></i>
                    </div>
                    <h3 class="card-title">Calculadora de Área de Círculos</h3>
                    <p class="card-desc">
                        Ingresa el radio y calcula el área usando
                        <strong>Math.PI</strong> y <strong>Math.pow()</strong>
                    </p>
                </div>
                <div class="card-body">
                    <form action="${pageContext.request.contextPath}/Semanas/Semana8/calcular" method="POST">
                        <input type="hidden" name="ejercicio" value="1">
                        <div class="form-group">
                            <label for="radio"><i class="fas fa-ruler"></i> Radio</label>
                            <input type="number" id="radio" name="radio" step="any" min="0"
                                   placeholder="Ejemplo: 5.5" required>
                        </div>
                        <button type="submit" class="submit-btn btn-cyan">
                            <i class="fas fa-calculator"></i> Calcular área
                        </button>
                    </form>

                    <% if ("1".equals(request.getAttribute("ejercicioNum"))) {
                        String error = (String) request.getAttribute("error");
                        if (error != null) { %>
                            <div class="error-msg"><i class="fas fa-exclamation-triangle"></i> <%= error %></div>
                        <% } else {
                            String area = (String) request.getAttribute("area");
                            String radioVal = (String) request.getAttribute("radio"); %>
                            <div class="resultado-box res-area">
                                <div class="resultado-label">Área del círculo</div>
                                <div class="resultado-valor"><%= area %></div>
                                <div class="resultado-formula">π × <%= radioVal %>² = <%= area %></div>
                            </div>
                        <% }
                    } %>
                </div>
            </div>

            <!-- ====== EJERCICIO 2: PITÁGORAS ====== -->
            <div class="ejercicio-card">
                <div class="card-header">
                    <span class="difficulty-badge badge-medium"><i class="fas fa-chart-line"></i> Intermedio</span>
                    <div class="card-icon icon-math2">
                        <i class="fas fa-draw-polygon"></i>
                    </div>
                    <h3 class="card-title">Teorema de Pitágoras Express</h3>
                    <p class="card-desc">
                        Dos catetos, una hipotenusa. Usa
                        <strong>Math.hypot()</strong> para evitar desbordamiento
                    </p>
                </div>
                <div class="card-body">
                    <form action="${pageContext.request.contextPath}/Semanas/Semana8/calcular" method="POST">
                        <input type="hidden" name="ejercicio" value="2">
                        <div class="catetos-row">
                            <div class="form-group">
                                <label for="catetoA"><i class="fas fa-arrows-alt-h"></i> Cateto A</label>
                                <input type="number" id="catetoA" name="catetoA" step="any"
                                       placeholder="Ej: 3" required>
                            </div>
                            <div class="form-group">
                                <label for="catetoB"><i class="fas fa-arrows-alt-v"></i> Cateto B</label>
                                <input type="number" id="catetoB" name="catetoB" step="any"
                                       placeholder="Ej: 4" required>
                            </div>
                        </div>
                        <button type="submit" class="submit-btn btn-purple">
                            <i class="fas fa-calculator"></i> Calcular hipotenusa
                        </button>
                    </form>

                    <% if ("2".equals(request.getAttribute("ejercicioNum"))) {
                        String error = (String) request.getAttribute("error");
                        if (error != null) { %>
                            <div class="error-msg"><i class="fas fa-exclamation-triangle"></i> <%= error %></div>
                        <% } else {
                            String hipotenusa = (String) request.getAttribute("hipotenusa");
                            String catA = (String) request.getAttribute("catetoA");
                            String catB = (String) request.getAttribute("catetoB"); %>
                            <div class="resultado-box res-hipotenusa">
                                <div class="resultado-label">Hipotenusa</div>
                                <div class="resultado-valor"><%= hipotenusa %></div>
                                <div class="resultado-formula">hypot(<%= catA %>, <%= catB %>) = <%= hipotenusa %></div>
                            </div>
                        <% }
                    } %>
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
        ✨ Semana 8 · Shirley Yahana Pérez Ramos · <a href="../../index.jsp">Ver portafolio completo</a> ✨
    </footer>
</body>
</html>