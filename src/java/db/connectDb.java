package db;

import java.sql.*;

public class connectDb {

    public static Connection connectDb() {
        Connection con = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/bank", "root", "");
        } catch (Exception e) {
            System.out.println("Error.... " + e);
        }
        return con;
    }
}
