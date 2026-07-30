<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ejercicio 02 · Angelito Azules | Shirley Yahana Pérez Ramos</title>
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
                radial-gradient(ellipse at 30% 35%, rgba(247, 37, 133, 0.03) 0%, transparent 55%),
                radial-gradient(ellipse at 70% 65%, rgba(114, 9, 183, 0.02) 0%, transparent 50%),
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
            top: -150px;
            right: -150px;
            animation: pulseGlow 15s ease-in-out infinite alternate;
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

        .header h1 .bus-icon {
            color: var(--accent-cyan);
            -webkit-text-fill-color: var(--accent-cyan);
            opacity: 0.4;
        }

        .header .descripcion {
            color: var(--text-secondary);
            font-size: 0.92rem;
            line-height: 1.7;
        }

        .header .descripcion .hl-ruta {
            color: var(--accent-yellow);
            font-weight: 600;
            font-family: var(--font-mono);
        }

        .header .descripcion .hl-calidad {
            color: var(--accent-pink);
            font-weight: 600;
            font-family: var(--font-mono);
        }

        /* ============================================================
           TABLA DE PRECIOS
           ============================================================ */
        .tabla-precios {
            background: var(--bg-code);
            border: 1px solid var(--border-subtle);
            border-radius: var(--radius-sm);
            padding: 18px 20px;
            margin-bottom: 24px;
        }

        .tabla-precios h3 {
            font-family: var(--font-mono);
            font-size: 0.65rem;
            color: var(--text-muted);
            letter-spacing: 3px;
            text-transform: uppercase;
            margin-bottom: 12px;
            text-align: center;
        }

        .tabla-precios h3 i {
            color: var(--accent-cyan);
            margin-right: 6px;
        }

        .tabla-precios table {
            width: 100%;
            border-collapse: collapse;
            font-size: 0.8rem;
        }

        .tabla-precios th,
        .tabla-precios td {
            padding: 8px 12px;
            text-align: center;
            border-bottom: 1px solid var(--border-subtle);
        }

        .tabla-precios th {
            font-family: var(--font-mono);
            font-size: 0.6rem;
            color: var(--accent-cyan);
            text-transform: uppercase;
            letter-spacing: 1px;
            background: rgba(247, 37, 133, 0.02);
            border-bottom: 2px solid var(--border-hover);
        }

        .tabla-precios th:first-child {
            color: var(--text-muted);
        }

        .tabla-precios td {
            color: var(--text-secondary);
            font-family: var(--font-mono);
        }

        .tabla-precios td:first-child {
            color: var(--text-primary);
            font-family: var(--font-sans);
            font-weight: 600;
        }

        .tabla-precios td:not(:first-child) {
            color: var(--accent-cyan);
        }

        .tabla-precios tr:last-child td {
            border-bottom: none;
        }

        .tabla-precios .ruta-label {
            color: var(--text-muted);
            font-family: var(--font-mono);
            font-size: 0.55rem;
            text-transform: uppercase;
            letter-spacing: 1px;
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

        .form-group input,
        .form-group select {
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
            appearance: none;
            -webkit-appearance: none;
        }

        .form-group select {
            background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='12' height='8' viewBox='0 0 12 8'%3E%3Cpath d='M1 1l5 5 5-5' stroke='%236b7e94' stroke-width='1.5' fill='none' stroke-linecap='round'/%3E%3C/svg%3E");
            background-repeat: no-repeat;
            background-position: right 16px center;
            padding-right: 40px;
            cursor: pointer;
        }

        .form-group select option {
            background: var(--bg-card);
            color: var(--text-primary);
            padding: 10px;
        }

        .form-group input:focus,
        .form-group select:focus {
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
        .dot-purple { background: var(--accent-purple); }
        .dot-green { background: var(--accent-green); }
        .dot-orange { background: var(--accent-orange); }
        .dot-yellow { background: var(--accent-yellow); }
        .dot-pink { background: var(--accent-pink); }

        .result-card .valor {
            font-family: var(--font-mono);
            font-size: 1rem;
            font-weight: 700;
            color: var(--accent-cyan);
            text-align: right;
        }

        .result-card .valor.purple { color: var(--accent-purple); }
        .result-card .valor.green { color: var(--accent-green); }
        .result-card .valor.orange { color: var(--accent-orange); }
        .result-card .valor.yellow { color: var(--accent-yellow); }
        .result-card .valor.pink { color: var(--accent-pink); }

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

            .tabla-precios table {
                font-size: 0.7rem;
            }

            .tabla-precios th,
            .tabla-precios td {
                padding: 6px 8px;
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

            .tabla-precios {
                padding: 12px 14px;
            }

            .tabla-precios table {
                font-size: 0.6rem;
            }

            .tabla-precios th,
            .tabla-precios td {
                padding: 4px 6px;
            }

            .form-group input,
            .form-group select {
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
            <a href="semana6.jsp"><i class="fas fa-hat-wizard"></i><span class="crumb-label">Semana 6</span></a>
            <span class="sep">/</span>
            <span class="current">Ejercicio 02</span>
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
                <i class="fas fa-code"></i> ejercicio 02 · semana 05
            </span>
            <h1>
                <i class="fas fa-bus bus-icon"></i>
                <span class="highlight">Angelito Azules</span>
            </h1>
            <p class="descripcion">
                Venta de boletos de bus con descuentos por
                <span class="hl-ruta">ruta</span> y
                <span class="hl-calidad">calidad</span> de servicio.
            </p>
        </div>

        <!-- ====== TABLA DE PRECIOS ====== -->
        <div class="tabla-precios">
            <h3><i class="fas fa-tag"></i> precios por ruta y calidad</h3>
            <table>
                <thead>
                    <tr>
                        <th>Calidad</th>
                        <th><span class="ruta-label">Lima → Huánuco</span></th>
                        <th><span class="ruta-label">Lima → Huancayo</span></th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td>⭐ A</td>
                        <td>S/ 45</td>
                        <td>S/ 38</td>
                    </tr>
                    <tr>
                        <td>⭐ B</td>
                        <td>S/ 35</td>
                        <td>S/ 33</td>
                    </tr>
                    <tr>
                        <td>⭐ C</td>
                        <td>S/ 30</td>
                        <td>S/ 28</td>
                    </tr>
                </tbody>
            </table>
        </div>

        <!-- ====== FORMULARIO ====== -->
        <form action="calcular02" method="POST">

            <div class="form-group">
                <label for="ruta">
                    <i class="fas fa-route"></i> Ruta
                </label>
                <select name="ruta" id="ruta" required>
                    <option value="">Seleccione...</option>
                    <option value="Lima-Huanuco">🚌 Lima → Huánuco</option>
                    <option value="Lima-Huancayo">🚌 Lima → Huancayo</option>
                </select>
            </div>

            <div class="form-group">
                <label for="calidad">
                    <i class="fas fa-star"></i> Calidad de Servicio
                </label>
                <select name="calidad" id="calidad" required>
                    <option value="">Seleccione...</option>
                    <option value="A">⭐ Calidad A</option>
                    <option value="B">⭐ Calidad B</option>
                    <option value="C">⭐ Calidad C</option>
                </select>
            </div>

            <div class="form-group">
                <label for="cantidad">
                    <i class="fas fa-hashtag"></i> Cantidad de Boletos
                </label>
                <input
                    type="number"
                    name="cantidad"
                    id="cantidad"
                    min="1"
                    placeholder="Ejemplo: 5"
                    required
                >
            </div>

            <button type="submit" class="btn-calcular">
                <i class="fas fa-calculator"></i> Calcular Compra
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
        <% if (request.getAttribute("importeCompra") != null) { %>
            <div class="resultados">

                <div class="result-card">
                    <span class="label">
                        <span class="dot dot-purple"></span>
                        <i class="fas fa-route"></i> Ruta
                    </span>
                    <span class="valor purple"><%= request.getAttribute("ruta") %></span>
                </div>

                <div class="result-card">
                    <span class="label">
                        <span class="dot dot-pink"></span>
                        <i class="fas fa-star"></i> Calidad
                    </span>
                    <span class="valor pink"><%= request.getAttribute("calidad") %></span>
                </div>

                <div class="result-card">
                    <span class="label">
                        <span class="dot dot-cyan"></span>
                        <i class="fas fa-hashtag"></i> Cantidad de Boletos
                    </span>
                    <span class="valor"><%= request.getAttribute("cantidad") %></span>
                </div>

                <div class="result-card">
                    <span class="label">
                        <span class="dot dot-yellow"></span>
                        <i class="fas fa-receipt"></i> Importe de Compra
                    </span>
                    <span class="valor yellow">S/ <%= request.getAttribute("importeCompra") %></span>
                </div>

                <div class="result-card">
                    <span class="label">
                        <span class="dot dot-orange"></span>
                        <i class="fas fa-percent"></i> Descuento
                    </span>
                    <span class="valor orange">S/ <%= request.getAttribute("importeDescuento") %></span>
                </div>

                <div class="result-total">
                    <span class="label">
                        <i class="fas fa-hand-holding-usd"></i> Importe a Pagar
                    </span>
                    <span class="valor">S/ <%= request.getAttribute("importePagar") %></span>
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
        ✨ Semana 6 · Shirley Yahana Pérez Ramos · <a href="../../index.jsp">Ver portafolio completo</a> ✨
    </footer>
</body>
</html>