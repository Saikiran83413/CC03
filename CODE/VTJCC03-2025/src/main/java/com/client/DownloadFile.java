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
import java.io.*;
import java.sql.*;

/**
 * Servlet implementation class DownloadFile
 */
@WebServlet("/DownloadFile")
public class DownloadFile extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public DownloadFile() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		//response.getWriter().append("Served at: ").append(request.getContextPath());
		
		
		String fileIdStr = request.getParameter("fileId");

        if (fileIdStr == null) {
            response.getWriter().println("Missing file ID.");
            return;
        }

        try (Connection con = Database.getconnection()) {
            PreparedStatement ps = con.prepareStatement(
                "SELECT filename, filedata FROM uploaded_files WHERE id = ?");
            ps.setInt(1, Integer.parseInt(fileIdStr));
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                String filename = rs.getString("filename");
                String filedata = rs.getString("filedata");

                response.setContentType("text/plain");
                response.setHeader("Content-Disposition", "attachment;filename=" + filename);
                PrintWriter out = response.getWriter();
                out.print(filedata);
                out.flush();
            } else {
                response.getWriter().println("File not found.");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Download failed: " + e.getMessage());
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
