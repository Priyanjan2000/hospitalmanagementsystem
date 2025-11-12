<%@ page import="java.sql.*, java.text.*, java.util.*" %>
<%@ page import="java.sql.Connection, java.sql.DriverManager, java.sql.PreparedStatement, java.sql.SQLException" %>
<%@ page import="javax.servlet.RequestDispatcher" %>
<%@ page contentType="text/html; charset=ISO-8859-1" %>
<%@ page language="java" %>
<%@ page isErrorPage="false" %>


    <%
        // Handle form submission
        if ("POST".equalsIgnoreCase(request.getMethod())) {
            try {
                // Retrieve form data
                String sid = request.getParameter("id");
                int id = Integer.parseInt(sid);
                String fname = request.getParameter("fname");
                String lname = request.getParameter("lname");
                String gender = request.getParameter("gender");
                String phone = request.getParameter("Mobile");
                String city = request.getParameter("City");
                String email = request.getParameter("email");
                String age = request.getParameter("age");
                String address = request.getParameter("address");
                String qualification = request.getParameter("qualification");
                String department = request.getParameter("department");

                // Get current date and time
                Date todaysDate = new Date();
                DateFormat df2 = new SimpleDateFormat("dd-MM-yyyy HH:mm:ss");
                String DateAndTime = df2.format(todaysDate);

                // Connect to the database
                Connection con = null;
               
        Class.forName("oracle.jdbc.OracleDriver");

                    // Establish the database connection
                    con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:orcl", "priyanjan82", "priyanjan");
                PreparedStatement pst = con.prepareStatement("INSERT INTO doctor (id, fname, lname, gender, phone, city, email, age, address, date, qualification,department) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)");
                pst.setInt(1, id);
                pst.setString(2, fname);
                pst.setString(3, lname);
                pst.setString(4, gender);
                pst.setString(5, phone);
                pst.setString(6, city);
                pst.setString(7, email);
                pst.setString(8, age);
                pst.setString(9, address);
                pst.setString(10, DateAndTime);
                pst.setString(11, qualification);
                pst.setString(12, department);
                int i = pst.executeUpdate();

                if (i > 0) {
                    out.println("<script type=\"text/javascript\">");
                    out.println("alert('Data Added Successfully!');");
                    out.println("window.location.href = 'AdminHome.jsp';");
                    out.println("</script>");
                } else {
                    out.println("<script type=\"text/javascript\">");
                    out.println("alert('Failed to add data, try again later!');");
                    out.println("window.location.href = 'addDoctor.jsp';");
                    out.println("</script>");
                }
            } catch (SQLException | ClassNotFoundException ex) {
                out.println("<script type=\"text/javascript\">");
                out.println("alert('Error: " + ex.getMessage() + "');");
                out.println("</script>");
            }
        }
    %>
</body>
</html>
