<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String otp = (String) request.getAttribute("otp");
    String message = (String) request.getAttribute("message");
    boolean showOtpField = (otp != null);
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>User Login | EdgeDedupe</title>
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
<header class="bg-gradient-to-r from-indigo-700 to-purple-700 text-white py-6 shadow-lg">
  <div class="max-w-7xl mx-auto px-4 flex justify-between items-center">
    <h1 class="text-3xl font-bold">EdgeDedupe</h1>
    <nav class="space-x-6 text-lg font-medium">
      <a href="index.jsp" class="hover:underline">Home</a>
      <a href="#modules" class="hover:underline">Modules</a>
      <a href="#form" class="hover:underline">Login</a>
    </nav>
  </div>
</header>

<!-- Modules Grid -->
<section id="modules" class="py-12 bg-white">
  <div class="max-w-7xl mx-auto px-4">
    <h2 class="text-3xl font-bold text-center mb-8">Project Modules</h2>
    <div class="grid grid-cols-1 md:grid-cols-4 gap-6">
      <div class="bg-white shadow-md rounded-xl p-6 text-center hover:shadow-lg transition">
        <img src="https://cdn-icons-png.flaticon.com/512/1995/1995574.png" alt="User" class="w-16 h-16 mx-auto mb-4">
        <h3 class="text-xl font-semibold">User Module</h3>
        <p class="text-sm mt-2 text-gray-600">Secure authentication & access control protocols</p>
        <a href="ULogin.jsp" class="text-indigo-600 font-semibold text-sm mt-2 inline-block">Explore</a>
      </div>
      <div class="bg-white shadow-md rounded-xl p-6 text-center hover:shadow-lg transition">
        <img src="https://cdn-icons-png.flaticon.com/512/1995/1995524.png" alt="Client" class="w-16 h-16 mx-auto mb-4">
        <h3 class="text-xl font-semibold">Client Module</h3>
        <p class="text-sm mt-2 text-gray-600">Search & request data securely</p>
        <a href="CLogin.jsp" class="text-indigo-600 font-semibold text-sm mt-2 inline-block">Explore</a>
      </div>
      <div class="bg-white shadow-md rounded-xl p-6 text-center hover:shadow-lg transition">
        <img src="https://cdn-icons-png.flaticon.com/512/3242/3242257.png" alt="TPA" class="w-16 h-16 mx-auto mb-4">
        <h3 class="text-xl font-semibold">TPA Module</h3>
        <p class="text-sm mt-2 text-gray-600">Third-party verification & audit</p>
        <a href="TPALogin.html" class="text-indigo-600 font-semibold text-sm mt-2 inline-block">Explore</a>
      </div>
      <div class="bg-white shadow-md rounded-xl p-6 text-center hover:shadow-lg transition">
        <img src="https://cdn-icons-png.flaticon.com/512/1048/1048953.png" alt="Storage" class="w-16 h-16 mx-auto mb-4">
        <h3 class="text-xl font-semibold text-purple-700">Storage Server</h3>
        <p class="text-sm mt-2 text-gray-600">Secure data storage with deduplication</p>
        <a href="StorageServer.html" class="text-purple-600 font-semibold text-sm mt-2 inline-block">Explore</a>
      </div>
    </div>
  </div>
</section>

<!-- Login Form Section -->
<section id="form" class="py-16 bg-gradient-to-br from-blue-50 to-purple-50">
  <div class="max-w-xl mx-auto bg-white shadow-xl rounded-3xl p-10">
    <h2 class="text-3xl font-bold text-center text-indigo-700 mb-6">User Login</h2>

    <% if (message != null) { %>
      <p class="text-red-600 text-sm text-center mb-4 font-medium"><%= message %></p>
    <% } %>

    <!-- Step 1: Get OTP -->
    <form action="GenerateOtp" method="post" class="space-y-5">
      <input type="email" name="emailid" placeholder="Enter Your Email ID"
             value="<%= request.getParameter("emailid") != null ? request.getParameter("emailid") : "" %>"
             required
             class="w-full px-4 py-3 rounded-lg border border-gray-300 focus:outline-none focus:ring-2 focus:ring-indigo-500">
      <input type="password" name="password" placeholder="Enter Your Password" required
             class="w-full px-4 py-3 rounded-lg border border-gray-300 focus:outline-none focus:ring-2 focus:ring-indigo-500">
      <button type="submit"
              class="w-full bg-indigo-600 hover:bg-indigo-700 text-white font-semibold py-3 rounded-lg transition">
        Get OTP
      </button>
    </form>

    <% if (showOtpField) { %>
      <form action="ULogin" method="post" class="mt-8 space-y-4">
        <input type="hidden" name="emailid" value="<%= request.getParameter("emailid") %>">
        <input type="hidden" name="password" value="<%= request.getParameter("password") %>">
        <p class="text-sm font-medium text-green-700 text-center">OTP Sent: <strong><%= otp %></strong></p>
        <input type="text" name="otp" placeholder="Enter OTP" required
               class="w-full px-4 py-3 rounded-lg border border-gray-300 focus:outline-none focus:ring-2 focus:ring-purple-500">
        <button type="submit"
                class="w-full bg-purple-600 hover:bg-purple-700 text-white font-semibold py-3 rounded-lg transition">
          Login
        </button>
      </form>
    <% } %>

    <p class="text-center text-sm text-gray-600 mt-6">
      Don't have an account? <a href="URegistration.jsp" class="text-indigo-600 hover:underline">Register here</a>
    </p>
  </div>
</section>

<!-- Footer -->
<footer class="bg-gray-900 text-white py-6 text-center text-sm">
  Designed by Sandeep &copy; 2025. All rights reserved.
</footer>

</body>
</html>
