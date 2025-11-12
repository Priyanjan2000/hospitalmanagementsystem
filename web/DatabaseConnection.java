/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package Database;

/**
 *
 * @author Admin
 */
import java.sql.Connection; 
import java.sql.DriverManager; 
import java.sql.SQLException; 
  
// This class can be used to initialize the database connection 
public class DatabaseConnection {
    public static Connection initializeDatabase() 
        throws SQLException, ClassNotFoundException { 
        // Initialize all the information regarding Database Connection
        Class.forName("oracle.jdbc.OracleDriver"); // Use the Oracle driver
        String dbURL = "jdbc:oracle:thin:@localhost:1521:orcl"; // Oracle DB URL
        String dbUsername = "priyanjan82"; 
        String dbPassword = "priyanjan"; 
        Connection con = DriverManager.getConnection(dbURL, dbUsername, dbPassword);
        return con; 
    } 
}

