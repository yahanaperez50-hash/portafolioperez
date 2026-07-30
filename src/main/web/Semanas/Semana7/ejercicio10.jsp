<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ejercicio 10 · Contador de Palabras | Shirley Yahana Pérez Ramos</title>
    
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
           BOTÓN VOLVER
           ============================================================ */
        .back-link {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            color: var(--text-secondary);
            text-decoration: none;
            font-size: 0.85rem;
            font-weight: 500;
            font-family: var(--font-sans);
            transition: var(--transition);
            margin-bottom: 28px;
            padding: 8px 16px;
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
            max-width: 700px;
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
            font-size: 0.65rem;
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

        .header .descripcion {
            color: var(--text-secondary);
            font-size: 0.95rem;
            line-height: 1.7;
        }

        /* ============================================================
           MÉTODOS
           ============================================================ */
        .metodos {
            background: var(--bg-code);
            border: 1px solid var(--border-subtle);
            border-radius: var(--radius-sm);
            padding: 16px 24px;
            margin-bottom: 28px;
            text-align: center;
        }

        .metodos h3 {
            font-family: var(--font-mono);
            font-size: 0.7rem;
            color: var(--text-muted);
            letter-spacing: 3px;
            text-transform: uppercase;
            margin-bottom: 8px;
        }

        .metodos h3 i {
            color: var(--accent-cyan);
            margin-right: 6px;
        }

        .metodos .tag {
            display: inline-block;
            font-family: var(--font-mono);
            font-size: 0.75rem;
            color: var(--accent-cyan);
            background: rgba(247, 37, 133, 0.04);
            border: 1px solid rgba(247, 37, 133, 0.08);
            padding: 4px 14px;
            border-radius: 40px;
            margin: 3px;
            letter-spacing: 0.5px;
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

        .form-group textarea {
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
            resize: vertical;
            min-height: 120px;
            line-height: 1.7;
        }

        .form-group textarea:focus {
            border-color: var(--accent-cyan);
            box-shadow: 0 0 0 3px rgba(247, 37, 133, 0.04);
        }

        .form-group textarea::placeholder {
            color: var(--text-muted);
            opacity: 0.3;
            font-size: 0.85rem;
            font-family: var(--font-sans);
        }

        .btn-calcular {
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
            padding: 20px 24px;
            margin-bottom: 14px;
            text-align: center;
            transition: var(--transition);
        }

        .result-card:hover {
            border-color: var(--border-hover);
        }

        .result-card .label {
            font-size: 0.7rem;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 1px;
            color: var(--text-muted);
            margin-bottom: 8px;
        }

        .result-card .label i {
            color: var(--accent-cyan);
            opacity: 0.3;
            margin-right: 8px;
        }

        .result-card .valor-principal {
            font-family: var(--font-mono);
            font-size: 3rem;
            font-weight: 800;
            background: linear-gradient(135deg, var(--accent-cyan), var(--accent-purple));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            line-height: 1.2;
        }

        /* ============================================================
           PALABRAS GRID
           ============================================================ */
        .palabras-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 12px;
            margin-top: 14px;
        }

        .palabra-item {
            background: var(--bg-code);
            border: 1px solid var(--border-subtle);
            border-radius: var(--radius-sm);
            padding: 16px 20px;
            text-align: center;
            transition: var(--transition);
        }

        .palabra-item:hover {
            border-color: var(--border-hover);
        }

        .palabra-item .tipo {
            font-family: var(--font-mono);
            font-size: 0.6rem;
            color: var(--text-muted);
            letter-spacing: 1px;
            text-transform: uppercase;
            margin-bottom: 6px;
        }

        .palabra-item .tipo i {
            color: var(--accent-cyan);
            opacity: 0.3;
            margin-right: 4px;
        }

        .palabra-item .palabra {
            font-family: var(--font-mono);
            font-size: 1.2rem;
            font-weight: 700;
            color: var(--accent-cyan);
            word-break: break-all;
        }

        /* ============================================================
           ESTADÍSTICAS ADICIONALES
           ============================================================ */
        .stats-container {
            display: flex;
            gap: 12px;
            margin-top: 14px;
            flex-wrap: wrap;
            justify-content: center;
        }

        .stat-item {
            font-family: var(--font-mono);
            font-size: 0.7rem;
            color: var(--text-muted);
            background: rgba(0, 0, 0, 0.2);
            padding: 6px 14px;
            border-radius: 40px;
            border: 1px solid var(--border-subtle);
        }

        .stat-item span {
            color: var(--accent-cyan);
            font-weight: 700;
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
            margin-top: 20px;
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
            font-size: 0.7rem;
            font-family: var(--font-mono);
        }

        .footer-pagina p {
            margin: 4px 0;
            line-height: 1.6;
        }

        .footer-pagina .mark {
            opacity: 0.3;
            letter-spacing: 2px;
        }

        .footer-pagina i {
            color: var(--accent-cyan);
            opacity: 0.3;
            margin-right: 4px;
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
                padding: 16px 18px;
            }

            .result-card .valor-principal {
                font-size: 2.5rem;
            }

            .palabras-grid {
                grid-template-columns: 1fr;
                gap: 10px;
            }

            .palabra-item {
                padding: 12px 16px;
            }

            .form-group textarea {
                font-size: 0.85rem;
                min-height: 100px;
            }

            .stats-container {
                gap: 8px;
            }
        }

        @media (max-width: 400px) {
            .container {
                padding: 20px 14px 18px;
            }

            .header h1 {
                font-size: 1.3rem;
            }

            .form-group textarea {
                padding: 10px 12px;
                font-size: 0.8rem;
                min-height: 80px;
            }

            .btn-calcular {
                padding: 12px;
                font-size: 0.8rem;
            }

            .metodos .tag {
                font-size: 0.65rem;
                padding: 3px 10px;
            }

            .result-card .valor-principal {
                font-size: 2rem;
            }

            .palabra-item .palabra {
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
            <a href="semana7.jsp"><i class="fas fa-hat-wizard"></i><span class="crumb-label">Semana 7</span></a>
            <span class="sep">/</span>
            <span class="current">Ejercicio 10</span>
        </div>
    </nav>
    

    <!-- ============================================================
    FONDO
    ============================================================ -->
    <div class="bg-container">
        <div class="grid"></div>
    </div>

    <!-- ============================================================
    CONTENEDOR PRINCIPAL
    ============================================================ -->
    <div class="container">

        <a href="index.jsp" class="back-link">
            <i class="fas fa-arrow-left"></i> Volver al menú
        </a>

        <div class="header">
            <span class="badge"><i class="fas fa-code"></i> ejercicio 10 · semana 02</span>
            <h1>
                <span class="highlight">Contador de Palabras</span>
            </h1>
            <p class="descripcion">
                Ingresa un párrafo y cuenta las palabras, mostrando la primera, la última y estadísticas del texto.
            </p>
        </div>

        <!-- ====== MÉTODOS ====== -->
        <div class="metodos">
            <h3><i class="fas fa-terminal"></i> métodos utilizados</h3>
            <span class="tag"><i class="fas fa-code"></i> trim()</span>
            <span class="tag"><i class="fas fa-code"></i> split()</span>
            <span class="tag"><i class="fas fa-code"></i> length</span>
            <span class="tag"><i class="fas fa-code-branch"></i> split("\\s+")</span>
        </div>

        <!-- ====== FORMULARIO ====== -->
        <form action="${pageContext.request.contextPath}/Semanas/Semana7/calcular10" method="POST">

            <div class="form-group">
                <label for="parrafo">
                    <i class="fas fa-paragraph"></i> Ingrese un párrafo
                </label>
                <textarea name="parrafo" id="parrafo" placeholder="Escribe un párrafo completo aquí..." required></textarea>
            </div>

            <button type="submit" class="btn-calcular">
                <i class="fas fa-calculator"></i> Contar palabras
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
        <% if (request.getAttribute("totalPalabras") != null) { %>
            <div class="resultados">
                <div class="result-card">
                    <div class="label"><i class="fas fa-hashtag"></i> total de palabras</div>
                    <div class="valor-principal"><%= request.getAttribute("totalPalabras") %></div>
                </div>

                <div class="palabras-grid">
                    <div class="palabra-item">
                        <div class="tipo"><i class="fas fa-step-backward"></i> primera palabra</div>
                        <div class="palabra"><%= request.getAttribute("primeraPalabra") %></div>
                    </div>
                    <div class="palabra-item">
                        <div class="tipo"><i class="fas fa-step-forward"></i> última palabra</div>
                        <div class="palabra"><%= request.getAttribute("ultimaPalabra") %></div>
                    </div>
                </div>

                <div class="stats-container">
                    <div class="stat-item">
                        <i class="fas fa-arrow-right" style="color:var(--accent-cyan);opacity:0.3;"></i>
                        <span><%= request.getAttribute("caracteres") %></span> caracteres
                    </div>
                    <div class="stat-item">
                        <i class="fas fa-arrow-right" style="color:var(--accent-green);opacity:0.3;"></i>
                        <span><%= request.getAttribute("caracteresSinEspacios") %></span> sin espacios
                    </div>
                    <div class="stat-item">
                        <i class="fas fa-arrow-right" style="color:var(--accent-orange);opacity:0.3;"></i>
                        <span><%= request.getAttribute("promedioPalabra") %></span> letras/palabra
                    </div>
                </div>
            </div>
        <% } %>

        <!-- ====== FOOTER ====== -->
        <div class="footer-pagina">
            <p><i class="fas fa-code"></i> // Shirley Yahana Pérez Ramos · Programación Web</p>
            <p><span class="mark">// Diseño &amp; Desarrollo · IESTP</span></p>
        </div>

    </div>


    <footer class="site-footer">
        ✨ Semana 7 · Shirley Yahana Pérez Ramos · <a href="../../index.jsp">Ver portafolio completo</a> ✨
    </footer>
</body>
</html>