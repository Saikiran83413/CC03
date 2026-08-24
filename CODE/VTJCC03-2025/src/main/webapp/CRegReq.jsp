<%@page import="java.sql.SQLException"%>
<%@page import="java.sql.Date"%>
<%@page import="com.Dbcon.Database"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="ISO-8859-1">
  <title>Client Registration Requests | EdgeDedupe</title>
  <script src="https://cdn.tailwindcss.com"></script>
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
  <style>
    body {
      font-family: 'Poppins', sans-serif;
    }
    .sidebar-link:hover {
      background-color: white;
      color: #4f46e5;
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

<div class="flex">
  <!-- Sidebar -->
  <aside class="w-64 bg-indigo-100 min-h-screen p-6">
    <nav class="space-y-4">
      <a href="URegReq.jsp" class="block px-4 py-2 rounded-lg text-lg font-medium text-indigo-700 sidebar-link">User Registration Requests</a>
      <a href="FileUpReq.jsp" class="block px-4 py-2 rounded-lg text-lg font-medium text-indigo-700 sidebar-link">File Upload Requests</a>
      <a href="CRegReq.jsp" class="block px-4 py-2 rounded-lg text-lg font-medium text-indigo-700 sidebar-link">Client Registration Requests</a>
    </nav>
  </aside>

  <!-- Main Content -->
  <main class="flex-1 p-10">
    <h2 class="text-3xl font-semibold mb-6">Client Registration Requests</h2>
    <div class="overflow-x-auto">
      <table class="min-w-full bg-white border border-gray-300 rounded-xl">
        <thead class="bg-indigo-100">
          <tr>
            <th class="py-2 px-4 border">Name</th>
            <th class="py-2 px-4 border">Email ID</th>
            <th class="py-2 px-4 border">Gender</th>
            <th class="py-2 px-4 border">Mobile Number</th>
            <th class="py-2 px-4 border">Date of Birth</th>
            <th class="py-2 px-4 border">Address</th>
            <th class="py-2 px-4 border">Actions</th>
          </tr>
        </thead>
        <tbody>
<%
  Connection connection = null;
  PreparedStatement preparedStatement = null;
  ResultSet resultSet = null;

  try {
      connection = Database.getconnection();
      String sql = "SELECT * FROM cregistration WHERE regstatus = 'pending'";
      preparedStatement = connection.prepareStatement(sql);
      resultSet = preparedStatement.executeQuery();

      while (resultSet.next()) {
          int id = resultSet.getInt("id");
          String name = resultSet.getString("name");
          String emailid = resultSet.getString("emailid");
          String gender = resultSet.getString("gender");
          long mobilenumber = resultSet.getLong("mobilenumber");
          Date dateofbirth = resultSet.getDate("dob");
          String address = resultSet.getString("address");
%>
          <tr>
            <td class="py-2 px-4 border"><%= name %></td>
            <td class="py-2 px-4 border"><%= emailid %></td>
            <td class="py-2 px-4 border"><%= gender %></td>
            <td class="py-2 px-4 border"><%= mobilenumber %></td>
            <td class="py-2 px-4 border"><%= dateofbirth %></td>
            <td class="py-2 px-4 border"><%= address %></td>
            <td class="py-2 px-4 border space-x-2">
              <a href="CRegReq.jsp?action=approve&id=<%= id %>" class="text-green-600 font-medium">Approve</a>
              <a href="CRegReq.jsp?action=reject&id=<%= id %>" class="text-red-600 font-medium">Reject</a>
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
              String updateSQL = "UPDATE cregistration SET regstatus = 'approved' WHERE id = ?";
              preparedStatement = connection.prepareStatement(updateSQL);
              preparedStatement.setInt(1, Integer.parseInt(id));
              preparedStatement.executeUpdate();
              response.sendRedirect("CRegReq.jsp");
          } else if (action.equals("reject")) {
              String deleteSQL = "DELETE FROM cregistration WHERE id = ?";
              preparedStatement = connection.prepareStatement(deleteSQL);
              preparedStatement.setInt(1, Integer.parseInt(id));
              preparedStatement.executeUpdate();
              response.sendRedirect("CRegReq.jsp");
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
<footer class="bg-gray-900 text-white py-6 text-center text-sm mt-12">
  Designed by Sandeep &copy; 2025. All rights reserved.
</footer>

</body>
</html>
