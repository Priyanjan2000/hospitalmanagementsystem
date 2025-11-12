
<%@ page import="java.sql.Connection, java.sql.DriverManager, java.sql.PreparedStatement, java.sql.SQLException" %>
<%@ page import="javax.servlet.RequestDispatcher" %>
<%@ page import="java.text.DateFormat, java.text.SimpleDateFormat" %>
<%@ page import="java.util.Date" %>


<%
    // Initialize response content type
    response.setContentType("text/html;charset=UTF-8");

    // Initialize variables
    String message = "";
    try {
        // Get current date and time
        Date todaysDate = new Date();
        DateFormat df2 = new SimpleDateFormat("dd-MM-yyyy HH:mm:ss");
        String DateAndTime = df2.format(todaysDate);

        // Retrieve form data from request
        String fname = request.getParameter("fname");
        String lname = request.getParameter("lname");
        String gender = request.getParameter("gender");
        String phone = request.getParameter("Mobile");
        String city = request.getParameter("City");
        String email = request.getParameter("email");
        String age = request.getParameter("age");
        String address = request.getParameter("address");
        String disease=request.getParameter("disease");
        String department=request.getParameter("department");
        out.println("<script type=\"text/javascript\">");
            out.println("alert('Form Data Verification:\\n" +
                        "First Name: " + fname + "\\n" +
                        "Last Name: " + lname + "\\n" +
                        "Gender: " + gender + "\\n" +
                        "Phone: " + phone + "\\n" +
                        "City: " + city + "\\n" +
                        "Email: " + email + "\\n" +
                        "Age: " + age + "\\n" +
                        "Address: " + address + "\\n" +
                        "Disease: " + disease + "\\n" +
                        "Department: " + department + "');");
            out.println("</script>");
        // Database connection
        Connection con = null;
        Class.forName("oracle.jdbc.OracleDriver");

                    // Establish the database connection
        con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:orcl", "priyanjan82", "priyanjan");
                  
        // Prepare SQL statement
        PreparedStatement pst = con.prepareStatement(
    "INSERT INTO patient (pid, fname, lname, gender, city, email, age, address, \"date\", mobile, disease_name, department) " +
    "VALUES (patient_seq.NEXTVAL, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)"
);
        pst.setString(1, fname);
        pst.setString(2, lname);
        pst.setString(3, gender);
        pst.setString(4, city);
        pst.setString(5, email);
        pst.setString(6, age);
        pst.setString(7, address);
        pst.setString(8, DateAndTime);
        pst.setString(9, phone);
        pst.setString(10, disease);
        pst.setString(11,department);
            
        // Execute update and provide feedback
        int i = pst.executeUpdate();
        if (i > 0) {
            message = "Patient added successfully!";
            out.println("<script type=\"text/javascript\">");
            out.println("alert('" + message + "');");
            out.println("window.location.href = 'AdminHome.jsp';");
            out.println("</script>");
        } else {
            message = "Error adding patient data.";
            out.println("<script type=\"text/javascript\">");
            out.println("alert('" + message + "');");
            out.println("window.location.href = 'addpatient.jsp';");
            out.println("</script>");
        }
    } catch (SQLException | ClassNotFoundException e) {
        e.printStackTrace();
    }
%>
