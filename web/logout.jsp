<%
    session.invalidate(); // Destroys the session
    response.sendRedirect("index.jsp"); // Redirect to login page
%>