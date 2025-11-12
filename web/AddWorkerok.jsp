<%@ page import="java.sql.Connection, java.sql.DriverManager, java.sql.PreparedStatement,java.sql.ResultSet, java.sql.SQLException" %>
<%@ page import="javax.servlet.RequestDispatcher" %>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>

<html>
<head>
    <title>Add Worker</title>
    <script type="text/javascript">
        function redirectToHome(message) {
            alert(message);
            window.location.href = "AdminHome.jsp";
        }

        function redirectToAddWorker(message) {
            alert(message);
            window.location.href = "AddWorker.jsp";
        }
    </script>
</head>
<body>
<%
    String fname = request.getParameter("fname");
    String lname = request.getParameter("lname");
    String phone = request.getParameter("Mobile");

    if (fname != null && lname != null && phone != null) {
        DateFormat df2 = new SimpleDateFormat("dd-MM-yyyy HH:mm:ss");
        String dateAndTime = df2.format(new Date());

        try {
            // Initialize the database connection
            Connection con = null;
            Class.forName("oracle.jdbc.OracleDriver");
    
                        // Establish the database connection
                        con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:orcl", "priyanjan82", "priyanjan");
            
            // SQL query to insert data into the worker table
            PreparedStatement pst = con.prepareStatement("INSERT INTO worker (first_name, last_name, mobile, date_time) VALUES (?, ?, ?, ?)");
            pst.setString(1, fname);
            pst.setString(2, lname);
            pst.setString(3, phone);
            pst.setString(4, dateAndTime);

            // Execute the query and check if data was inserted successfully
            int i = pst.executeUpdate();

            if (i > 0) {
                out.println("<script type=\"text/javascript\">");
                out.println("redirectToHome('Worker added successfully!');");
                out.println("</script>");
            } else {
                out.println("<script type=\"text/javascript\">");
                out.println("redirectToAddWorker('Failed to add worker. Please check your data.');");
                out.println("</script>");
            }
        } catch (SQLException | ClassNotFoundException e) {
            oout.println("<script type=\"text/javascript\">");
            out.println("redirectToAddWorker('An error occurred. Please try again.');");
            out.println("</script>");
        }
    } else {
        out.println("<script type=\"text/javascript\">");
        out.println("redirectToAddWorker('All fields are required.');");
        out.println("</script>");
    }
%>
</body>
</html>
