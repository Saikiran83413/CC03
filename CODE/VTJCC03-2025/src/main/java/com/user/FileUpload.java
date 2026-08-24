package com.user;

import java.io.IOException;

import javax.crypto.Cipher;
import javax.crypto.SecretKey;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;
import com.user.CryptoUtil;
import com.Dbcon.Database;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.*;
import java.security.*;
import java.sql.*;
import java.util.*;

/**
 * Servlet implementation class FileUpload
 */
@WebServlet("/FileUpload")
@MultipartConfig
public class FileUpload extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private static final int CHUNK_SIZE = 4096; // 4KB   
    /**
     * @see HttpServlet#HttpServlet()
     */
    public FileUpload() {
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
	protected void 
	doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		//doGet(request, response);
		
		HttpSession session = request.getSession();
        String  userId =  (String) session.getAttribute("uemailid"); // Using session attribute

        if (userId == null) {
            response.sendRedirect("ULogin.jsp");
            return;
        }

        String customFilename = request.getParameter("filename");
        Part filePart = request.getPart("file");
        String storage=request.getParameter("server");
        
        InputStream inputStream = filePart.getInputStream();
        ByteArrayOutputStream buffer = new ByteArrayOutputStream();
        byte[] temp = new byte[1024];
        int bytesRead;
        while ((bytesRead = inputStream.read(temp)) != -1) {
            buffer.write(temp, 0, bytesRead);
        }
        byte[] fileBytes = buffer.toByteArray();

        if (fileBytes.length > (5 * 1024 * 1024)) {
            response.getWriter().println("File too large. Max 5MB allowed.");
            return;
        }

        try (Connection con = Database.getconnection()) {
            // ✅ Compute file hash for deduplication (uEDDE-A logic)
            String fileHash = CryptoUtil.sha256(fileBytes);
            PreparedStatement checkDup = con.prepareStatement(
                "SELECT id FROM uploaded_files WHERE file_hash = ?");
            checkDup.setString(1, fileHash);
            ResultSet dupRs = checkDup.executeQuery();
            if (dupRs.next()) {
                response.getWriter().println("❌ Duplicate file detected. Upload rejected.");
                return;
            }
            
            
            PreparedStatement checkName = con.prepareStatement(
            	    "SELECT id FROM uploaded_files WHERE filename = ? AND userid = ?");
            	checkName.setString(1, customFilename);
            	checkName.setString(2, userId);
            	ResultSet nameRs = checkName.executeQuery();
            	if (nameRs.next()) {
            	    response.getWriter().println("❌ A file with the same name already exists for this user.");
            	    return;
            	}

            // ✅ Generate fresh RSA key pair per upload
            KeyPair rsaKeyPair = CryptoUtil.generateRSAKeyPair();
            SecretKey aesKey = CryptoUtil.generateAESKey();

            String publicKeyStr = CryptoUtil.keyToString(rsaKeyPair.getPublic()).substring(0, 8);
            String privateKeyStr = CryptoUtil.keyToString(rsaKeyPair.getPrivate()).substring(0, 8);

            String publickey = generateRandomString(8, publicKeyStr);
            String privatekey=generateRandomString(8, privateKeyStr);
            
            
            // ✅ Encrypt entire file with AES
            String encryptedFullData = CryptoUtil.encryptAES(fileBytes, aesKey);
            String originalText = new String(fileBytes, "UTF-8");

            // ✅ Insert into uploaded_files
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO uploaded_files(userid, filename, filesize, filedata, encrypted_data, file_hash, public_key, private_key, status, upload_time,storage_server) " +
                        "VALUES (?, ?, ?, ?, ?, ?, ?, ?, 'pending', NOW(),?)",
                Statement.RETURN_GENERATED_KEYS);
            ps.setString(1, userId);
            ps.setString(2, customFilename);
            ps.setLong(3, fileBytes.length);
            ps.setString(4, originalText); // Store actual text
            ps.setString(5, encryptedFullData);
            ps.setString(6, fileHash);
            ps.setString(7, publickey);
            ps.setString(8, privatekey);
            ps.setString(9, storage);
            ps.executeUpdate();

            ResultSet rs = ps.getGeneratedKeys();
            rs.next();
            int fileId = rs.getInt(1);

            // ✅ Store encrypted chunks with chunk_hash
            for (int i = 0, index = 0; i < fileBytes.length; i += CHUNK_SIZE, index++) {
                byte[] chunk = Arrays.copyOfRange(fileBytes, i, Math.min(fileBytes.length, i + CHUNK_SIZE));
                byte[] encryptedChunk = CryptoUtil.encryptAESRaw(chunk, aesKey);
                String encryptedChunkBase64 = Base64.getEncoder().encodeToString(encryptedChunk);
                String chunkHash = CryptoUtil.sha256(chunk);

                PreparedStatement chunkStmt = con.prepareStatement(
                        "INSERT INTO file_chunks(file_id, chunk_index, chunk_hash, encrypted_chunk) VALUES (?, ?, ?, ?)");
                chunkStmt.setInt(1, fileId);
                chunkStmt.setInt(2, index);
                chunkStmt.setString(3, chunkHash);
                chunkStmt.setString(4, encryptedChunkBase64);
                chunkStmt.executeUpdate();
            }

            response.getWriter().println("File uploaded Successfully with Chunk hashing.");

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Upload Failed: " + e.getMessage());
        }
    }
	
	
	private String generateRandomString(int length,String data) {
        String CHARACTERS = data;
        SecureRandom random = new SecureRandom();
        StringBuilder sb = new StringBuilder(length);
        for (int i = 0; i < length; i++) {
            sb.append(CHARACTERS.charAt(random.nextInt(CHARACTERS.length())));
        }
        return sb.toString();
    }
}
