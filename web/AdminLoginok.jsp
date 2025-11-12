<%@ page import="java.sql.Connection, java.sql.DriverManager, java.sql.PreparedStatement,java.sql.ResultSet,java.sql.Statement, java.sql.SQLException" %>
<%@ page import="javax.servlet.RequestDispatcher" %>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Login</title>
</head>
<body>
    <h2>Admin Login</h2>
    
    <!-- Login Form -->
    <form action="AdminLogin.jsp" method="post">
        <label for="your_name">Username:</label>
        <input type="text" id="your_name" name="your_name" required/><br><br>

        <label for="your_pass">Password:</label>
        <input type="password" id="your_pass" name="your_pass" required/><br><br>

        <button type="submit">Login</button>
    </form>

    <%
        // Handle the form submission when the form is POSTed
        if ("POST".equalsIgnoreCase(request.getMethod())) {
            String userp = request.getParameter("your_name");
            String passp = request.getParameter("your_pass");

            String user = "";
            String pass = "";

            try {
                // Initialize database connection
                Connection con = null;
                Class.forName("oracle.jdbc.OracleDriver");

                // Establish the database connection
                con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:orcl", "priyanjan82", "priyanjan");

                // Query to check the credentials
                String s = "SELECT * FROM adminreg";
                Statement st = con.createStatement();
                ResultSet rs = st.executeQuery(s);

                // Check if the credentials match
                while (rs.next()) {
                    user = rs.getString(1);
                    pass = rs.getString(2);
                }

                // Validate user credentials
                if (userp.equals(user) && passp.equals(pass)) {
                    out.println("<script type=\"text/javascript\">");
                    out.println("alert('Login Successfully..!');");
                    //out.println("window.location.href = 'AdminHome.jsp';");
                    out.println("</script>");
             
                
                    session.setAttribute("username", userp);
    
                    // Redirect to AdminHome.jsp
                    response.sendRedirect("AdminHome.jsp");
                } else {
                    out.println("<script type=\"text/javascript\">");
                    out.println("alert('Username or Password is Incorrect..!');");
                    out.println("window.location.href = 'index.jsp';");
                    out.println("</script>");
                }

            } catch (Exception e) {
                out.println("<script type=\"text/javascript\">");
                out.println("alert('Error: " + e.getMessage() + "');");
                out.println("window.location.href = 'index.jsp';");
                out.println("</script>");
            }
        }
    %>
</body>
</html>
