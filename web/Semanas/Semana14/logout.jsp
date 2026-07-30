<%
    // ====== CERRAR SESIÓN ======
    session.invalidate();
    response.sendRedirect("login.jsp");
%>
