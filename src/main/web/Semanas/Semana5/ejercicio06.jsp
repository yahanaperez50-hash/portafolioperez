<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ejercicio 06 · Stock Aleatorio | Shirley Yahana Pérez Ramos</title>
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
            --bg-code: #12081f;
            --text-primary: #f8f0fc;
            --text-secondary: #b8a0c8;
            --text-muted: #6a5a7a;
            --accent-cyan: #f72585;
            --accent-purple: #7209b7;
            --accent-green: #10b981;
            --accent-red: #ef4444;
            --accent-orange: #fb923c;
            --accent-pink: #ec4899;
            --accent-yellow: #facc15;
            --accent-blue: #b5179e;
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
           FONDO CON PATRÓN DE CÓDIGO
           ============================================================ */
        .bg-container {
            position: fixed;
            inset: 0;
            z-index: 0;
            pointer-events: none;
            background:
                radial-gradient(ellipse at 20% 40%, rgba(247, 37, 133, 0.03) 0%, transparent 55%),
                radial-gradient(ellipse at 80% 60%, rgba(114, 9, 183, 0.02) 0%, transparent 50%),
                var(--bg-primary);
        }

        .bg-container .code-pattern {
            position: absolute;
            inset: 0;
            background-image:
                repeating-linear-gradient(0deg,
                    transparent,
                    transparent 28px,
                    rgba(255, 255, 255, 0.006) 28px,
                    rgba(255, 255, 255, 0.006) 29px),
                repeating-linear-gradient(90deg,
                    transparent,
                    transparent 28px,
                    rgba(255, 255, 255, 0.006) 28px,
                    rgba(255, 255, 255, 0.006) 29px);
            background-size: 30px 30px;
            opacity: 0.4;
        }

        .bg-container .glow-spot {
            position: absolute;
            width: 500px;
            height: 500px;
            border-radius: 50%;
            background: radial-gradient(circle, rgba(247, 37, 133, 0.015) 0%, transparent 70%);
            bottom: -150px;
            left: -150px;
            animation: pulseGlow 16s ease-in-out infinite alternate;
        }

        @keyframes pulseGlow {
            0% { opacity: 0.3; transform: scale(1); }
            100% { opacity: 0.8; transform: scale(1.15); }
        }

        /* ============================================================
           BOTÓN VOLVER
           ============================================================ */
        .back-link {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            color: var(--text-secondary);
            text-decoration: none;
            font-size: 0.8rem;
            font-weight: 500;
            font-family: var(--font-sans);
            transition: var(--transition);
            margin-bottom: 24px;
            padding: 6px 14px;
            border-radius: 40px;
            background: rgba(18, 15, 31, 0.5);
            border: 1px solid var(--border-subtle);
        }

        .back-link:hover {
            color: var(--accent-cyan);
            border-color: var(--accent-cyan);
            transform: translateX(-3px);
        }

        /* ============================================================
           CONTAINER
           ============================================================ */
        .container {
            position: relative;
            z-index: 1;
            background: var(--bg-card);
            border: 1px solid var(--border-subtle);
            border-radius: var(--radius);
            padding: 40px 40px 36px;
            max-width: 640px;
            width: 100%;
            box-shadow: var(--shadow-card), var(--shadow-glow);
            transition: var(--transition);
        }

        .container:hover {
            border-color: var(--border-hover);
        }

        /* ============================================================
           HEADER
           ============================================================ */
        .header {
            text-align: center;
            margin-bottom: 28px;
        }

        .header .badge {
            font-family: var(--font-mono);
            font-size: 0.6rem;
            color: var(--accent-cyan);
            background: rgba(247, 37, 133, 0.04);
            border: 1px solid rgba(247, 37, 133, 0.08);
            padding: 4px 14px;
            border-radius: 40px;
            letter-spacing: 2px;
            text-transform: uppercase;
            display: inline-block;
            margin-bottom: 10px;
        }

        .header .badge i {
            margin-right: 6px;
        }

        .header h1 {
            font-size: 2rem;
            font-weight: 800;
            letter-spacing: -0.02em;
            margin-bottom: 8px;
        }

        .header h1 .highlight {
            background: linear-gradient(135deg, var(--accent-cyan), var(--accent-purple));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .header h1 .box-icon {
            color: var(--accent-cyan);
            -webkit-text-fill-color: var(--accent-cyan);
            opacity: 0.4;
        }

        .header .descripcion {
            color: var(--text-secondary);
            font-size: 0.92rem;
            line-height: 1.7;
        }

        .header .descripcion .hl-random {
            color: var(--accent-yellow);
            font-weight: 600;
            font-family: var(--font-mono);
        }

        /* ============================================================
           RANGOS
           ============================================================ */
        .formulas {
            background: var(--bg-code);
            border: 1px solid var(--border-subtle);
            border-radius: var(--radius-sm);
            padding: 20px 24px;
            margin-bottom: 28px;
            text-align: center;
        }

        .formulas h3 {
            font-family: var(--font-mono);
            font-size: 0.65rem;
            color: var(--text-muted);
            letter-spacing: 3px;
            text-transform: uppercase;
            margin-bottom: 12px;
        }

        .formulas h3 i {
            color: var(--accent-cyan);
            margin-right: 6px;
        }

        .formulas .rangos-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 4px 16px;
        }

        .formulas .rango-item {
            font-family: var(--font-mono);
            font-size: 0.7rem;
            color: var(--text-secondary);
            padding: 3px 0;
            border-bottom: 1px solid var(--border-subtle);
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .formulas .rango-item .dot {
            display: inline-block;
            width: 8px;
            height: 8px;
            border-radius: 50%;
            flex-shrink: 0;
        }

        .dot-a { background: var(--accent-red); }
        .dot-b { background: var(--accent-orange); }
        .dot-c { background: var(--accent-yellow); }
        .dot-d { background: var(--accent-green); }

        .formulas .rango-item .label {
            color: var(--text-muted);
            opacity: 0.8;
        }

        .formulas .rango-item .cond {
            color: var(--text-secondary);
        }

        /* ============================================================
           FORMULARIO
           ============================================================ */
        .form-group {
            margin-bottom: 18px;
        }

        .form-group label {
            display: flex;
            align-items: center;
            gap: 8px;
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
            width: 16px;
            text-align: center;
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

        .btn-calcular {
            width: 100%;
            padding: 14px;
            border: none;
            border-radius: var(--radius-sm);
            background: linear-gradient(135deg, var(--accent-cyan), var(--accent-purple));
            color: #0a0a1a;
            font-weight: 700;
            font-size: 0.85rem;
            font-family: var(--font-sans);
            cursor: pointer;
            transition: var(--transition);
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            letter-spacing: 0.5px;
            margin-top: 6px;
        }

        .btn-calcular:hover {
            transform: translateY(-2px);
            box-shadow: 0 0 40px rgba(247, 37, 133, 0.15);
        }

        .btn-calcular:active {
            transform: translateY(0);
        }

        /* ============================================================
           RESULTADOS
           ============================================================ */
        .resultados {
            margin-top: 28px;
            animation: fadeIn 0.5s ease;
        }

        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: translateY(16px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .result-card {
            background: var(--bg-code);
            border: 1px solid var(--border-subtle);
            border-radius: var(--radius-sm);
            padding: 10px 16px;
            margin-bottom: 4px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            transition: var(--transition);
        }

        .result-card:last-child {
            margin-bottom: 0;
        }

        .result-card:hover {
            border-color: var(--border-hover);
        }

        .result-card .label {
            font-size: 0.72rem;
            font-weight: 500;
            color: var(--text-muted);
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .result-card .label i {
            color: var(--accent-cyan);
            opacity: 0.3;
            width: 16px;
            text-align: center;
        }

        .result-card .label .dot {
            display: inline-block;
            width: 8px;
            height: 8px;
            border-radius: 50%;
            margin-right: 4px;
        }

        .dot-cyan { background: var(--accent-cyan); }

        .result-card .valor {
            font-family: var(--font-mono);
            font-size: 1rem;
            font-weight: 700;
            color: var(--accent-cyan);
            text-align: right;
        }

        .result-card .valor.red { color: var(--accent-red); }
        .result-card .valor.orange { color: var(--accent-orange); }
        .result-card .valor.yellow { color: var(--accent-yellow); }
        .result-card .valor.green { color: var(--accent-green); }

        .result-card .unidad {
            font-size: 0.6rem;
            color: var(--text-muted);
            opacity: 0.5;
            font-family: var(--font-mono);
            margin-left: 4px;
        }

        .stocks-texto {
            font-family: var(--font-mono);
            font-size: 0.75rem;
            color: var(--text-secondary);
            line-height: 1.8;
            word-break: break-all;
            max-height: 120px;
            overflow-y: auto;
            padding: 10px 14px;
            background: rgba(0, 0, 0, 0.15);
            border-radius: 6px;
            border: 1px solid var(--border-subtle);
            text-align: left;
            width: 100%;
            scrollbar-width: thin;
            scrollbar-color: var(--border-subtle) transparent;
        }

        .stocks-texto::-webkit-scrollbar {
            width: 4px;
        }

        .stocks-texto::-webkit-scrollbar-track {
            background: transparent;
        }

        .stocks-texto::-webkit-scrollbar-thumb {
            background: var(--border-subtle);
            border-radius: 4px;
        }

        .stocks-container {
            background: var(--bg-code);
            border: 1px solid var(--border-subtle);
            border-radius: var(--radius-sm);
            padding: 4px;
            margin-bottom: 4px;
        }

        .stocks-container .label {
            font-size: 0.72rem;
            font-weight: 500;
            color: var(--text-muted);
            padding: 8px 12px 4px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .stocks-container .label i {
            color: var(--accent-cyan);
            opacity: 0.3;
            width: 16px;
            text-align: center;
        }

        .rangos-grid-result {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 4px;
            margin-top: 4px;
        }

        .rangos-grid-result .result-card {
            margin-bottom: 0;
        }

        .result-total {
            background: linear-gradient(135deg, rgba(247, 37, 133, 0.06), rgba(114, 9, 183, 0.06));
            border: 1px solid rgba(247, 37, 133, 0.12);
            border-radius: var(--radius-sm);
            padding: 14px 18px;
            margin-top: 10px;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .result-total .label {
            font-size: 0.75rem;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 1px;
            color: var(--text-muted);
        }

        .result-total .label i {
            color: var(--accent-cyan);
            margin-right: 8px;
        }

        .result-total .valor {
            font-family: var(--font-mono);
            font-size: 1.2rem;
            font-weight: 800;
            background: linear-gradient(135deg, var(--accent-cyan), var(--accent-purple));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .error-msg {
            background: rgba(239, 68, 68, 0.04);
            border: 1px solid rgba(239, 68, 68, 0.08);
            border-radius: var(--radius-sm);
            padding: 14px 18px;
            color: var(--accent-red);
            font-size: 0.85rem;
            display: flex;
            align-items: center;
            gap: 10px;
            margin-top: 16px;
            animation: fadeIn 0.4s ease;
        }

        .error-msg i {
            font-size: 0.9rem;
        }

        /* ============================================================
           FOOTER
           ============================================================ */
        .footer-pagina {
            text-align: center;
            margin-top: 28px;
            padding-top: 20px;
            border-top: 1px solid var(--border-subtle);
            color: var(--text-muted);
            font-size: 0.65rem;
            font-family: var(--font-mono);
        }

        .footer-pagina .mark {
            opacity: 0.3;
            letter-spacing: 2px;
        }

        .footer-pagina .mark i {
            opacity: 0.5;
            margin: 0 4px;
        }

        /* ============================================================
           RESPONSIVE
           ============================================================ */
        @media (max-width: 600px) {
            .container {
                padding: 28px 20px 24px;
            }

            .header h1 {
                font-size: 1.6rem;
            }

            .formulas .rangos-grid {
                grid-template-columns: 1fr;
                gap: 2px;
            }

            .formulas .rango-item {
                font-size: 0.65rem;
            }

            .rangos-grid-result {
                grid-template-columns: 1fr 1fr;
                gap: 4px;
            }

            .result-card {
                flex-direction: column;
                align-items: flex-start;
                gap: 2px;
                padding: 10px 14px;
            }

            .result-card .valor {
                font-size: 0.95rem;
                text-align: left;
            }

            .stocks-texto {
                font-size: 0.7rem;
                max-height: 100px;
            }

            .result-total {
                flex-direction: column;
                align-items: flex-start;
                gap: 4px;
            }

            .result-total .valor {
                font-size: 1.1rem;
            }
        }

        @media (max-width: 400px) {
            .container {
                padding: 20px 14px 18px;
            }

            .header h1 {
                font-size: 1.3rem;
            }

            .formulas .rango-item {
                font-size: 0.6rem;
            }

            .rangos-grid-result {
                grid-template-columns: 1fr;
            }

            .form-group input {
                padding: 10px 12px;
                font-size: 0.85rem;
            }

            .btn-calcular {
                padding: 12px;
                font-size: 0.8rem;
            }

            .result-card .label {
                font-size: 0.65rem;
            }

            .result-card .valor {
                font-size: 0.85rem;
            }

            .stocks-texto {
                font-size: 0.65rem;
                max-height: 80px;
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
            <a href="semana5.jsp"><i class="fas fa-hat-wizard"></i><span class="crumb-label">Semana 5</span></a>
            <span class="sep">/</span>
            <span class="current">Ejercicio 06</span>
        </div>
    </nav>
    

    <!-- ============================================================
    FONDO CON PATRÓN DE CÓDIGO
    ============================================================ -->
    <div class="bg-container">
        <div class="code-pattern"></div>
        <div class="glow-spot"></div>
    </div>

    <!-- ============================================================
    CONTENEDOR PRINCIPAL
    ============================================================ -->
    <div class="container">

        <!-- ====== BOTÓN VOLVER ====== -->
        <a href="index.jsp" class="back-link">
            <i class="fas fa-arrow-left"></i> Volver al menú
        </a>

        <!-- ====== HEADER ====== -->
        <div class="header">
            <span class="badge">
                <i class="fas fa-code"></i> ejercicio 06 · semana 04
            </span>
            <h1>
                <i class="fas fa-boxes box-icon"></i>
                <span class="highlight">Stock Aleatorio</span>
            </h1>
            <p class="descripcion">
                Genera stock <span class="hl-random">aleatorio</span> para N productos
                (valores 0-200) y clasifica por rangos.
            </p>
        </div>

        <!-- ====== RANGOS ====== -->
        <div class="formulas">
            <h3><i class="fas fa-chart-bar"></i> rangos</h3>
            <div class="rangos-grid">
                <div class="rango-item">
                    <span class="dot dot-a"></span>
                    <span class="label">a)</span>
                    <span class="cond">Stock &lt; 50</span>
                </div>
                <div class="rango-item">
                    <span class="dot dot-b"></span>
                    <span class="label">b)</span>
                    <span class="cond">50 ≤ Stock &lt; 100</span>
                </div>
                <div class="rango-item">
                    <span class="dot dot-c"></span>
                    <span class="label">c)</span>
                    <span class="cond">100 ≤ Stock &lt; 150</span>
                </div>
                <div class="rango-item">
                    <span class="dot dot-d"></span>
                    <span class="label">d)</span>
                    <span class="cond">Stock ≥ 150</span>
                </div>
            </div>
        </div>

        <!-- ====== FORMULARIO ====== -->
        <form action="calcular06" method="POST">

            <div class="form-group">
                <label for="cantidadProductos">
                    <i class="fas fa-cubes"></i> Cantidad de productos
                </label>
                <input
                    type="number"
                    name="cantidadProductos"
                    id="cantidadProductos"
                    min="1"
                    placeholder="Ejemplo: 100"
                    required
                >
            </div>

            <button type="submit" class="btn-calcular">
                <i class="fas fa-calculator"></i> Generar con Java
            </button>
        </form>

        <!-- ====== ERROR ====== -->
        <% if (request.getAttribute("error") != null) { %>
            <div class="error-msg">
                <i class="fas fa-exclamation-triangle"></i>
                <%= request.getAttribute("error") %>
            </div>
        <% } %>

        <!-- ====== RESULTADOS ====== -->
        <% if (request.getAttribute("rangoA") != null) { %>
            <div class="resultados">

                <div class="result-card">
                    <span class="label">
                        <span class="dot dot-cyan"></span>
                        <i class="fas fa-cubes"></i> Cantidad de Productos
                    </span>
                    <span class="valor"><%= request.getAttribute("cantidadProductos") %></span>
                </div>

                <div class="stocks-container">
                    <span class="label">
                        <i class="fas fa-list"></i> Stocks Generados
                    </span>
                    <div class="stocks-texto"><%= request.getAttribute("listaStocks") %></div>
                </div>

                <div class="rangos-grid-result">
                    <div class="result-card">
                        <span class="label">
                            <span class="dot dot-a"></span>
                            <i class="fas fa-arrow-down"></i> Stock &lt; 50
                        </span>
                        <span class="valor red">
                            <%= request.getAttribute("rangoA") %>
                            <span class="unidad">prod.</span>
                        </span>
                    </div>
                    <div class="result-card">
                        <span class="label">
                            <span class="dot dot-b"></span>
                            <i class="fas fa-arrows-alt-h"></i> 50 – 99
                        </span>
                        <span class="valor orange">
                            <%= request.getAttribute("rangoB") %>
                            <span class="unidad">prod.</span>
                        </span>
                    </div>
                    <div class="result-card">
                        <span class="label">
                            <span class="dot dot-c"></span>
                            <i class="fas fa-arrows-alt-h"></i> 100 – 149
                        </span>
                        <span class="valor yellow">
                            <%= request.getAttribute("rangoC") %>
                            <span class="unidad">prod.</span>
                        </span>
                    </div>
                    <div class="result-card">
                        <span class="label">
                            <span class="dot dot-d"></span>
                            <i class="fas fa-arrow-up"></i> Stock ≥ 150
                        </span>
                        <span class="valor green">
                            <%= request.getAttribute("rangoD") %>
                            <span class="unidad">prod.</span>
                        </span>
                    </div>
                </div>

                <div class="result-total">
                    <span class="label">
                        <i class="fas fa-check-circle"></i> Total Clasificado
                    </span>
                    <span class="valor">
                        <%= Integer.parseInt(request.getAttribute("rangoA").toString()) +
                            Integer.parseInt(request.getAttribute("rangoB").toString()) +
                            Integer.parseInt(request.getAttribute("rangoC").toString()) +
                            Integer.parseInt(request.getAttribute("rangoD").toString()) %>
                    </span>
                </div>

            </div>
        <% } %>

        <!-- ====== FOOTER ====== -->
        <div class="footer-pagina">
            <span class="mark">
                <i class="fas fa-terminal"></i> // Shirley Yahana Pérez Ramos · Programación Web <i class="fas fa-terminal"></i>
            </span>
        </div>

    </div>


    <footer class="site-footer">
        ✨ Semana 5 · Shirley Yahana Pérez Ramos · <a href="../../index.jsp">Ver portafolio completo</a> ✨
    </footer>
</body>
</html>