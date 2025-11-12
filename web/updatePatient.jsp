
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement,java.sql.Connection, java.sql.DriverManager,java.sql.SQLException"%>

<%@page import="java.sql.Connection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Update Patient</title>
        <link rel="stylesheet"
              href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css">
        <link rel="stylesheet"
              href="https://maxcdn.bootstrapcdn.com/font-awesome/4.7.0/css/font-awesome.min.css">
        <script
        src="https://ajax.googleapis.com/ajax/libs/jquery/3.3.1/jquery.min.js"></script>
        <script
        src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.14.7/umd/popper.min.js"></script>
        <script
        src="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/js/bootstrap.min.js"></script>
        <link
            href="//maxcdn.bootstrapcdn.com/bootstrap/4.0.0/css/bootstrap.min.css"
            rel="stylesheet" id="bootstrap-css">
        <script
        src="//maxcdn.bootstrapcdn.com/bootstrap/4.0.0/js/bootstrap.min.js"></script>
        <script
        src="//cdnjs.cloudflare.com/ajax/libs/jquery/3.2.1/jquery.min.js"></script>
        <link rel="stylesheet" type="text/css" href="css/adddataform.css">
        <link rel="stylesheet" type="text/css" href="css/adddatafrm1.css">
        <style>
            body {
                background-image: url("img/Medical.jpg");
                background-color: #cccccc;
            }
        </style>
    </head>
    <body>

        <%
            String mob = request.getParameter("mob");
            Connection con = null;
            Class.forName("oracle.jdbc.OracleDriver");
        
            // Establish the connection
            con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:orcl", "priyanjan82", "priyanjan");
            String s = "SELECT * FROM patient WHERE mobile = '"+mob+"' ";
            PreparedStatement pstmt = con.prepareStatement(s);
            ResultSet  rs = pstmt.executeQuery();
            while (rs.next()) {
        %> 
        <div class="container-contact100">


            <div class="wrap-contact100">
                <div class="contact100-form-title" style="background-image: url(img/bg-01.jpg);">
                    <span class="contact100-form-title-1">
                        Patient Registration Form
                    </span>				
                </div>

                <form class="contact100-form validate-form"  action="<%=request.getContextPath()%>/updatePatient" method="post">
                    <div class="wrap-input100 validate-input" data-validate="First Name is required">
                        <span class="label-input100">First_Name:</span>
                        <input class="input100" type="text" value="<%= rs.getString(1)%>" name="fname" placeholder="Enter First name">
                        <span class="focus-input100"></span>
                    </div>

                    <div class="wrap-input100 validate-input" data-validate="Last Name is required">
                        <span class="label-input100">Last_Name:</span>
                        <input class="input100" type="text"  value="<%= rs.getString(2)%>" name="lname" placeholder="Enter Last name">
                        <span class="focus-input100"></span>
                    </div>

                    <div class="wrap-input100 validate-input" data-validate = "gender is required">
                        <span class="label-input100">Gender:</span>
                        <input class="input100" type="text" value="<%= rs.getString(3)%>" name="gender" placeholder="Enter Gender">
                        <span class="focus-input100"></span>
                    </div>

                    <div class="wrap-input100 validate-input" data-validate="Phone is required">
                        <span class="label-input100">Phone:</span>
                        <input class="input100" type="text" value="<%= rs.getString(9)%>" name="Mobile" placeholder="Enter phone number">
                        <span class="focus-input100"></span>
                    </div>

                    <div class="wrap-input100 validate-input" data-validate="City is required">
                        <span class="label-input100">City:</span>
                        <input class="input100" type="text" value="<%= rs.getString(4)%>" name="City" placeholder="Enter City">
                        <span class="focus-input100"></span>
                    </div>

                    <div class="wrap-input100 validate-input" data-validate="Valid email is required: ex@abc.xyz">
                        <span class="label-input100">Email:</span>
                        <input class="input100" type="text" value="<%= rs.getString(5)%>" name="email" placeholder="Enter email">
                        <span class="focus-input100"></span>
                    </div>

                    <div class="wrap-input100 validate-input" data-validate="Age is required">
                        <span class="label-input100">Age:</span>
                        <input class="input100" type="text" value="<%= rs.getString(6)%>" name="age" placeholder="Enter Age">
                        <span class="focus-input100"></span>
                    </div>

                    <div class="wrap-input100 validate-input" data-validate="Address is required">
                        <span class="label-input100">Address</span>
                        <input class="input100" type="text" value="<%= rs.getString(7)%>" name="address" placeholder="Enter Address">
                        <span class="focus-input100"></span>
                    </div>
                    <%
    // Database connection parameters
    String url = "priyanjan82";  // Update with your DB username
    String password = "priyanjan";  // Update with your DB password

    // SQL query to fetch departments from the database
    String query = "SELECT deptname FROM department"; // Change table/column names as needed

    // JDBC connection
    Connection con2 = null;
    PreparedStatement stmt2 = null;
    ResultSet rs2 = null;

    try {
        // Load database driver (Oracle example)
        Class.forName("oracle.jdbc.OracleDriver");
        
        // Establish the connection
        con2 = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:orcl", "priyanjan82", "priyanjan");
        
        // Create the SQL statement
        stmt2 = con2.prepareStatement(query);
        
        // Execute the query
        rs2 = stmt2.executeQuery();
%>

<!-- Department Dropdown -->
<div class="wrap-input100 validate-input" data-validate="Department name is required">
    <span class="label-input100">Department</span>
    <select class="input100" name="department" style="padding: 10px; margin-top: 0; font-size: 14px;">
        <option value="">Select Department</option>
        <%
            // Loop through the result set to create <option> elements
            while (rs2.next()) {
                String departmentName = rs2.getString("deptname"); // Adjust to match your column name
        %>
            <option value="<%= departmentName %>"><%= departmentName %></option>
        <%
            }
        %>
    </select>
    <span class="focus-input100"></span>
</div>


<%
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        // Close the resources to avoid memory leaks
        try {
            if (rs2 != null) rs2.close();
            if (stmt2 != null) stmt2.close();
            if (con2!= null) con2.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
%>

                    <div class="container-contact100-form-btn">
                        <button class="contact100-form-btn">
                            <span>
                                Submit
                                <i class="fa fa-long-arrow-right m-l-7" aria-hidden="true"></i>
                            </span>
                        </button>
                    
                    </div>
                </form>
            </div>
        </div>
        <%
            }
        %>
    </body>
</html>
