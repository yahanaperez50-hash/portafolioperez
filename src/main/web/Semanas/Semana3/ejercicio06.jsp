<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Ejercicio 06 - Sueldo ESSALUD + AFP | Shirley Yahana Pérez Ramos</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Segoe UI', sans-serif; }
        body { background: linear-gradient(135deg, #0a0a1a, #120f1f, #1a1030); min-height: 100vh; display: flex; justify-content: center; align-items: center; padding: 40px 20px; color: #f8f0fc; }
        .container { background: linear-gradient(145deg, #1a1030, #241a3d); border-radius: 24px; padding: 50px; max-width: 600px; width: 100%; border: 1px solid rgba(247, 37, 133,0.2); box-shadow: 0 25px 50px rgba(0,0,0,0.5); }
        .back-link { display: inline-flex; align-items: center; gap: 8px; color: #f72585; text-decoration: none; font-size: 0.95rem; margin-bottom: 30px; transition: 0.3s; }
        .back-link:hover { color: #fff; transform: translateX(-5px); }
        .header { text-align: center; margin-bottom: 35px; }
        .header .numero { color: #f72585; font-size: 0.9rem; font-weight: 600; letter-spacing: 3px; text-transform: uppercase; margin-bottom: 10px; }
        .header h1 { font-size: 1.8rem; color: #fff; margin-bottom: 15px; }
        .header .descripcion { color: #b8a0c8; font-size: 1rem; line-height: 1.7; }
        .formulas { background: rgba(247, 37, 133,0.05); border: 1px solid rgba(247, 37, 133,0.15); border-radius: 16px; padding: 25px; margin-bottom: 30px; text-align: center; }
        .formulas h3 { color: #f72585; font-size: 1rem; margin-bottom: 15px; text-transform: uppercase; letter-spacing: 2px; }
        .formula { color: #ff6b9d; font-size: 1.1rem; margin: 8px 0; font-family: 'Courier New', monospace; }
        .form-group { margin-bottom: 25px; }
        .form-group label { display: block; color: #b8a0c8; font-size: 0.95rem; margin-bottom: 10px; font-weight: 500; }
        .form-group input { width: 100%; padding: 14px 18px; border: 2px solid rgba(247, 37, 133,0.2); border-radius: 12px; background: rgba(0,0,0,0.2); color: #fff; font-size: 1rem; transition: 0.3s; }
        .form-group input:focus { outline: none; border-color: #f72585; box-shadow: 0 0 15px rgba(247, 37, 133,0.2); }
        .btn-calcular { width: 100%; padding: 16px; border: none; border-radius: 12px; background: linear-gradient(135deg, #f72585, #7209b7); color: #fff; font-size: 1.1rem; font-weight: 700; cursor: pointer; transition: 0.3s; }
        .btn-calcular:hover { transform: translateY(-2px); box-shadow: 0 8px 25px rgba(247, 37, 133,0.4); }
        .resultados { margin-top: 30px; animation: fadeIn 0.5s ease; }
        @keyframes fadeIn { from { opacity: 0; transform: translateY(20px); } to { opacity: 1; transform: translateY(0); } }
        .result-card { background: linear-gradient(145deg, rgba(247, 37, 133,0.1), rgba(114, 9, 183,0.05)); border: 1px solid rgba(247, 37, 133,0.3); border-radius: 16px; padding: 25px; margin-bottom: 15px; text-align: center; }
        .result-card .label { color: #b8a0c8; font-size: 0.9rem; text-transform: uppercase; letter-spacing: 2px; margin-bottom: 10px; }
        .result-card .valor { color: #f72585; font-size: 2rem; font-weight: 800; }
        .result-card .unidad { color: #ff6b9d; font-size: 0.95rem; margin-top: 5px; }
        .error-msg { background: rgba(239,68,68,0.1); border: 1px solid rgba(239,68,68,0.3); color: #ef4444; padding: 15px; border-radius: 12px; margin-bottom: 20px; text-align: center; }
        .footer-pagina { text-align: center; margin-top: 30px; padding-top: 20px; border-top: 1px solid rgba(247, 37, 133,0.1); color: #6a5a7a; font-size: 0.85rem; }
    </style>
    <link rel="stylesheet" href="../../assets/css/theme.css">
</head>
<body class="has-site-topbar has-site-footer">
    <nav class="site-topbar">
        <a href="../../index.jsp" class="site-logo"><i class="fas fa-hat-wizard"></i> Shirley.dev</a>
        <div class="site-crumbs">
            <a href="../../index.jsp"><i class="fas fa-home"></i><span class="crumb-label">Portafolio</span></a>
            <span class="sep">/</span>
            <a href="semana3.jsp"><i class="fas fa-hat-wizard"></i><span class="crumb-label">Semana 3</span></a>
            <span class="sep">/</span>
            <span class="current">Ejercicio 06</span>
        </div>
    </nav>
    
    <div class="container">
        <a href="index.jsp" class="back-link"><i class="fas fa-arrow-left"></i> Volver al menu</a>
        <div class="header">
            <div class="numero">Ejercicio 06</div>
            <h1><i class="fas fa-hospital"></i> Sueldo ESSALUD + AFP</h1>
            <p class="descripcion">Calculo del sueldo de un empleado con descuento por ESSALUD (9%) y AFP (10%) sobre el sueldo bruto.</p>
        </div>
        <div class="formulas">
            <h3><i class="fas fa-function"></i> Formulas</h3>
            <div class="formula">Sueldo Bruto = Horas x Tarifa Horaria</div>
            <div class="formula">Descuento ESSALUD = Sueldo Bruto x 0.09</div>
            <div class="formula">Descuento AFP = Sueldo Bruto x 0.10</div>
            <div class="formula">Descuento Total = ESSALUD + AFP</div>
            <div class="formula">Sueldo Neto = Sueldo Bruto - Descuento Total</div>
        </div>
        <form action="calcular06" method="POST">
            <div class="form-group">
                <label for="horas"><i class="fas fa-clock"></i> Horas trabajadas</label>
                <input type="number" name="horas" id="horas" step="any" min="0" placeholder="Ejemplo: 160" required>
            </div>
            <div class="form-group">
                <label for="tarifa"><i class="fas fa-coins"></i> Tarifa horaria (S/)</label>
                <input type="number" name="tarifa" id="tarifa" step="any" min="0" placeholder="Ejemplo: 20.00" required>
            </div>
            <button type="submit" class="btn-calcular"><i class="fas fa-calculator"></i> Calcular con Java</button>
        </form>
        <% if (request.getAttribute("error") != null) { %>
        <div class="error-msg" style="margin-top:20px"><i class="fas fa-exclamation-triangle"></i> <%= request.getAttribute("error") %></div>
        <% } %>
        <% if (request.getAttribute("sueldoBruto") != null) { %>
        <div class="resultados">
            <div class="result-card">
                <div class="label"><i class="fas fa-money-bill"></i> Sueldo Bruto</div>
                <div class="valor">S/ <%= request.getAttribute("sueldoBruto") %></div>
            </div>
            <div class="result-card">
                <div class="label"><i class="fas fa-hospital"></i> Descuento ESSALUD (9%)</div>
                <div class="valor">S/ <%= request.getAttribute("descuentoEssalud") %></div>
            </div>
            <div class="result-card">
                <div class="label"><i class="fas fa-piggy-bank"></i> Descuento AFP (10%)</div>
                <div class="valor">S/ <%= request.getAttribute("descuentoAfp") %></div>
            </div>
            <div class="result-card">
                <div class="label"><i class="fas fa-minus-circle"></i> Descuento Total</div>
                <div class="valor">S/ <%= request.getAttribute("descuentoTotal") %></div>
            </div>
            <div class="result-card">
                <div class="label"><i class="fas fa-hand-holding-usd"></i> Sueldo Neto</div>
                <div class="valor">S/ <%= request.getAttribute("sueldoNeto") %></div>
            </div>
        </div>
        <% } %>
        <div class="footer-pagina">
            <p><i class="fas fa-code"></i> Desarrollado por Shirley Yahana Pérez Ramos</p>
            <p>Diseno y Programacion Web - IESTP</p>
        </div>
    </div>

    <footer class="site-footer">
        ✨ Semana 3 · Shirley Yahana Pérez Ramos · <a href="../../index.jsp">Ver portafolio completo</a> ✨
    </footer>
</body>
</html>
