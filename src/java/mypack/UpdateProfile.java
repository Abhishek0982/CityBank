package mypack;

import db.connectDb;
import java.sql.*;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class UpdateProfile extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            HttpSession session = request.getSession(false);
            String Phone = request.getParameter("Phone");
            int SedAccount = Integer.parseInt((String) session.getAttribute("acc"));
            String Gmail = request.getParameter("Gmail");
            String DOB = request.getParameter("DOB");

            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/bank", "root", "");
                PreparedStatement ps = con.prepareStatement("select * from history where Account=?");
                ps.setInt(1, SedAccount);
                ResultSet rs = ps.executeQuery();

                if (rs.next()) {    
                    ps = con.prepareStatement("update history set Phone = ? , Gmail = ?, DOB = ? where Account=?");
                    ps.setString(1, Phone);
                    ps.setString(2, Gmail);
                    ps.setString(3, DOB);
                    ps.setInt(4, SedAccount);
                    ps.executeUpdate();
                    response.sendRedirect("ProfilePage.jsp");
                } else {
                    ps = con.prepareStatement(" INSERT INTO history (DOB ,Phone ,Gmail,Account) VALUES (?, ?, ?, ?)");
                    ps.setString(1, DOB);
                    ps.setString(2, Phone);
                    ps.setString(3, Gmail);
                    ps.setInt(4, SedAccount);
                    ps.executeUpdate();
                    response.sendRedirect("ProfilePage.jsp");
                }

            } catch (Exception e) {
                out.println("Error..." + e);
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
