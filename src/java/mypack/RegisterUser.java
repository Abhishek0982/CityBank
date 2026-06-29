package mypack;

import java.sql.*;
import java.sql.DriverManager;

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class RegisterUser extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            String Name = request.getParameter("Name");
            String Pass = request.getParameter("Pass");
            int Account = Integer.parseInt(request.getParameter("phone"));
            int Balance = 10000;
            String Gmail = "Example.@Gmail";
            

            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/bank", "root", "");
                PreparedStatement ps = con.prepareStatement("select * from data where Account=?");
                ps.setInt(1, Account);

                ResultSet rs = ps.executeQuery();

                if (rs.next()) {
                    out.println("<script>alert('account already exist')</script>");
                    request.getRequestDispatcher("index.html").include(request, response);
                } else {
                    try {
                        ps = con.prepareStatement("INSERT INTO data (Name, Pass, Balance , Account, Gmail) VALUES (?, ?, ?, ?, ?)");
                        ps.setString(1, Name);
                        ps.setString(2, Pass);
                        ps.setInt(3, Balance);
                        ps.setInt(4, Account);
                        ps.setString(5, Gmail);
                       
                        int k = ps.executeUpdate();
                        if (k > 0) {
                            HttpSession session = request.getSession();
                            session.setAttribute("name", Name);
                            session.setAttribute("acc", String.valueOf(Account));  // Convert to String
                            session.setAttribute("Bal", String.valueOf(Balance)); // Convert to String
                            request.getRequestDispatcher("ProfilePage.jsp").forward(request, response);
                        }
                    } catch (Exception e) {
                        out.println("Error..." + e);
                    }
                }
            } catch (Exception e) {
                out.println("Error...." + e);
            }

        }

    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
