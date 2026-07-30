<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ejercicio 03 · Estacionamiento | Shirley Yahana Pérez Ramos</title>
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
                radial-gradient(ellipse at 25% 45%, rgba(247, 37, 133, 0.03) 0%, transparent 55%),
                radial-gradient(ellipse at 75% 35%, rgba(114, 9, 183, 0.02) 0%, transparent 50%),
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
            width: 450px;
            height: 450px;
            border-radius: 50%;
            background: radial-gradient(circle, rgba(247, 37, 133, 0.015) 0%, transparent 70%);
            bottom: -100px;
            right: -100px;
            animation: pulseGlow 13s ease-in-out infinite alternate;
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
            max-width: 580px;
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

        .header h1 .park-icon {
            color: var(--accent-cyan);
            -webkit-text-fill-color: var(--accent-cyan);
            opacity: 0.5;
        }

        .header .descripcion {
            color: var(--text-secondary);
            font-size: 0.92rem;
            line-height: 1.7;
        }

        .header .descripcion .hl-fraccion {
            color: var(--accent-yellow);
            font-weight: 600;
            font-family: var(--font-mono);
        }

        /* ============================================================
           TARIFAS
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

        .formulas .formula {
            font-family: var(--font-mono);
            font-size: 0.72rem;
            color: var(--text-secondary);
            padding: 4px 0;
            border-bottom: 1px solid var(--border-subtle);
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 6px;
            flex-wrap: wrap;
        }

        .formulas .formula:last-child {
            border-bottom: none;
        }

        .formulas .formula .hl-cyan { color: var(--accent-cyan); }
        .formulas .formula .hl-green { color: var(--accent-green); }
        .formulas .formula .hl-orange { color: var(--accent-orange); }
        .formulas .formula .hl-pink { color: var(--accent-pink); }

        /* ============================================================
           FORMULARIO
           ============================================================ */
        .form-group {
            margin-bottom: 16px;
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

        .hora-row {
            display: flex;
            gap: 12px;
        }

        .hora-row .form-group {
            flex: 1;
            margin-bottom: 0;
        }

        .hora-row .form-group input {
            text-align: center;
        }

        .label-hora {
            display: block;
            color: var(--text-muted);
            font-size: 0.7rem;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            margin-top: 14px;
            margin-bottom: 6px;
        }

        .label-hora i {
            color: var(--accent-cyan);
            opacity: 0.4;
            margin-right: 8px;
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
            margin-top: 8px;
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
        .dot-green { background: var(--accent-green); }
        .dot-orange { background: var(--accent-orange); }
        .dot-pink { background: var(--accent-pink); }
        .dot-yellow { background: var(--accent-yellow); }
        .dot-purple { background: var(--accent-purple); }

        .result-card .valor {
            font-family: var(--font-mono);
            font-size: 1rem;
            font-weight: 700;
            color: var(--accent-cyan);
            text-align: right;
        }

        .result-card .valor.green { color: var(--accent-green); }
        .result-card .valor.orange { color: var(--accent-orange); }
        .result-card .valor.yellow { color: var(--accent-yellow); }
        .result-card .valor.pink { color: var(--accent-pink); }
        .result-card .valor.purple { color: var(--accent-purple); }

        .result-card .unidad {
            font-size: 0.6rem;
            color: var(--text-muted);
            opacity: 0.5;
            font-family: var(--font-mono);
            margin-left: 4px;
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

            .formulas .formula {
                font-size: 0.65rem;
            }

            .result-total {
                flex-direction: column;
                align-items: flex-start;
                gap: 4px;
            }

            .result-total .valor {
                font-size: 1.1rem;
            }

            .hora-row {
                flex-direction: column;
                gap: 10px;
            }

            .hora-row .form-group {
                margin-bottom: 0;
            }
        }

        @media (max-width: 400px) {
            .container {
                padding: 20px 14px 18px;
            }

            .header h1 {
                font-size: 1.3rem;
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
            <a href="semana4.jsp"><i class="fas fa-hat-wizard"></i><span class="crumb-label">Semana 4</span></a>
            <span class="sep">/</span>
            <span class="current">Ejercicio 03</span>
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
                <i class="fas fa-code"></i> ejercicio 03 · semana 02
            </span>
            <h1>
                <i class="fas fa-parking park-icon"></i>
                <span class="highlight">Estacionamiento</span>
            </h1>
            <p class="descripcion">
                Tarifa de estacionamiento según el día de la semana.
                Se cobra por hora o <span class="hl-fraccion">fracción</span> (redondeo al alza).
            </p>
        </div>

        <!-- ====== TARIFAS ====== -->
        <div class="formulas">
            <h3><i class="fas fa-function"></i> tarifas</h3>
            <div class="formula">
                <span class="hl-cyan">Lunes a Jueves</span> S/ 3.50/hora
            </div>
            <div class="formula">
                <span class="hl-green">Viernes y Sábado</span> S/ 4.50/hora
            </div>
            <div class="formula">
                <span class="hl-orange">Domingo</span> S/ 2.50/hora
            </div>
        </div>

        <!-- ====== FORMULARIO ====== -->
        <form action="calcular03" method="POST">

            <div class="form-group">
                <label for="dia">
                    <i class="fas fa-calendar-day"></i> Día de la semana
                </label>
                <select name="dia" id="dia" required>
                    <option value="">Seleccione...</option>
                    <option value="lunes">Lunes</option>
                    <option value="martes">Martes</option>
                    <option value="miercoles">Miércoles</option>
                    <option value="jueves">Jueves</option>
                    <option value="viernes">Viernes</option>
                    <option value="sabado">Sábado</option>
                    <option value="domingo">Domingo</option>
                </select>
            </div>

            <span class="label-hora">
                <i class="fas fa-sign-in-alt"></i> Hora de Entrada
            </span>
            <div class="hora-row">
                <div class="form-group">
                    <input type="number" name="horaEntrada" min="0" max="23" placeholder="Hora" required>
                </div>
                <div class="form-group">
                    <input type="number" name="minEntrada" min="0" max="59" placeholder="Min" required>
                </div>
            </div>

            <span class="label-hora">
                <i class="fas fa-sign-out-alt"></i> Hora de Salida
            </span>
            <div class="hora-row">
                <div class="form-group">
                    <input type="number" name="horaSalida" min="0" max="23" placeholder="Hora" required>
                </div>
                <div class="form-group">
                    <input type="number" name="minSalida" min="0" max="59" placeholder="Min" required>
                </div>
            </div>

            <button type="submit" class="btn-calcular">
                <i class="fas fa-calculator"></i> Calcular con Java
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
        <% if (request.getAttribute("montoPagar") != null) { %>
            <div class="resultados">

                <div class="result-card">
                    <span class="label">
                        <span class="dot dot-purple"></span>
                        <i class="fas fa-calendar-day"></i> Día
                    </span>
                    <span class="valor purple" style="text-transform:capitalize;">
                        <%= request.getAttribute("dia") %>
                    </span>
                </div>

                <div class="result-card">
                    <span class="label">
                        <span class="dot dot-cyan"></span>
                        <i class="fas fa-sign-in-alt"></i> Hora de Entrada
                    </span>
                    <span class="valor">
                        <%= request.getAttribute("horaEntrada") %>
                        <span class="unidad">hrs</span>
                    </span>
                </div>

                <div class="result-card">
                    <span class="label">
                        <span class="dot dot-orange"></span>
                        <i class="fas fa-sign-out-alt"></i> Hora de Salida
                    </span>
                    <span class="valor orange">
                        <%= request.getAttribute("horaSalida") %>
                        <span class="unidad">hrs</span>
                    </span>
                </div>

                <div class="result-card">
                    <span class="label">
                        <span class="dot dot-yellow"></span>
                        <i class="fas fa-hourglass-half"></i> Tiempo Total
                    </span>
                    <span class="valor yellow">
                        <%= request.getAttribute("minutos") %>
                        <span class="unidad">min</span>
                    </span>
                </div>

                <div class="result-card">
                    <span class="label">
                        <span class="dot dot-pink"></span>
                        <i class="fas fa-clock"></i> Horas Cobradas
                    </span>
                    <span class="valor pink">
                        <%= request.getAttribute("horas") %>
                        <span class="unidad">horas</span>
                    </span>
                </div>

                <div class="result-card">
                    <span class="label">
                        <span class="dot dot-green"></span>
                        <i class="fas fa-tag"></i> Tarifa por Hora
                    </span>
                    <span class="valor green">S/ <%= request.getAttribute("tarifa") %></span>
                </div>

                <div class="result-total">
                    <span class="label">
                        <i class="fas fa-hand-holding-usd"></i> Monto a Pagar
                    </span>
                    <span class="valor">S/ <%= request.getAttribute("montoPagar") %></span>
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
        ✨ Semana 4 · Shirley Yahana Pérez Ramos · <a href="../../index.jsp">Ver portafolio completo</a> ✨
    </footer>
</body>
</html>