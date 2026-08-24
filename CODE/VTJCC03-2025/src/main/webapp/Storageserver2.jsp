<%@page import="java.sql.SQLException"%>
<%@page import="com.Dbcon.Database"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="ISO-8859-1">
  <title>Storage Server 2 | EdgeDedupe</title>
  <script src="https://cdn.tailwindcss.com"></script>
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
  <style>
    body {
      font-family: 'Poppins', sans-serif;
    }
    .sidebar-link:hover {
      background-color: white;
      color: #6b21a8;
    }
  </style>
</head>
<body class="bg-gray-50 text-gray-800">

<!-- Header -->
<header class="bg-gradient-to-r from-indigo-700 to-purple-700 text-white py-6 shadow-md">
  <div class="max-w-7xl mx-auto px-4 flex justify-between items-center">
    <h1 class="text-3xl font-bold">EdgeDedupe</h1>
    <nav class="space-x-6 text-lg font-medium">
      <a href="SSHome.jsp" class="hover:underline">Home</a>
      <a href="StorageServer.html" class="hover:underline">Logout</a>
    </nav>
  </div>
</header>

<!-- Main Layout -->
<div class="flex max-w-7xl mx-auto mt-8">

  <!-- Sidebar -->
  <aside class="w-64 bg-white rounded-xl shadow-md p-6 mr-6">
    <h2 class="text-xl font-semibold mb-4 text-purple-700">Storage Modules</h2>
    <nav class="flex flex-col space-y-3">
      <a href="Storageserver1.jsp" class="sidebar-link px-4 py-2 rounded-md text-purple-700 hover:bg-purple-100">Storage Server 1</a>
      <a href="Storageserver2.jsp" class="sidebar-link px-4 py-2 rounded-md bg-purple-700 text-white font-medium">Storage Server 2</a>
      <a href="Storageserver3.jsp" class="sidebar-link px-4 py-2 rounded-md text-purple-700 hover:bg-purple-100">Storage Server 3</a>
    </nav>
  </aside>

  <!-- Content -->
  <main class="flex-1 bg-white p-8 rounded-xl shadow-md">
    <h2 class="text-2xl font-bold text-purple-700 mb-6">Storage Server 2</h2>
    <div class="overflow-x-auto">
      <table class="min-w-full table-auto border border-gray-200">
        <thead class="bg-purple-100 text-purple-800">
          <tr>
            <th class="px-4 py-2 border">ID</th>
            <th class="px-4 py-2 border">Filename</th>
            <th class="px-4 py-2 border">Encrypted Data</th>
            <th class="px-4 py-2 border">Owner ID</th>
            <th class="px-4 py-2 border">File Size</th>
            <th class="px-4 py-2 border">File Hash</th>
            <th class="px-4 py-2 border">Upload Time</th>
          </tr>
        </thead>
        <tbody class="text-center text-sm">
        <%
            Connection conn = null;
            PreparedStatement pstmt = null;
            ResultSet rs = null;
            try {
                conn = Database.getconnection();
                String sql = "SELECT id, filename, encrypted_data, userid,filesize,file_hash,upload_time FROM uploaded_files WHERE storage_server='Server2'";
                pstmt = conn.prepareStatement(sql);
                rs = pstmt.executeQuery();
                while (rs.next()) {
                    int id = rs.getInt("id");
                    String filename = rs.getString("filename");
                    String encrypteddata = rs.getString("encrypted_data");
                    if(encrypteddata != null && encrypteddata.length() > 25) {
                        encrypteddata = encrypteddata.substring(0, 25) + "...";
                    }
                    String ownerid = rs.getString("userid");
                    String filesize = rs.getString("filesize");
                    String filehash = rs.getString("file_hash");
                    String time = rs.getString("upload_time");
        %>
          <tr class="border-b hover:bg-gray-50">
            <td class="px-4 py-2 border"><%= id %></td>
            <td class="px-4 py-2 border"><%= filename %></td>
            <td class="px-4 py-2 border"><%= encrypteddata %></td>
            <td class="px-4 py-2 border"><%= ownerid %></td>
            <td class="px-4 py-2 border"><%= filesize %></td>
            <td class="px-4 py-2 border"><%= filehash %></td>
            <td class="px-4 py-2 border"><%= time %></td>
          </tr>
        <%
                }
            } catch (Exception e) {
        %>
          <tr><td colspan="7" class="px-4 py-2 text-red-500">Error: <%= e.getMessage() %></td></tr>
        <%
            } finally {
                try {
                    if (rs != null) rs.close();
                    if (pstmt != null) pstmt.close();
                    if (conn != null) conn.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        %>
        </tbody>
      </table>
    </div>
  </main>
</div>

<br><br><br><br><br><br><br><br><br><br>

<!-- Footer -->
<footer class="bg-gray-900 text-white py-6 text-center text-sm mt-12">
  Designed by Sandeep &copy; 2025. All rights reserved.
</footer>

</body>
</html>
