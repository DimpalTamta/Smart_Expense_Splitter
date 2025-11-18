package servlets;

import util.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        // Get data from register form
        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        try {
            // Get DB connection
            Connection con = DBConnection.getConnection();
            PreparedStatement pst = con.prepareStatement(
                "INSERT INTO users(username,email,password) VALUES(?,?,?)"
            );
            pst.setString(1, username);
            pst.setString(2, email);
            pst.setString(3, password);

            int row = pst.executeUpdate();

            if(row > 0) {
                // Registration successful → forward to login.jsp with success message
                request.setAttribute("successMessage", "Registration successful! Please login.");
                request.getRequestDispatcher("login.jsp").forward(request, response);
            }

            con.close();
        } catch(SQLException e) {
            // Handle duplicate username/email
            if(e.getErrorCode() == 1062) { // MySQL duplicate key error
                request.setAttribute("errorMessage", "Username or Email already exists!");
            } else {
                request.setAttribute("errorMessage", "Registration failed! Try again.");
            }
            request.getRequestDispatcher("register.jsp").forward(request, response);
        } catch(Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Something went wrong! Try again.");
            request.getRequestDispatcher("register.jsp").forward(request, response);
        }
    }
}
