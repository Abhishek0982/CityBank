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

/**
 *
 * @author Asus pc
 */
public class History extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
           
            HttpSession session = request.getSession(false);
            if (session == null) {
                out.println("Session expired!");
                return;
            }

            int SedAccount = (Integer) session.getAttribute("SedAccount");
            int RecAccount = (Integer) session.getAttribute("RecAccount");
            int T1 = (Integer) session.getAttribute("TBalance");

            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/bank", "root", "");

                // ---- Insert Debit for Sender ----
                PreparedStatement ps1 = con.prepareStatement(
                    "INSERT INTO History1 (Account, Amount, Type, TxnDate) VALUES (?, ?, ?, NOW())");
                ps1.setInt(1, SedAccount);
                ps1.setInt(2, -T1);  // negative for debit
                ps1.setString(3, "Debit");
                ps1.executeUpdate();

                // ---- Insert Credit for Receiver ----
                PreparedStatement ps2 = con.prepareStatement(
                    "INSERT INTO History1 (Account, Amount, Type, TxnDate) VALUES (?, ?, ?, NOW())");
                ps2.setInt(1, RecAccount);
                ps2.setInt(2, T1);  // positive for credit
                ps2.setString(3, "Credit");
                ps2.executeUpdate();

                // ---- Fetch Top 3 Transactions of Sender ----
               response.sendRedirect("ProfilePage.jsp");

              

                con.close();
            } catch (Exception e) {
            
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

