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
public class Transaction extends HttpServlet {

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
            int SedAccount = Integer.parseInt(request.getParameter("SedAccount"));
            int Amount = Integer.parseInt(request.getParameter("Amount"));
            int RecAccount = Integer.parseInt(request.getParameter("RecAccount"));
            int TBalance = Amount;
            int RecAccount1 = RecAccount;
            int Amount1 = Amount;
            HttpSession session = request.getSession();

            if (SedAccount == RecAccount) {
                session.setAttribute("message", "Sender and Receiver cannot be the same account");
                session.setAttribute("msgType", "error");
                request.getRequestDispatcher("ProfilePage.jsp").include(request, response);
                return; // stop further processing
            }
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/bank", "root", "");
                PreparedStatement ps = con.prepareStatement("select * from data where Account = ? ");
                ps.setLong(1, SedAccount);
                ResultSet rs = ps.executeQuery();

                PreparedStatement ps1 = con.prepareStatement("select * from data where Account = ? ");
                ps1.setLong(1, RecAccount);
                ResultSet rs1 = ps1.executeQuery();

                if (rs.next()) {
                    int SenderBalance = rs.getInt("Balance");
                    if (rs1.next()) {
                        if (SenderBalance >= Amount) {
                            int amt = rs.getInt("Balance");
                            amt -= Amount;
                            System.out.println(amt);
                            ps = con.prepareStatement("update data set Balance = ? where Account= ?");
                            ps.setInt(1, amt);
                            ps.setLong(2, SedAccount);
                            ps.executeUpdate();

                            ps = con.prepareStatement("update data set Balance = Balance + ? where Account=?");
                            ps.setInt(1, Amount);
                            ps.setLong(2, RecAccount);
                            int status = ps.executeUpdate();

                            

                            if (status > 0) {
                                session.setAttribute("TBalance", TBalance);
                                session.setAttribute("SedAccount", SedAccount);
                                session.setAttribute("RecAccount", RecAccount);
                                session.setAttribute("message", "Successfully sent to " + rs1.getString("Name") + " amount " + Amount);
                                session.setAttribute("msgType", "success");
                            }

                            request.getRequestDispatcher("History").forward(request, response);
                        } else {
                            session.setAttribute("message", "Not Suffcient Balance");
                            session.setAttribute("msgType", "error");

                            response.sendRedirect("ProfilePage.jsp");
                        }
                    } else {
                        session.setAttribute("message", "Receiver NOT found");
                        session.setAttribute("msgType", "error");

                        response.sendRedirect("ProfilePage.jsp");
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
