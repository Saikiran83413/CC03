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
 * Servlet implementation class FileSearch
 */
@WebServlet("/FileSearch")
public class FileSearch extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public FileSearch() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		//response.getWriter().append("Served at: ").append(request.getContextPath());
		
		
		String keyword = request.getParameter("search");

        try (Connection con = Database.getconnection()) {
            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM uploaded_files WHERE filename LIKE ? AND status = 'approved'");
            ps.setString(1, "%" + keyword + "%");

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                request.setAttribute("fileFound", true);
                request.setAttribute("fileId", rs.getInt("id"));
                request.setAttribute("filename", rs.getString("filename"));
                request.setAttribute("publicKey", rs.getString("public_key"));
                request.setAttribute("ownerId", rs.getString("userid")); // Note: varchar in your table
                request.setAttribute("encryptedData", rs.getString("encrypted_data"));
                request.setAttribute("fileHash", rs.getString("file_hash"));
                request.setAttribute("storageserver", rs.getString("storage_server"));
            } else {
                request.setAttribute("fileFound", false);
            }

            request.getRequestDispatcher("SearchFile.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
		
		
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
