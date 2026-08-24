<%@page import="java.sql.Timestamp"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@page import="com.Dbcon.Database"%>
<%@page import="java.sql.SQLException"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="ISO-8859-1">
  <title>File Upload Requests | TPA Panel</title>
  <script src="https://cdn.tailwindcss.com"></script>
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
  <style>
    body {
      font-family: 'Poppins', sans-serif;
    }
  </style>
</head>
<body class="bg-gray-50 text-gray-800">

<!-- Header -->
<header class="bg-gradient-to-r from-indigo-700 to-purple-700 text-white py-6 shadow-md">
  <div class="max-w-7xl mx-auto px-4 flex justify-between items-center">
    <h1 class="text-3xl font-bold">EdgeDedupe - TPA Panel</h1>
    <nav class="space-x-6 text-lg font-medium">
      <a href="TPAHome.jsp" class="hover:underline">Home</a>
      <a href="TPALogin.html" class="hover:underline">Logout</a>
    </nav>
  </div>
</header>

<!-- Layout -->
<div class="flex">
  <!-- Sidebar -->
  <aside class="w-64 bg-purple-100 min-h-screen p-6">
    <nav class="flex flex-col space-y-2 text-gray-700 font-medium">
      <a href="URegReq.jsp" class="px-4 py-2 rounded-lg hover:bg-white hover:shadow hover:text-purple-700 transition duration-200">User Registration Requests</a>
      <a href="FileUpReq.jsp" class="px-4 py-2 rounded-lg bg-white text-purple-700 shadow">File Upload Requests</a>
      <a href="CRegReq.jsp" class="px-4 py-2 rounded-lg hover:bg-white hover:shadow hover:text-purple-700 transition duration-200">Client Registration Requests</a>
    </nav>
  </aside>

  <!-- Main Content -->
  <main class="flex-1 p-10">
    <h2 class="text-2xl font-semibold mb-6 text-purple-800">File Upload Requests</h2>

    <div class="overflow-x-auto">
      <table class="min-w-full bg-white shadow rounded-lg">
        <thead class="bg-purple-200 text-purple-900">
          <tr>
            <th class="py-2 px-4 text-left">ID</th>
            <th class="py-2 px-4 text-left">User ID</th>
            <th class="py-2 px-4 text-left">File Name</th>
            <th class="py-2 px-4 text-left">Size</th>
            <th class="py-2 px-4 text-left">Encrypted Data</th>
            <th class="py-2 px-4 text-left">Hash</th>
            <th class="py-2 px-4 text-left">Upload Time</th>
            <th class="py-2 px-4 text-left">Action</th>
          </tr>
        </thead>
        <tbody>
<%
Connection connection = null;
PreparedStatement preparedStatement = null;
ResultSet resultSet = null;
try {
    connection = Database.getconnection();
    String sql = "SELECT * FROM uploaded_files WHERE status = 'pending'";
    preparedStatement = connection.prepareStatement(sql);
    resultSet = preparedStatement.executeQuery();
    while (resultSet.next()) {
        int id = resultSet.getInt("id");
        String user = resultSet.getString("userid");
        String file = resultSet.getString("filename");
        String size = resultSet.getString("filesize");
        String encrypted = resultSet.getString("encrypted_data").substring(0, 50);
        String hash = resultSet.getString("file_hash");
        Timestamp time = resultSet.getTimestamp("upload_time");
%>
<tr class="border-t">
  <td class="py-2 px-4"><%= id %></td>
  <td class="py-2 px-4"><%= user %></td>
  <td class="py-2 px-4"><%= file %></td>
  <td class="py-2 px-4"><%= size %></td>
  <td class="py-2 px-4 text-xs"><%= encrypted %>...</td>
  <td class="py-2 px-4 text-xs"><%= hash %></td>
  <td class="py-2 px-4"><%= time %></td>
  <td class="py-2 px-4">
    <a href="FileUpReq.jsp?action=approve&id=<%= id %>" class="text-green-600 hover:underline mr-2">Approve</a>
    <a href="FileUpReq.jsp?action=reject&id=<%= id %>" class="text-red-600 hover:underline">Reject</a>
  </td>
</tr>
<%
    }
} catch (Exception e) {
    e.printStackTrace();
} finally {
    try {
        if (resultSet != null) resultSet.close();
        if (preparedStatement != null) preparedStatement.close();
        if (connection != null) connection.close();
    } catch (SQLException e) {
        e.printStackTrace();
    }
}
String action = request.getParameter("action");
String id = request.getParameter("id"); 
if (action != null && id != null) {
    try {
        connection = Database.getconnection();
        if (action.equals("approve")) {
            String updateSQL = "UPDATE uploaded_files SET status = 'approved' WHERE id = ?";
            preparedStatement = connection.prepareStatement(updateSQL);
            preparedStatement.setInt(1, Integer.parseInt(id));
            preparedStatement.executeUpdate();
            response.sendRedirect("FileUpReq.jsp");
        } else if (action.equals("reject")) {
            String deleteSQL = "DELETE FROM uploaded_files WHERE id = ?";
            preparedStatement = connection.prepareStatement(deleteSQL);
            preparedStatement.setInt(1, Integer.parseInt(id));
            preparedStatement.executeUpdate();
            response.sendRedirect("FileUpReq.jsp");
        }
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        try {
            if (preparedStatement != null) preparedStatement.close();
            if (connection != null) connection.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
%>
        </tbody>
      </table>
    </div>
  </main>
</div>

<!-- Footer -->
<footer class="bg-gray-900 text-white py-6 text-center text-sm mt-10">
  Designed by Sandeep &copy; 2025. All rights reserved.
</footer>

</body>
</html>
