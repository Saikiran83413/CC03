package com.client;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.Dbcon.Database;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
/**
 * Servlet implementation class RequestDecrypt
 */
@WebServlet("/RequestDecrypt")
public class RequestDecrypt extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public RequestDecrypt() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		//doGet(request, response);
		
		
		
		HttpSession session = request.getSession();
        String requesterId = (String) session.getAttribute("cemailid");

        if (requesterId == null) {
            response.sendRedirect("CLogin.jsp");
            return;
        }

        int fileId = Integer.parseInt(request.getParameter("fileId"));
        String ownerId = request.getParameter("ownerId");

        try (Connection con = Database.getconnection()) {
            // Check if already requested
            PreparedStatement check = con.prepareStatement(
                "SELECT * FROM decrypt_requests WHERE file_id = ? AND requester_id = ?");
            check.setInt(1, fileId);
            check.setString(2, requesterId);
            ResultSet rs = check.executeQuery();

            if (rs.next()) {
                response.getWriter().println(" You’ve already requested decryption for this file.");
                return;
            }

            // Insert the decryption request
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO decrypt_requests(file_id, owner_id, requester_id, status,decrypt_key) VALUES (?, ?, ?, 'pending','pending')");
            ps.setInt(1, fileId);
            ps.setString(2, ownerId);
            ps.setString(3, requesterId);
            int rows = ps.executeUpdate();

            if (rows > 0) {
                response.getWriter().println(" Decryption request sent to file owner.");
            } else {
                response.getWriter().println(" Failed to send request.");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
	}

}
