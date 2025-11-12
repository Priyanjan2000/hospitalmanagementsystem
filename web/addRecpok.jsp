<%@ page import="java.sql.Connection, java.sql.DriverManager, java.sql.PreparedStatement, java.sql.SQLException" %>
<%@ page import="javax.servlet.RequestDispatcher" %>
<%@ page import="java.text.DateFormat, java.text.SimpleDateFormat" %>
<%@ page import="java.util.Date" %>
<%
    String message = "";
    try {
        Connection con = null;
        Class.forName("oracle.jdbc.OracleDriver");

                    // Establish the database connection
        con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:orcl", "priyanjan82", "priyanjan");
        Date todaysDate = new Date();
        DateFormat df2 = new SimpleDateFormat("dd-MM-yyyy HH:mm:ss");

        String fname = request.getParameter("fname");
        String lname = request.getParameter("lname");
        String phone = request.getParameter("Mobile");
        String DateAndTime = df2.format(todaysDate);

        if (fname != null && lname != null && phone != null) {

            PreparedStatement pst = con.prepareStatement("INSERT INTO recp VALUES (?, ?, ?, ?)");
            pst.setString(1, fname);
            pst.setString(2, lname);
            pst.setString(3, phone);
            pst.setString(4, DateAndTime);

            int result = pst.executeUpdate();
           
            pst.close();
            con.close();
            alert("Data saved!");
        }
    } catch (Exception e) {
        e.printStackTrace();
        message = "An error occurred: " + e.getMessage();
        response.sendRedirect("AddRecp.jsp?message=" + message);
    }
%>
