package login;

import java.io.IOException;
import java.sql.*;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class LoginS
 */
@WebServlet("/LoginS")
public class LoginS extends HttpServlet {
	private static final long serialVersionUID = 1L;
     
	public void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // obter as credenciais de login do usuário do formulário de login
        String usercode = request.getParameter("usercode");
        String userpass = request.getParameter("userpass");

        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;

        try {
            Class.forName("com.mysql.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/sghe", "gildo", "2024");

            String query = "SELECT * FROM users WHERE usercode=? AND userpass=?";
            pstmt = conn.prepareStatement(query);
            pstmt.setString(1, usercode);
            pstmt.setString(2, userpass);
            rs = pstmt.executeQuery();

            if (rs.next()) {
                String category = rs.getString("usertype");

                if (category.equals("user")) {
                    response.sendRedirect("./MaternidadeDash/maternidade.html");
                } else if (category.equals("admin")) {
                    response.sendRedirect("./Forms/admin.jsp");
                }else if (category.equals("rh")) {
                    response.sendRedirect("./RHDash/humanresources.html");
                }else if (category.equals("crematory")) {
                    response.sendRedirect("./CrematoryDash/crematory.html");
                }else if (category.equals("accountant")) {
                    response.sendRedirect("./AccountantDash/accountant.html");
                }else if (category.equals("medic")) {
                    response.sendRedirect("./MedicDash/medical.html");
                }
            } else {
                request.setAttribute("errorMessage", "Credenciais de login inválidas.");
                RequestDispatcher rd = request.getRequestDispatcher("index.jsp");
                rd.forward(request, response);
            }
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        } finally {
            try {
                if (rs != null) rs.close();
                if (pstmt != null) pstmt.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
    
}
