
<%@ page import="java.sql.Connection, java.sql.DriverManager, java.sql.PreparedStatement, java.sql.SQLException" %>
<%@ page import="javax.servlet.RequestDispatcher" %>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>


    <%
        // Handle the form submission
        if ("POST".equalsIgnoreCase(request.getMethod())) {
            out.println("<script type=\"text/javascript\">");
                out.println("alert('POST request detected');");
                out.println("</script>");
            String userp = request.getParameter("email");
            String passp = request.getParameter("pass");
            String rpassp = request.getParameter("re_pass");
            String tikbox = request.getParameter("agree-term");
            
            Connection con=null;
            if (passp.equals(rpassp) && tikbox != null) {
              ;
                try {
                    // Initialize the database connection
                    Class.forName("oracle.jdbc.OracleDriver");

                    // Establish the database connection
                    con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:orcl", "priyanjan82", "priyanjan");
                  
                    PreparedStatement pst = con.prepareStatement("INSERT INTO adminreg (username, password) VALUES (?, ?)");
                   
                    pst.setString(1, userp);
                    pst.setString(2, passp);
                  
                    int i = pst.executeUpdate();
                    if (i > 0) {
                     
                        // Successfully registered
                        out.println("<script type=\"text/javascript\">");
                        out.println("alert('Registered Successfully..!');");
                        out.println("window.location.href = 'adminLogin.jsp';");
                        out.println("</script>");
                    } else {
                        // Registration failed
                        out.println("<script type=\"text/javascript\">");
                        out.println("alert('Registration Failed');");
                        out.println("window.location.href = 'adminRegister.jsp';");
                        out.println("</script>");
                    }
                } catch (SQLException e) {
                    out.println("<script type=\"text/javascript\">");
                    out.println("alert('Database error: " + e.getMessage() + "');");
                    out.println("window.location.href = 'adminRegister.jsp';");
                    out.println("</script>");
                }
            } else {
                // Password mismatch or checkbox not checked
                out.println("<script type=\"text/javascript\">");
                out.println("alert('Passwords do not match or terms not accepted');");
                out.println("window.location.href = 'adminRegister.jsp';");
                out.println("</script>");
            }
        }
    %>
</body>
</html>
