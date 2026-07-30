<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ejercicio 05 · Cubo | Shirley Yahana Pérez Ramos</title>
    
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
            max-width: 560px;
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
           CUBO VISUAL
           ============================================================ */
        .cubo-visual {
            width: 130px;
            height: 130px;
            margin: 0 auto 24px;
            display: flex;
            align-items: center;
            justify-content: center;
            position: relative;
        }
        .cubo-visual svg {
            width: 100%;
            height: 100%;
        }
        .cubo-visual polygon {
            fill: none;
            stroke: var(--accent-cyan);
            stroke-width: 1.5;
            opacity: 0.3;
        }
        .cubo-visual line {
            stroke: var(--accent-cyan);
            stroke-width: 1;
            opacity: 0.15;
            stroke-dasharray: 4,4;
        }
        .cubo-visual text {
            fill: var(--accent-cyan);
            opacity: 0.4;
            font-family: 'JetBrains Mono', monospace;
            font-size: 13px;
        }

        /* ============================================================
           FÓRMULAS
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
            font-size: 0.7rem;
            color: var(--text-muted);
            letter-spacing: 3px;
            text-transform: uppercase;
            margin-bottom: 10px;
        }
        .formulas h3 i {
            color: var(--accent-cyan);
            margin-right: 6px;
        }
        .formulas .formula {
            font-family: var(--font-mono);
            font-size: 0.95rem;
            color: var(--text-secondary);
            padding: 4px 0;
            border-bottom: 1px solid var(--border-subtle);
        }
        .formulas .formula:last-child {
            border-bottom: none;
        }
        .formulas .formula .hl {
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
            from { opacity: 0; transform: translateY(16px); }
            to { opacity: 1; transform: translateY(0); }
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
        }
        .result-card:last-child {
            margin-bottom: 0;
        }

        .result-card .label {
            font-size: 0.8rem;
            font-weight: 500;
            color: var(--text-muted);
            text-transform: uppercase;
            letter-spacing: 1px;
        }
        .result-card .label i {
            color: var(--accent-cyan);
            opacity: 0.3;
            margin-right: 8px;
        }
        .result-card .valor {
            font-family: var(--font-mono);
            font-size: 1.4rem;
            font-weight: 700;
            color: var(--accent-cyan);
        }
        .result-card .unidad {
            font-size: 0.7rem;
            color: var(--text-muted);
            margin-left: 4px;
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
            font-size: 0.7rem;
            font-family: var(--font-mono);
        }
        .footer-pagina .mark {
            opacity: 0.3;
            letter-spacing: 2px;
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
                gap: 4px;
            }
            .result-card .valor {
                font-size: 1.2rem;
            }
            .formulas .formula {
                font-size: 0.85rem;
            }
            .cubo-visual {
                width: 100px;
                height: 100px;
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
            }
            .btn-calcular {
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
            <span class="current">Ejercicio 05</span>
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
            <span class="badge"><i class="fas fa-code"></i> ejercicio 05</span>
            <h1>
                <span class="highlight">Cubo</span>
            </h1>
            <p class="descripcion">
                Calcular el área y el volumen de un cubo conociendo la medida de su lado.
            </p>
        </div>

        <!-- ====== CUBO VISUAL ====== -->
        <div class="cubo-visual">
            <svg viewBox="0 0 130 130">
                <!-- Cubo en perspectiva isométrica simple -->
                <!-- Cara frontal -->
                <polygon points="10,40 70,40 70,100 10,100" />
                <!-- Cara superior -->
                <polygon points="10,40 50,10 110,10 70,40" />
                <!-- Cara lateral -->
                <polygon points="70,40 110,10 110,70 70,100" />
                <!-- Línea de lado -->
                <line x1="40" y1="25" x2="40" y2="85" stroke="#f72585" stroke-width="1" opacity="0.15" stroke-dasharray="4,4" />
                <!-- Etiqueta l -->
                <text x="44" y="55" font-size="13" font-family="JetBrains Mono, monospace" fill="#f72585" opacity="0.4">l</text>
            </svg>
        </div>

        <div class="formulas">
            <h3><i class="fas fa-function"></i> fórmulas</h3>
            <div class="formula">
                <span class="hl">A</span> = 6 × l²
            </div>
            <div class="formula">
                <span class="hl">V</span> = l³
            </div>
            <div style="font-size:0.7rem;color:var(--text-muted);margin-top:8px;font-family:var(--font-mono);">
                l = lado del cubo
            </div>
        </div>

        <form action="calcular05" method="POST">
            <div class="form-group">
                <label for="lado">
                    <i class="fas fa-cube"></i> Lado (l) en metros
                </label>
                <input type="number" name="lado" id="lado" 
                       step="any" min="0" placeholder="Ejemplo: 5" required>
            </div>
            <button type="submit" class="btn-calcular">
                <i class="fas fa-calculator"></i> Calcular
            </button>
        </form>

        <!-- ====== RESULTADOS ====== -->
        <%
            String error = (String) request.getAttribute("error");
            String area05 = (String) request.getAttribute("area");
            String volumen05 = (String) request.getAttribute("volumen");
            
            if (error != null) {
        %>
        <div class="error-msg">
            <i class="fas fa-exclamation-triangle"></i> <%= error %>
        </div>
        <% } else if (area05 != null && volumen05 != null) { %>
        <div class="resultados">
            <div class="result-card">
                <span class="label"><i class="fas fa-square"></i> Área</span>
                <span>
                    <span class="valor"><%= area05 %></span>
                    <span class="unidad">m²</span>
                </span>
            </div>
            <div class="result-card">
                <span class="label"><i class="fas fa-cube"></i> Volumen</span>
                <span>
                    <span class="valor"><%= volumen05 %></span>
                    <span class="unidad">m³</span>
                </span>
            </div>
        </div>
        <% } %>

        <div class="footer-pagina">
            <span class="mark">// Shirley Yahana Pérez Ramos · Programación Web</span>
        </div>
    </div>


    <footer class="site-footer">
        ✨ Semana 1 · Shirley Yahana Pérez Ramos · <a href="../../index.jsp">Ver portafolio completo</a> ✨
    </footer>
</body>
</html>