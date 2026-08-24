<%@page import="java.sql.*"%>
<%@page import="com.Dbcon.Database"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%
    Connection connection = null;
    PreparedStatement preparedStatement = null;
    ResultSet resultSet = null;

    String action = request.getParameter("action");
    String id = request.getParameter("id");

    if (action != null && id != null) {
        try {
            connection = Database.getconnection();
            if (action.equals("approve")) {
                preparedStatement = connection.prepareStatement("UPDATE uregistration SET regstatus = 'approved' WHERE id = ?");
                preparedStatement.setInt(1, Integer.parseInt(id));
                preparedStatement.executeUpdate();
            } else if (action.equals("reject")) {
                preparedStatement = connection.prepareStatement("DELETE FROM uregistration WHERE id = ?");
                preparedStatement.setInt(1, Integer.parseInt(id));
                preparedStatement.executeUpdate();
            }
            response.sendRedirect("URegReq.jsp");
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            if (preparedStatement != null) preparedStatement.close();
            if (connection != null) connection.close();
        }
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="ISO-8859-1">
  <title>User Registration Requests | TPA Panel</title>
  <script src="https://cdn.tailwindcss.com"></script>
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
  <style>
    body {
      font-family: 'Poppins', sans-serif;
    }
  </style>
</head>
<body class="bg-gray-100 text-gray-800">

<!-- Header -->
<header class="bg-gradient-to-r from-indigo-700 to-purple-700 text-white py-6 shadow-md">
  <div class="max-w-7xl mx-auto px-4 flex justify-between items-center">
    <h1 class="text-3xl font-bold">EdgeDedupe</h1>
    <nav class="space-x-6 text-lg font-medium">
      <a href="TPAHome.jsp" class="hover:underline">Home</a>
      <a href="TPALogin.html" class="hover:underline">Logout</a>
    </nav>
  </div>
</header>

<div class="flex">
  <!-- Sidebar -->
  <aside class="w-64 bg-white shadow-lg h-screen p-6 space-y-6">
    <h2 class="text-xl font-semibold text-purple-700 border-b pb-2">TPA Modules</h2>
    <nav class="flex flex-col space-y-2 text-gray-700 font-medium">
  <a href="URegReq.jsp" class="px-4 py-2 rounded-lg hover:bg-white hover:shadow hover:text-purple-700 transition duration-200">User Registration Requests</a>
  <a href="FileUpReq.jsp" class="px-4 py-2 rounded-lg hover:bg-white hover:shadow hover:text-purple-700 transition duration-200">File Upload Requests</a>
  <a href="CRegReq.jsp" class="px-4 py-2 rounded-lg hover:bg-white hover:shadow hover:text-purple-700 transition duration-200">Client Registration Requests</a>
</nav>
  </aside>

  <!-- Main Content -->
  <main class="flex-1 p-10">
    <h2 class="text-3xl font-bold text-purple-700 mb-6">Pending User Registrations</h2>

    <div class="overflow-x-auto">
      <table class="min-w-full bg-white border border-gray-300 shadow-sm rounded-xl overflow-hidden">
        <thead class="bg-gray-200 text-gray-700">
          <tr>
            <th class="py-3 px-4 text-left">Name</th>
            <th class="py-3 px-4 text-left">Email ID</th>
            <th class="py-3 px-4 text-left">Gender</th>
            <th class="py-3 px-4 text-left">Mobile</th>
            <th class="py-3 px-4 text-left">DOB</th>
            <th class="py-3 px-4 text-left">Address</th>
            <th class="py-3 px-4 text-left">Actions</th>
          </tr>
        </thead>
        <tbody>
        <%
          try {
              connection = Database.getconnection();
              String sql = "SELECT * FROM uregistration WHERE regstatus = 'pending'";
              preparedStatement = connection.prepareStatement(sql);
              resultSet = preparedStatement.executeQuery();

              while (resultSet.next()) {
        %>
          <tr class="border-t">
            <td class="py-2 px-4"><%= resultSet.getString("name") %></td>
            <td class="py-2 px-4"><%= resultSet.getString("emailid") %></td>
            <td class="py-2 px-4"><%= resultSet.getString("gender") %></td>
            <td class="py-2 px-4"><%= resultSet.getLong("mobilenumber") %></td>
            <td class="py-2 px-4"><%= resultSet.getDate("dob") %></td>
            <td class="py-2 px-4"><%= resultSet.getString("address") %></td>
            <td class="py-2 px-4 space-x-2">
              <a href="URegReq.jsp?action=approve&id=<%= resultSet.getInt("id") %>"
                 class="bg-green-500 text-white px-3 py-1 rounded hover:bg-green-600">Approve</a>
              <a href="URegReq.jsp?action=reject&id=<%= resultSet.getInt("id") %>"
                 class="bg-red-500 text-white px-3 py-1 rounded hover:bg-red-600">Reject</a>
            </td>
          </tr>
        <%
              }
          } catch (Exception e) {
              e.printStackTrace();
          } finally {
              if (resultSet != null) resultSet.close();
              if (preparedStatement != null) preparedStatement.close();
              if (connection != null) connection.close();
          }
        %>
        </tbody>
      </table>
    </div>
  </main>
</div>

<!-- Footer -->
<footer class="bg-gray-900 text-white py-6 text-center text-sm">
  Designed by Sandeep &copy; 2025. All rights reserved.
</footer>

</body>
</html>
