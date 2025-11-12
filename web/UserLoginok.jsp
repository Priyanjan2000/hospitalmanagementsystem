<%@ page import="java.sql.Connection, java.sql.DriverManager, java.sql.PreparedStatement,java.sql.ResultSet, java.sql.SQLException" %>
<%@ page import="javax.servlet.RequestDispatcher" %>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>User Login</title>
</head>
<body>
    <h2>User Login</h2>

    <form action="UserLoginok.jsp" method="post">
        <label for="username">Username:</label>
        <input type="text" id="username" name="username" required/><br><br>

        <label for="password">Password:</label>
        <input type="password" id="password" name="password" required/><br><br>

        <button type="submit">Login</button>
    </form>

    <%-- Handle the POST request for user login --%>
    <%
        if ("POST".equalsIgnoreCase(request.getMethod())) {
            String userp = request.getParameter("username");
            String passp = request.getParameter("password");
            Connection con = null;
            // Database connection and authentication logic
            try {
                Class.forName("oracle.jdbc.OracleDriver");

                // Establish the database connection
                con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:orcl", "priyanjan82", "priyanjan");
                String query = "SELECT username, password FROM login WHERE username = ? AND password = ?";
                PreparedStatement pst = con.prepareStatement(query);
                pst.setString(1, userp);
                pst.setString(2, passp);

                ResultSet rs = pst.executeQuery();

                if (rs.next()) {
                    // Login successful
                    out.println("<script type=\"text/javascript\">");
                    out.println("alert('Login Successful!');");
                    out.println("window.location.href = 'UserHome.jsp';");
                    out.println("</script>");
                } else {
                    // Invalid username or password
                    out.println("<script type=\"text/javascript\">");
                    out.println("alert('Username or Password is Incorrect!');");
                    out.println("window.location.href = 'index.jsp';");
                    out.println("</script>");
                }

                // Close resources
                rs.close();
                pst.close();
                con.close();

            } catch (SQLException | ClassNotFoundException e) {
                // Handle database connection errors
                out.println("<script type=\"text/javascript\">");
                out.println("alert('Database error: " + e.getMessage() + "');");
                out.println("window.location.href = 'index.jsp';");
                out.println("</script>");
            }
        }
    %>
</body>
</html>
