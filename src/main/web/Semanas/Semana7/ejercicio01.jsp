<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ejercicio 01 · Contador de Vocales | Shirley Yahana Pérez Ramos</title>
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
                radial-gradient(ellipse at 25% 40%, rgba(247, 37, 133, 0.03) 0%, transparent 55%),
                radial-gradient(ellipse at 75% 50%, rgba(114, 9, 183, 0.02) 0%, transparent 50%),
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
            left: -150px;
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

        .header h1 .font-icon {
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

        .form-group textarea {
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
            resize: vertical;
            min-height: 100px;
        }

        .form-group textarea:focus {
            border-color: var(--accent-cyan);
            box-shadow: 0 0 0 3px rgba(247, 37, 133, 0.04);
        }

        .form-group textarea::placeholder {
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
            padding: 12px 16px;
            margin-bottom: 6px;
            text-align: center;
        }

        .result-card .label {
            font-size: 0.72rem;
            font-weight: 500;
            color: var(--text-muted);
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .result-card .label i {
            color: var(--accent-cyan);
            opacity: 0.3;
            margin-right: 6px;
        }

        .result-card .valor {
            font-family: var(--font-mono);
            font-size: 2.2rem;
            font-weight: 800;
            color: var(--accent-cyan);
        }

        .vocales-grid {
            display: grid;
            grid-template-columns: repeat(5, 1fr);
            gap: 8px;
            margin-top: 8px;
        }

        .vocal-item {
            background: var(--bg-code);
            border: 1px solid var(--border-subtle);
            border-radius: var(--radius-sm);
            padding: 12px 8px;
            text-align: center;
            transition: var(--transition);
        }

        .vocal-item:hover {
            border-color: var(--border-hover);
        }

        .vocal-item .letra {
            font-family: var(--font-mono);
            font-size: 1.3rem;
            font-weight: 700;
            color: var(--accent-cyan);
        }

        .vocal-item .cantidad {
            font-family: var(--font-mono);
            font-size: 1rem;
            color: var(--text-secondary);
            margin-top: 2px;
        }

        .vocal-item .cantidad.zero {
            color: var(--text-muted);
            opacity: 0.3;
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

            .vocales-grid {
                grid-template-columns: repeat(3, 1fr);
            }

            .vocal-item .letra {
                font-size: 1.1rem;
            }

            .vocal-item .cantidad {
                font-size: 0.85rem;
            }

            .result-card .valor {
                font-size: 1.8rem;
            }
        }

        @media (max-width: 400px) {
            .container {
                padding: 20px 14px 18px;
            }

            .header h1 {
                font-size: 1.3rem;
            }

            .vocales-grid {
                grid-template-columns: repeat(2, 1fr);
            }

            .form-group textarea {
                padding: 10px 12px;
                font-size: 0.85rem;
                min-height: 80px;
            }

            .btn-calcular {
                padding: 12px;
                font-size: 0.8rem;
            }

            .result-card .valor {
                font-size: 1.5rem;
            }

            .vocal-item .letra {
                font-size: 0.95rem;
            }

            .vocal-item .cantidad {
                font-size: 0.75rem;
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
            <span class="current">Ejercicio 01</span>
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
                <i class="fas fa-code"></i> ejercicio 01 · semana 07
            </span>
            <h1>
                <i class="fas fa-font font-icon"></i>
                <span class="highlight">Contador de Vocales</span>
            </h1>
            <p class="descripcion">
                Ingresa una frase y cuenta cuántas vocales (a, e, i, o, u) contiene.
            </p>
        </div>

        <!-- ====== MÉTODOS ====== -->
        <div class="metodos">
            <h3><i class="fas fa-code"></i> métodos utilizados</h3>
            <span class="tag">toLowerCase()</span>
            <span class="tag">charAt()</span>
            <span class="tag">for</span>
            <span class="tag">if</span>
        </div>

        <!-- ====== FORMULARIO ====== -->
        <form action="calcular01" method="POST">

            <div class="form-group">
                <label for="frase">
                    <i class="fas fa-keyboard"></i> Ingrese una frase
                </label>
                <textarea
                    name="frase"
                    id="frase"
                    placeholder="Ejemplo: Hola Mundo, este es Java"
                    required
                ></textarea>
            </div>

            <button type="submit" class="btn-calcular">
                <i class="fas fa-calculator"></i> Contar Vocales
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
        <% if (request.getAttribute("totalVocales") != null) { %>
            <div class="resultados">

                <div class="result-card">
                    <div class="label">
                        <i class="fas fa-font"></i> Total de Vocales
                    </div>
                    <div class="valor"><%= request.getAttribute("totalVocales") %></div>
                </div>

                <div class="vocales-grid">
                    <div class="vocal-item">
                        <div class="letra">A</div>
                        <div class="cantidad <%= Integer.parseInt(request.getAttribute("vocalA").toString()) == 0 ? "zero" : "" %>">
                            <%= request.getAttribute("vocalA") %>
                        </div>
                    </div>
                    <div class="vocal-item">
                        <div class="letra">E</div>
                        <div class="cantidad <%= Integer.parseInt(request.getAttribute("vocalE").toString()) == 0 ? "zero" : "" %>">
                            <%= request.getAttribute("vocalE") %>
                        </div>
                    </div>
                    <div class="vocal-item">
                        <div class="letra">I</div>
                        <div class="cantidad <%= Integer.parseInt(request.getAttribute("vocalI").toString()) == 0 ? "zero" : "" %>">
                            <%= request.getAttribute("vocalI") %>
                        </div>
                    </div>
                    <div class="vocal-item">
                        <div class="letra">O</div>
                        <div class="cantidad <%= Integer.parseInt(request.getAttribute("vocalO").toString()) == 0 ? "zero" : "" %>">
                            <%= request.getAttribute("vocalO") %>
                        </div>
                    </div>
                    <div class="vocal-item">
                        <div class="letra">U</div>
                        <div class="cantidad <%= Integer.parseInt(request.getAttribute("vocalU").toString()) == 0 ? "zero" : "" %>">
                            <%= request.getAttribute("vocalU") %>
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