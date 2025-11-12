
<%@ page import="java.sql.Connection, java.sql.DriverManager, java.sql.PreparedStatement, java.sql.SQLException" %>
<%@ page import="javax.servlet.RequestDispatcher" %>

<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>User Registration</title>
</head>
<body>
    <h2>User Registration</h2>

    <form action="userRegisterok.jsp" method="post">
        <label for="Username">Username:</label>
        <input type="text" id="Username" name="Username" required/><br><br>
        
        <label for="password">Password:</label>
        <input type="password" id="password" name="password" required/><br><br>
        
        <label for="repassword">Re-enter Password:</label>
        <input type="password" id="repassword" name="repassword" required/><br><br>
        
        <button type="submit">Register</button>
    </form>

    <%-- Handle the POST request for user registration --%>
    <%
        // Check if the form has been submitted
        if ("POST".equalsIgnoreCase(request.getMethod())) {
            String user = request.getParameter("Username");
            String pass = request.getParameter("password");
            String repassp = request.getParameter("repassword");
            Connection con = null;
            
            if (pass.equals(repassp)) {
                // Proceed with registration logic
                try {
                    // Initialize database connection using the DatabaseConnection class
                    Class.forName("oracle.jdbc.OracleDriver");

                    // Establish the database connection
                    con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:orcl", "priyanjan82", "priyanjan");
                    
                    // SQL query to insert new user data into the login table
                    PreparedStatement pst = con.prepareStatement("INSERT INTO login (username, password) VALUES (?, ?)");
                    pst.setString(1, user);
                    pst.setString(2, pass);

                    int i = pst.executeUpdate();
                    if (i > 0) {
                        // Registration success
                        out.println("<script type=\"text/javascript\">");
                        out.println("alert('Register Successfully..!');");
                        out.println("window.location.href = 'index.jsp';");
                        out.println("</script>");
                    } else {
                        // Registration failed
                        out.println("<script type=\"text/javascript\">");
                        out.println("alert('Register Failed');");
                        out.println("window.location.href = 'userRegisterok.jsp';");
                        out.println("</script>");
                    }
                } catch (SQLException e) {
                    out.println("<script type=\"text/javascript\">");
                    out.println("alert('Database error: " + e.getMessage() + "');");
                    out.println("window.location.href = 'userRegisterok.jsp';");
                    out.println("</script>");
                }
            } else {
                // Password mismatch
                out.println("<script type=\"text/javascript\">");
                out.println("alert('Passwords do not match');");
                out.println("window.location.href = 'userRegisterok.jsp';");
                out.println("</script>");
            }
        }
    %>
</body>
</html>
