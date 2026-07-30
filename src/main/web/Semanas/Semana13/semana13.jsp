<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Semana 13 · El Bosque Encantado | Shirley Yahana Pérez Ramos</title>
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
    <link href="https://fonts.googleapis.com/css2?family=Inter:opsz,wght@14..32,400;14..32,500;14..32,600;14..32,700;14..32,800&family=JetBrains+Mono:wght@400;500;600;700&display=swap" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" />
    <style>
        :root {
            --bg-primary: #0b0d10;
            --bg-card: #1a1f26;
            --text-primary: #e6edf5;
            --text-secondary: #9aaec5;
            --text-muted: #6b7e94;
            --accent-cyan: #00d4ff;
            --border-subtle: rgba(255, 255, 255, 0.05);
            --border-hover: rgba(0, 212, 255, 0.25);
            --shadow-card: 0 12px 40px rgba(0, 0, 0, 0.6);
            --radius: 16px;
            --font-sans: 'Inter', -apple-system, BlinkMacSystemFont, sans-serif;
            --font-mono: 'JetBrains Mono', 'Fira Code', monospace;
            --transition: all 0.3s cubic-bezier(0.25, 0.46, 0.45, 0.94);
        }
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: var(--font-sans);
            background: var(--bg-primary);
            color: var(--text-primary);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }
        .back-portafolio { position: fixed; top: 20px; right: 20px; z-index: 50; }
        .back-portafolio a {
            display: inline-flex; align-items: center; gap: 8px;
            padding: 10px 18px; background: rgba(19, 23, 28, 0.7);
            backdrop-filter: blur(12px); border: 1px solid var(--border-subtle);
            border-radius: 40px; color: var(--text-secondary); text-decoration: none;
            font-size: 0.8rem; font-weight: 500; transition: var(--transition);
        }
        .back-portafolio a:hover { border-color: var(--accent-cyan); color: var(--accent-cyan); }
        .card {
            background: var(--bg-card); border: 1px solid var(--border-subtle);
            border-radius: var(--radius); padding: 48px 44px; max-width: 560px;
            width: 100%; text-align: center; box-shadow: var(--shadow-card);
        }
        .badge {
            display: inline-block; font-family: var(--font-mono); font-size: 0.7rem;
            color: var(--accent-cyan); background: rgba(0, 212, 255, 0.06);
            border: 1px solid rgba(0, 212, 255, 0.15); padding: 6px 16px;
            border-radius: 40px; letter-spacing: 1px; text-transform: uppercase; margin-bottom: 20px;
        }
        h1 { font-size: 1.9rem; font-weight: 800; margin-bottom: 12px; }
        p { color: var(--text-secondary); line-height: 1.6; margin-bottom: 8px; }
        .icon { font-size: 2.4rem; color: var(--accent-cyan); opacity: 0.7; margin-bottom: 20px; }
        .foot { margin-top: 28px; padding-top: 18px; border-top: 1px solid var(--border-subtle);
            font-family: var(--font-mono); font-size: 0.7rem; color: var(--text-muted); }
    </style>
</head>
<body>
    <div class="back-portafolio">
        <a href="../../index.jsp#semanas"><i class="fas fa-home"></i> Portafolio</a>
    </div>
    <div class="card">
        <div class="icon"><i class="fas fa-tree"></i></div>
        <span class="badge">semana 13 · en construcción</span>
        <h1>El Bosque Encantado</h1>
        <p>La página interactiva con efectos de bosque animado (HTML, CSS y JS) está en proceso de carga en el portafolio.</p>
        <p>Vuelve pronto para ver el contenido completo de esta semana.</p>
        <div class="foot">// Shirley Yahana Pérez Ramos · Programación Web</div>
    </div>
</body>
</html>
