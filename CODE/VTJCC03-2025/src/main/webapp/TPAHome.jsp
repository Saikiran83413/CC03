<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%
  String emailid = (String) session.getAttribute("tpaemailid");
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="ISO-8859-1">
  <title>TPA Home | EdgeDedupe</title>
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
    <h1 class="text-3xl font-bold">EdgeDedupe</h1>
    <nav class="space-x-6 text-lg font-medium">
      <a href="index.jsp" class="hover:underline">Home</a>
      <a href="TPALogin.html" class="hover:underline">Logout</a>
    </nav>
  </div>
</header>

<!-- Welcome Section -->
<section class="py-12 bg-white text-center">
  <h2 class="text-4xl font-bold text-purple-700">
    Welcome, <span class="text-gray-900"><%= emailid != null ? emailid : "TPA" %></span>
  </h2>
  <p class="text-lg mt-2 text-gray-600">Manage registration and file upload approval requests.</p>
</section>

<!-- Modules Section -->
<section class="py-12 bg-gradient-to-br from-blue-50 to-purple-50">
  <div class="max-w-6xl mx-auto px-4">
    <h3 class="text-3xl font-bold text-center text-gray-800 mb-10">Your Modules</h3>
    <div class="grid grid-cols-1 sm:grid-cols-3 gap-8">

      <!-- User Registration Requests -->
      <a href="URegReq.jsp" class="bg-white rounded-2xl p-6 shadow-lg hover:shadow-xl transition transform hover:-translate-y-1 text-center">
        <img src="https://cdn-icons-png.flaticon.com/512/6334/6334422.png" alt="User Reg" class="w-16 h-16 mx-auto mb-4">
        <h4 class="text-xl font-semibold text-purple-700">User Registration</h4>
        <p class="text-gray-600 text-sm mt-2">Approve or reject new user registrations.</p>
      </a>

      <!-- File Upload Requests -->
      <a href="FileUpReq.jsp" class="bg-white rounded-2xl p-6 shadow-lg hover:shadow-xl transition transform hover:-translate-y-1 text-center">
        <img src="https://cdn-icons-png.flaticon.com/512/159/159604.png" alt="File Upload" class="w-16 h-16 mx-auto mb-4">
        <h4 class="text-xl font-semibold text-purple-700">File Upload Requests</h4>
        <p class="text-gray-600 text-sm mt-2">Review and approve file uploads.</p>
      </a>

      <!-- Client Registration Requests -->
      <a href="CRegReq.jsp" class="bg-white rounded-2xl p-6 shadow-lg hover:shadow-xl transition transform hover:-translate-y-1 text-center">
        <img src="https://cdn-icons-png.flaticon.com/512/847/847969.png" alt="Client Reg" class="w-16 h-16 mx-auto mb-4">
        <h4 class="text-xl font-semibold text-purple-700">Client Registration</h4>
        <p class="text-gray-600 text-sm mt-2">Approve or reject client access requests.</p>
      </a>

    </div>
  </div>
</section>

<br><br><br><br><br><br><br><br>

<!-- Footer -->
<footer class="bg-gray-900 text-white py-6 text-center text-sm">
  Designed by Sandeep &copy; 2025. All rights reserved.
</footer>

</body>
</html>
