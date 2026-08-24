<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String msg = (String) request.getAttribute("message");
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Client Registration | EdgeDedupe</title>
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
      <a href="#form" class="hover:underline">Register</a>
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
        <h3 class="text-xl font-semibold text-purple-700">Client Module</h3>
        <p class="text-sm mt-2 text-gray-600">Search & request data securely</p>
        <a href="CLogin.jsp" class="text-purple-600 font-semibold text-sm mt-2 inline-block">Explore</a>
      </div>
      <div class="bg-white shadow-md rounded-xl p-6 text-center hover:shadow-lg transition">
        <img src="https://cdn-icons-png.flaticon.com/512/3242/3242257.png" alt="TPA" class="w-16 h-16 mx-auto mb-4">
        <h3 class="text-xl font-semibold">TPA Module</h3>
        <p class="text-sm mt-2 text-gray-600">Third-party verification & audit</p>
        <a href="TPALogin.html" class="text-indigo-600 font-semibold text-sm mt-2 inline-block">Explore</a>
      </div>
      <div class="bg-white shadow-md rounded-xl p-6 text-center hover:shadow-lg transition">
        <img src="https://cdn-icons-png.flaticon.com/512/1048/1048953.png" alt="Storage" class="w-16 h-16 mx-auto mb-4">
        <h3 class="text-xl font-semibold">Storage Server</h3>
        <p class="text-sm mt-2 text-gray-600">Secure data storage with deduplication</p>
        <a href="StorageServer.html" class="text-indigo-600 font-semibold text-sm mt-2 inline-block">Explore</a>
      </div>
    </div>
  </div>
</section>

<!-- Registration Form -->
<section id="form" class="py-16 bg-gradient-to-br from-blue-50 to-purple-50">
  <div class="max-w-xl mx-auto bg-white shadow-xl rounded-3xl p-10">
    <h2 class="text-3xl font-bold text-center text-purple-700 mb-6">Client Registration</h2>

    <% if (msg != null) { %>
      <p class="text-red-600 text-center font-medium mb-4"><%= msg %></p>
    <% } %>

    <form action="CRegistration" method="post" class="space-y-5">
      <input type="text" name="name" placeholder="Enter Your Name" required
             class="w-full px-4 py-3 rounded-lg border border-gray-300 focus:ring-2 focus:ring-purple-500 outline-none">

      <input type="email" name="emailid" placeholder="Enter Your Email ID" required
             class="w-full px-4 py-3 rounded-lg border border-gray-300 focus:ring-2 focus:ring-purple-500 outline-none">

      <input type="password" name="password" placeholder="Enter Your Password"
             pattern="(?=.*[0-9])(?=.*[!@#$%^&*])(?=.*[a-zA-Z]).{6,}"
             title="Password must contain at least 6 characters including a letter, a number, and a special character (!@#$%^&*)."
             required
             class="w-full px-4 py-3 rounded-lg border border-gray-300 focus:ring-2 focus:ring-purple-500 outline-none">

      <select name="gender" required
              class="w-full px-4 py-3 rounded-lg border border-gray-300 focus:ring-2 focus:ring-purple-500 outline-none">
        <option value="">Select Gender</option>
        <option value="male">Male</option>
        <option value="female">Female</option>
        <option value="other">Other</option>
      </select>

      <input type="tel" name="number" placeholder="Enter Your Mobile Number"
             pattern="[6-9][0-9]{9}" title="Mobile number must be 10 digits starting with 6, 7, 8, or 9."
             required
             class="w-full px-4 py-3 rounded-lg border border-gray-300 focus:ring-2 focus:ring-purple-500 outline-none">

      <input type="date" name="dob" required
             class="w-full px-4 py-3 rounded-lg border border-gray-300 focus:ring-2 focus:ring-purple-500 outline-none">

      <input type="text" name="address" placeholder="Enter Your Address" required
             class="w-full px-4 py-3 rounded-lg border border-gray-300 focus:ring-2 focus:ring-purple-500 outline-none">

      <button type="submit"
              class="w-full bg-purple-600 hover:bg-purple-700 text-white font-semibold py-3 rounded-lg transition">
        Register
      </button>
    </form>

    <p class="text-center text-sm text-gray-600 mt-6">
      Already registered? <a href="CLogin.jsp" class="text-purple-600 hover:underline">Click here to Login</a>
    </p>
  </div>
</section>

<!-- Footer -->
<footer class="bg-gray-900 text-white py-6 text-center text-sm">
  Designed by Sandeep &copy; 2025. All rights reserved.
</footer>

</body>
</html>
