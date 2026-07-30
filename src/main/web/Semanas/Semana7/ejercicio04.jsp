<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ejercicio 04 · Enmascarador de Tarjetas | Shirley Yahana Pérez Ramos</title>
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
            right: -150px;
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
            max-width: 620px;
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

        .header h1 .card-icon {
            color: var(--accent-cyan);
            -webkit-text-fill-color: var(--accent-cyan);
            opacity: 0.4;
        }

        .header .descripcion {
            color: var(--text-secondary);
            font-size: 0.92rem;
            line-height: 1.7;
        }

        /* ============================================================
           MÉTODOS
           ============================================================ */
        .metodos {
            background: var(--bg-code);
            border: 1px solid var(--border-subtle);
            border-radius: var(--radius-sm);
            padding: 16px 20px;
            margin-bottom: 24px;
            text-align: center;
        }

        .metodos h3 {
            font-family: var(--font-mono);
            font-size: 0.65rem;
            color: var(--text-muted);
            letter-spacing: 3px;
            text-transform: uppercase;
            margin-bottom: 10px;
        }

        .metodos h3 i {
            color: var(--accent-cyan);
            margin-right: 6px;
        }

        .metodos .tag {
            display: inline-block;
            font-family: var(--font-mono);
            font-size: 0.7rem;
            color: var(--accent-cyan);
            background: rgba(247, 37, 133, 0.04);
            border: 1px solid rgba(247, 37, 133, 0.08);
            padding: 4px 14px;
            border-radius: 20px;
            margin: 3px 4px;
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
            font-family: var(--font-mono);
            transition: var(--transition);
            outline: none;
            letter-spacing: 3px;
        }

        .form-group input:focus {
            border-color: var(--accent-cyan);
            box-shadow: 0 0 0 3px rgba(247, 37, 133, 0.04);
        }

        .form-group input::placeholder {
            color: var(--text-muted);
            opacity: 0.3;
            font-size: 0.85rem;
            letter-spacing: 2px;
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
            padding: 16px 20px;
            margin-bottom: 6px;
            text-align: center;
        }

        .result-card:last-child {
            margin-bottom: 0;
        }

        .result-card .label {
            font-size: 0.7rem;
            font-weight: 600;
            color: var(--text-muted);
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .result-card .label i {
            color: var(--accent-cyan);
            opacity: 0.3;
            margin-right: 6px;
        }

        .result-card .tarjeta-original {
            font-family: var(--font-mono);
            font-size: 1.2rem;
            color: var(--text-secondary);
            letter-spacing: 4px;
            padding: 8px 0;
            border-bottom: 1px solid var(--border-subtle);
        }

        /* Tarjeta enmascarada estilo físico */
        .tarjeta-mascara {
            position: relative;
            background: linear-gradient(145deg, #1a1030, #241a3d);
            border: 1px solid rgba(247, 37, 133, 0.12);
            border-radius: 16px;
            padding: 24px 28px;
            margin-top: 4px;
            overflow: hidden;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.3);
        }

        .tarjeta-mascara::before {
            content: '';
            position: absolute;
            top: -50%;
            right: -20%;
            width: 200px;
            height: 200px;
            border-radius: 50%;
            background: radial-gradient(circle, rgba(247, 37, 133, 0.03), transparent 70%);
            pointer-events: none;
        }

        .tarjeta-mascara .chip {
            display: flex;
            align-items: center;
            gap: 10px;
            margin-bottom: 16px;
        }

        .tarjeta-mascara .chip i {
            font-size: 1.8rem;
            color: var(--accent-yellow);
            opacity: 0.4;
        }

        .tarjeta-mascara .chip .chip-line {
            flex: 1;
            height: 2px;
            background: linear-gradient(90deg, rgba(247, 37, 133, 0.1), transparent);
        }

        .tarjeta-mascara .numero {
            font-family: var(--font-mono);
            font-size: 1.8rem;
            font-weight: 700;
            letter-spacing: 6px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 2px;
            flex-wrap: wrap;
        }

        .tarjeta-mascara .numero .asteriscos {
            color: var(--text-muted);
            opacity: 0.3;
            letter-spacing: 6px;
        }

        .tarjeta-mascara .numero .ultimos {
            color: var(--accent-cyan);
            background: rgba(247, 37, 133, 0.04);
            padding: 2px 12px;
            border-radius: 6px;
            border: 1px solid rgba(247, 37, 133, 0.06);
        }

        .tarjeta-mascara .footer-card {
            display: flex;
            justify-content: space-between;
            align-items: flex-end;
            margin-top: 16px;
            padding-top: 12px;
            border-top: 1px solid rgba(255, 255, 255, 0.03);
        }

        .tarjeta-mascara .footer-card .label-card {
            font-size: 0.5rem;
            text-transform: uppercase;
            letter-spacing: 2px;
            color: var(--text-muted);
            opacity: 0.3;
        }

        .tarjeta-mascara .footer-card .label-card .brand {
            color: var(--text-secondary);
            opacity: 0.5;
            font-weight: 600;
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

            .tarjeta-mascara {
                padding: 18px 16px;
            }

            .tarjeta-mascara .numero {
                font-size: 1.3rem;
                letter-spacing: 4px;
            }

            .tarjeta-mascara .numero .asteriscos {
                letter-spacing: 4px;
            }

            .tarjeta-mascara .chip i {
                font-size: 1.4rem;
            }

            .result-card .tarjeta-original {
                font-size: 1rem;
                letter-spacing: 2px;
            }
        }

        @media (max-width: 400px) {
            .container {
                padding: 20px 14px 18px;
            }

            .header h1 {
                font-size: 1.3rem;
            }

            .form-group input {
                padding: 10px 12px;
                font-size: 0.85rem;
                letter-spacing: 2px;
            }

            .btn-calcular {
                padding: 12px;
                font-size: 0.8rem;
            }

            .tarjeta-mascara {
                padding: 14px 12px;
            }

            .tarjeta-mascara .numero {
                font-size: 1rem;
                letter-spacing: 2px;
            }

            .tarjeta-mascara .numero .asteriscos {
                letter-spacing: 2px;
            }

            .tarjeta-mascara .numero .ultimos {
                padding: 2px 8px;
            }

            .tarjeta-mascara .chip i {
                font-size: 1.2rem;
            }

            .result-card .tarjeta-original {
                font-size: 0.85rem;
                letter-spacing: 1px;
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
            <a href="semana7.jsp"><i class="fas fa-hat-wizard"></i><span class="crumb-label">Semana 7</span></a>
            <span class="sep">/</span>
            <span class="current">Ejercicio 04</span>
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
                <i class="fas fa-code"></i> ejercicio 04 · semana 07
            </span>
            <h1>
                <i class="fas fa-credit-card card-icon"></i>
                <span class="highlight">Enmascarador de Tarjetas</span>
            </h1>
            <p class="descripcion">
                Ingresa un número de tarjeta de 16 dígitos y muestra solo los últimos 4.
            </p>
        </div>

        <!-- ====== MÉTODOS ====== -->
        <div class="metodos">
            <h3><i class="fas fa-code"></i> métodos utilizados</h3>
            <span class="tag">substring()</span>
            <span class="tag">repeat()</span>
            <span class="tag">length()</span>
            <span class="tag">replace()</span>
        </div>

        <!-- ====== FORMULARIO ====== -->
        <form action="calcular04" method="POST">

            <div class="form-group">
                <label for="tarjeta">
                    <i class="fas fa-credit-card"></i> Número de Tarjeta (16 dígitos)
                </label>
                <input
                    type="text"
                    name="tarjeta"
                    id="tarjeta"
                    maxlength="16"
                    placeholder="1234 5678 9012 3456"
                    required
                >
            </div>

            <button type="submit" class="btn-calcular">
                <i class="fas fa-mask"></i> Enmascarar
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
        <% if (request.getAttribute("mascara") != null) { %>
            <div class="resultados">

                <div class="result-card">
                    <div class="label">
                        <i class="fas fa-credit-card"></i> Número Original
                    </div>
                    <div class="tarjeta-original"><%= request.getAttribute("original") %></div>
                </div>

                <div class="result-card" style="border-color: rgba(247, 37, 133, 0.08);">
                    <div class="label">
                        <i class="fas fa-mask"></i> Tarjeta Enmascarada
                    </div>
                    <div class="tarjeta-mascara">
                        <div class="chip">
                            <i class="fas fa-microchip"></i>
                            <span class="chip-line"></span>
                        </div>
                        <div class="numero">
                            <span class="asteriscos"><%= request.getAttribute("asteriscos") %></span>
                            <span class="ultimos"><%= request.getAttribute("ultimos4") %></span>
                        </div>
                        <div class="footer-card">
                            <span class="label-card">Tarjeta</span>
                            <span class="label-card"><span class="brand">●●●●</span></span>
                        </div>
                    </div>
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
        ✨ Semana 7 · Shirley Yahana Pérez Ramos · <a href="../../index.jsp">Ver portafolio completo</a> ✨
    </footer>
</body>
</html>