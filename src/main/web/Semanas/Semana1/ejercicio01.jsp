<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ejercicio 01 · Rectángulo | Shirley Yahana Pérez Ramos</title>
    
    <!-- ====== FUENTES MODERNAS ====== -->
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
    <link href="https://fonts.googleapis.com/css2?family=Inter:opsz,wght@14..32,400;14..32,500;14..32,600;14..32,700;14..32,800&family=JetBrains+Mono:wght@400;500;600;700&display=swap" rel="stylesheet" />
    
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
            --bg-card-hover: #241a3d;
            --bg-code: #12081f;

            --text-primary: #f8f0fc;
            --text-secondary: #b8a0c8;
            --text-muted: #6a5a7a;

            --accent-cyan: #f72585;
            --accent-purple: #7209b7;
            --accent-green: #10b981;
            --accent-orange: #fb923c;
            --accent-red: #ef4444;

            --border-subtle: rgba(255, 255, 255, 0.05);
            --border-hover: rgba(247, 37, 133, 0.25);

            --shadow-card: 0 12px 40px rgba(0, 0, 0, 0.6);
            --shadow-glow: 0 0 40px rgba(247, 37, 133, 0.08);

            --radius: 16px;
            --radius-sm: 10px;

            --font-sans: 'Inter', -apple-system, BlinkMacSystemFont, sans-serif;
            --font-mono: 'JetBrains Mono', 'Fira Code', monospace;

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
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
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
           BOTONES DE NAVEGACIÓN
           ============================================================ */
        .back-nav {
            position: fixed;
            top: 20px;
            left: 20px;
            z-index: 50;
        }
        .back-nav a {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 10px 18px;
            background: rgba(18, 15, 31, 0.7);
            backdrop-filter: blur(12px);
            border: 1px solid var(--border-subtle);
            border-radius: 40px;
            color: var(--text-secondary);
            text-decoration: none;
            font-size: 0.8rem;
            font-weight: 500;
            font-family: var(--font-sans);
            transition: var(--transition);
        }
        .back-nav a:hover {
            border-color: var(--accent-cyan);
            color: var(--accent-cyan);
            transform: translateX(-3px);
        }

        .back-portafolio {
            position: fixed;
            top: 20px;
            right: 20px;
            z-index: 50;
        }
        .back-portafolio a {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 10px 18px;
            background: rgba(18, 15, 31, 0.7);
            backdrop-filter: blur(12px);
            border: 1px solid var(--border-subtle);
            border-radius: 40px;
            color: var(--text-secondary);
            text-decoration: none;
            font-size: 0.8rem;
            font-weight: 500;
            font-family: var(--font-sans);
            transition: var(--transition);
        }
        .back-portafolio a:hover {
            border-color: var(--accent-cyan);
            color: var(--accent-cyan);
            transform: translateX(-3px);
        }

        @media (max-width: 768px) {
            .back-nav { top: 16px; left: 16px; }
            .back-portafolio { top: 16px; right: 16px; }
            .back-nav a span { display: none; }
            .back-portafolio a span { display: none; }
            .back-nav a { padding: 8px 12px; }
            .back-portafolio a { padding: 8px 12px; }
        }

        /* ============================================================
           CONTAINER PRINCIPAL
           ============================================================ */
        .exercise-container {
            position: relative;
            z-index: 1;
            background: var(--bg-card);
            border: 1px solid var(--border-subtle);
            border-radius: var(--radius);
            padding: 48px 44px 40px;
            max-width: 560px;
            width: 100%;
            box-shadow: var(--shadow-card), var(--shadow-glow);
            transition: var(--transition);
        }
        .exercise-container:hover {
            border-color: var(--border-hover);
        }

        .exercise-container .top-bar {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 24px;
            padding-bottom: 16px;
            border-bottom: 1px solid var(--border-subtle);
        }
        .exercise-container .top-bar .badge {
            font-family: var(--font-mono);
            font-size: 0.65rem;
            color: var(--accent-cyan);
            background: rgba(247, 37, 133, 0.04);
            border: 1px solid rgba(247, 37, 133, 0.08);
            padding: 4px 14px;
            border-radius: 40px;
            letter-spacing: 1px;
            text-transform: uppercase;
        }
        .exercise-container .top-bar .icon-wrap {
            display: flex;
            align-items: center;
            gap: 10px;
            color: var(--text-muted);
            font-size: 0.7rem;
            font-family: var(--font-mono);
        }
        .exercise-container .top-bar .icon-wrap i {
            color: var(--accent-cyan);
            opacity: 0.4;
        }

        /* ============================================================
           HEADER
           ============================================================ */
        .exercise-header {
            text-align: center;
            margin-bottom: 28px;
        }
        .exercise-header .exercise-number {
            font-family: var(--font-mono);
            font-size: 0.8rem;
            color: var(--text-muted);
            letter-spacing: 4px;
            text-transform: uppercase;
            margin-bottom: 8px;
        }
        .exercise-header .exercise-number span {
            color: var(--accent-cyan);
        }
        .exercise-header .exercise-title {
            font-size: 2rem;
            font-weight: 800;
            letter-spacing: -0.02em;
            margin-bottom: 8px;
        }
        .exercise-header .exercise-title .highlight {
            background: linear-gradient(135deg, var(--accent-cyan), var(--accent-purple));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }
        .exercise-header .exercise-desc {
            color: var(--text-secondary);
            font-size: 0.95rem;
            line-height: 1.7;
        }

        /* ============================================================
           FORMULAS
           ============================================================ */
        .formulas-box {
            background: var(--bg-code);
            border: 1px solid var(--border-subtle);
            border-radius: var(--radius-sm);
            padding: 20px 24px;
            margin-bottom: 28px;
            text-align: center;
        }
        .formulas-box h3 {
            font-family: var(--font-mono);
            font-size: 0.7rem;
            color: var(--text-muted);
            letter-spacing: 3px;
            text-transform: uppercase;
            margin-bottom: 12px;
        }
        .formulas-box h3 i {
            color: var(--accent-cyan);
            margin-right: 6px;
        }
        .formulas-box .formula {
            font-family: var(--font-mono);
            font-size: 1rem;
            color: var(--text-secondary);
            padding: 4px 0;
            border-bottom: 1px solid var(--border-subtle);
        }
        .formulas-box .formula:last-child {
            border-bottom: none;
        }
        .formulas-box .formula .highlight-formula {
            color: var(--accent-cyan);
        }

        /* ============================================================
           FORMULARIO
           ============================================================ */
        .form-group {
            margin-bottom: 20px;
        }
        .form-group label {
            display: block;
            font-size: 0.7rem;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            color: var(--text-muted);
            margin-bottom: 6px;
        }
        .form-group label i {
            color: var(--accent-cyan);
            opacity: 0.4;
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

        .btn-submit {
            width: 100%;
            padding: 14px;
            border: none;
            border-radius: var(--radius-sm);
            background: linear-gradient(135deg, var(--accent-cyan), var(--accent-purple));
            color: #0a0a1a;
            font-weight: 700;
            font-size: 0.9rem;
            font-family: var(--font-sans);
            cursor: pointer;
            transition: var(--transition);
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }
        .btn-submit:hover {
            transform: translateY(-2px);
            box-shadow: 0 0 40px rgba(247, 37, 133, 0.15);
        }
        .btn-submit:active {
            transform: translateY(0);
        }

        /* ============================================================
           RESULTADOS
           ============================================================ */
        .results-area {
            margin-top: 28px;
        }

        .result-card {
            background: var(--bg-code);
            border: 1px solid var(--border-subtle);
            border-radius: var(--radius-sm);
            padding: 18px 20px;
            margin-bottom: 12px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            animation: resultAppear 0.5s ease;
        }
        .result-card:last-child {
            margin-bottom: 0;
        }

        @keyframes resultAppear {
            from {
                opacity: 0;
                transform: translateY(16px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .result-card .result-label {
            font-size: 0.8rem;
            font-weight: 500;
            color: var(--text-muted);
            text-transform: uppercase;
            letter-spacing: 1px;
        }
        .result-card .result-label i {
            color: var(--accent-cyan);
            opacity: 0.3;
            margin-right: 8px;
        }
        .result-card .result-value {
            font-family: var(--font-mono);
            font-size: 1.4rem;
            font-weight: 700;
            color: var(--accent-cyan);
        }
        .result-card .result-unit {
            font-size: 0.7rem;
            color: var(--text-muted);
            margin-left: 4px;
        }

        .error-message {
            background: rgba(239, 68, 68, 0.04);
            border: 1px solid rgba(239, 68, 68, 0.08);
            border-radius: var(--radius-sm);
            padding: 14px 18px;
            color: var(--accent-red);
            font-size: 0.85rem;
            display: flex;
            align-items: center;
            gap: 10px;
            animation: resultAppear 0.4s ease;
        }
        .error-message i {
            font-size: 0.9rem;
        }

        /* ============================================================
           FOOTER
           ============================================================ */
        .exercise-footer {
            text-align: center;
            margin-top: 28px;
            padding-top: 20px;
            border-top: 1px solid var(--border-subtle);
            color: var(--text-muted);
            font-size: 0.7rem;
            font-family: var(--font-mono);
        }
        .exercise-footer .mark {
            color: var(--text-muted);
            opacity: 0.3;
            letter-spacing: 2px;
        }

        /* ============================================================
           RESPONSIVE
           ============================================================ */
        @media (max-width: 600px) {
            .exercise-container {
                padding: 28px 20px 24px;
                margin-top: 60px;
            }
            .exercise-header .exercise-title {
                font-size: 1.6rem;
            }
            .result-card {
                flex-direction: column;
                align-items: flex-start;
                gap: 4px;
            }
            .result-card .result-value {
                font-size: 1.2rem;
            }
            .formulas-box .formula {
                font-size: 0.85rem;
            }
        }

        @media (max-width: 400px) {
            .exercise-container {
                padding: 20px 14px 18px;
                margin-top: 70px;
            }
            .exercise-header .exercise-title {
                font-size: 1.3rem;
            }
            .form-group input {
                padding: 10px 12px;
                font-size: 0.85rem;
            }
            .btn-submit {
                padding: 12px;
                font-size: 0.8rem;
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
    

    <!-- ============================================================
    FONDO
    ============================================================ -->
    <div class="bg-container">
        <div class="grid"></div>
    </div>

    <!-- ============================================================
    BOTONES DE NAVEGACIÓN
    ============================================================ -->
    <div class="back-nav">
        <a href="index.jsp">
            <i class="fas fa-arrow-left"></i>
            <span>Volver</span>
        </a>
    </div>

    <div class="back-portafolio">
        <a href="../../index.jsp#semanas">
            <i class="fas fa-home"></i>
            <span>Portafolio</span>
        </a>
    </div>

    <!-- ============================================================
    EJERCICIO
    ============================================================ -->
    <div class="exercise-container">
        <div class="top-bar">
            <span class="badge"><i class="fas fa-code"></i> ejercicio 01</span>
            <span class="icon-wrap">
                <i class="fas fa-square"></i>
                <span>geometría</span>
            </span>
        </div>

        <div class="exercise-header">
            <div class="exercise-number">ejercicio <span>01</span></div>
            <h1 class="exercise-title">
                <span class="highlight">Rectángulo</span>
            </h1>
            <p class="exercise-desc">
                Calcular el área y perímetro de un rectángulo conociendo su base y altura.
            </p>
        </div>

        <div class="formulas-box">
            <h3><i class="fas fa-function"></i> fórmulas</h3>
            <div class="formula">
                <span class="highlight-formula">Área</span> = base × altura
            </div>
            <div class="formula">
                <span class="highlight-formula">Perímetro</span> = 2 × (base + altura)
            </div>
        </div>

        <form method="POST" action="calcular01">
            <div class="form-group">
                <label for="base">
                    <i class="fas fa-ruler-horizontal"></i> Base
                </label>
                <input type="number" name="base" id="base" 
                       step="any" min="0" placeholder="Ingrese la base" required>
            </div>

            <div class="form-group">
                <label for="altura">
                    <i class="fas fa-ruler-vertical"></i> Altura
                </label>
                <input type="number" name="altura" id="altura" 
                       step="any" min="0" placeholder="Ingrese la altura" required>
            </div>

            <button type="submit" class="btn-submit">
                <i class="fas fa-calculator"></i> Calcular
            </button>
        </form>

        <!-- ====== RESULTADOS ====== -->
        <div class="results-area">
            <% if (request.getAttribute("area") != null) { %>
            <div class="result-card">
                <span class="result-label"><i class="fas fa-vector-square"></i> Área</span>
                <span>
                    <span class="result-value"><%= request.getAttribute("area") %></span>
                    <span class="result-unit">u²</span>
                </span>
            </div>
            <div class="result-card">
                <span class="result-label"><i class="fas fa-arrows-alt-h"></i> Perímetro</span>
                <span>
                    <span class="result-value"><%= request.getAttribute("perimetro") %></span>
                    <span class="result-unit">u</span>
                </span>
            </div>
            <% } %>

            <% if (request.getAttribute("error") != null) { %>
            <div class="error-message">
                <i class="fas fa-exclamation-circle"></i>
                <%= request.getAttribute("error") %>
            </div>
            <% } %>
        </div>

        <div class="exercise-footer">
            <span class="mark">// Shirley Yahana Pérez Ramos · Programación Web</span>
        </div>
    </div>


    <footer class="site-footer">
        ✨ Semana 1 · Shirley Yahana Pérez Ramos · <a href="../../index.jsp">Ver portafolio completo</a> ✨
    </footer>
</body>
</html>