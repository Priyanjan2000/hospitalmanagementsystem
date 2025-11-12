
<%@ page import="java.sql.Connection, java.sql.DriverManager, java.sql.PreparedStatement, java.sql.SQLException" %>
<%@ page import="javax.servlet.RequestDispatcher" %>

        <%
            if(request.getMethod().equalsIgnoreCase("POST")) {
                // Retrieve form data
                String fname = request.getParameter("fname");
                String lname = request.getParameter("lname");
                String gender = request.getParameter("gender");
                String phone = request.getParameter("Mobile");
                String city = request.getParameter("City");
                String email = request.getParameter("email");
                String age = request.getParameter("age");
                String address = request.getParameter("address");

                Connection con = null;
                PreparedStatement pst = null;
                try {
                    // Initialize database connection
                    Class.forName("oracle.jdbc.OracleDriver");

                    // Establish the database connection
                    con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:orcl", "priyanjan82", "priyanjan");
                    String query = "UPDATE patient SET fname = ?, lname = ?, gender = ?, city = ?, email = ?, age = ?, address = ? WHERE mobile = ?";
                    pst = con.prepareStatement(query);

                    // Set parameters
                    pst.setString(1, fname);
                    pst.setString(2, lname);
                    pst.setString(3, gender);
                    pst.setString(4, city);
                    pst.setString(5, email);
                    pst.setString(6, age);
                    pst.setString(7, address);
                    pst.setString(8, phone);

                    // Execute update
                    int i = pst.executeUpdate();
                    if (i > 0) {
                        out.println("<script type=\"text/javascript\">");
                        out.println("alert('Update Successfully!');");
                        out.println("window.location.href = 'AdminHome.jsp';");
                        out.println("</script>");
                    } else {
                        out.println("<script type=\"text/javascript\">");
                        out.println("alert('Failed! Try Again Later.');");
                        out.println("window.location.href = 'updatePatient.jsp';");
                        out.println("</script>");
                    }

                } catch (SQLException | ClassNotFoundException e) {
                    e.printStackTrace();
                    out.println("<script type=\"text/javascript\">");
                    out.println("alert('An error occurred. Please try again later.');");
                    out.println("window.location.href = 'updatePatient.jsp';");
                    out.println("</script>");
                } finally {
                    // Close resources
                    if (pst != null) try { pst.close(); } catch (SQLException e) { e.printStackTrace(); }
                    if (con != null) try { con.close(); } catch (SQLException e) { e.printStackTrace(); }
                }
            }
        %>
