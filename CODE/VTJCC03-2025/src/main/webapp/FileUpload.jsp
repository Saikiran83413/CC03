<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%
    String email = (String) session.getAttribute("uemailid");
    if (email == null) {
        response.sendRedirect("ULogin.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="ISO-8859-1">
    <title>File Upload - EdgeDedupe</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Poppins', sans-serif;
        }
    </style>
</head>
<body class="bg-gray-100 min-h-screen flex flex-col">

<!-- Header -->
<header class="bg-gradient-to-r from-indigo-700 to-purple-700 text-white py-4 shadow">
    <div class="max-w-7xl mx-auto px-4 flex justify-between items-center">
        <h1 class="text-2xl font-bold">EdgeDedupe</h1>
        <nav class="space-x-6 text-sm">
            <a href="UHome.jsp" class="hover:underline">Home</a>
            <a href="ULogin.jsp" class="hover:underline">Logout</a>
        </nav>
    </div>
</header>

<!-- Welcome Section -->
<section class="bg-white text-center py-10 shadow">
    <h2 class="text-3xl font-bold text-purple-600">Welcome, <span class="text-gray-800"><%= email %></span></h2>
    <p class="text-gray-600 mt-2">Manage your secure files.</p>
</section>

<!-- Main Content -->
<div class="flex flex-1">
    <!-- Sidebar Modules -->
    <aside class="w-64 bg-white border-r border-gray-200 p-6">
        <h3 class="text-lg font-semibold text-gray-700 mb-4">Modules</h3>
        <ul class="space-y-4">
            <li><a href="FileUpload.jsp" class="block px-3 py-2 rounded-lg bg-indigo-100 text-indigo-700 font-medium">File Upload</a></li>
            <li><a href="decrypt_requests.jsp" class="block px-3 py-2 rounded-lg hover:bg-indigo-50 text-gray-700 font-medium">Decrypt Requests</a></li>
        </ul>
    </aside>

    <!-- Upload Form -->
    <main class="flex-1 p-10">
        <div class="bg-white p-8 rounded-lg shadow-md max-w-2xl mx-auto">
            <h2 class="text-2xl font-bold text-gray-800 mb-6">Upload Your File</h2>
            <form action="FileUpload" method="post" enctype="multipart/form-data" class="space-y-6">
                <div>
                    <label for="file" class="block text-sm font-medium text-gray-700 mb-1">Choose File</label>
                    <input type="file" id="file" name="file" required class="w-full border rounded-lg px-4 py-2 focus:ring-2 focus:ring-indigo-400 focus:outline-none">
                </div>

                <div>
                    <label for="filename" class="block text-sm font-medium text-gray-700 mb-1">Custom Filename</label>
                    <input type="text" id="filename" name="filename" placeholder="Enter your filename" required class="w-full border rounded-lg px-4 py-2 focus:ring-2 focus:ring-indigo-400 focus:outline-none">
                </div>

                <div>
                    <label for="server" class="block text-sm font-medium text-gray-700 mb-1">Select Storage Server</label>
                    <select name="server" id="server" required class="w-full border rounded-lg px-4 py-2 bg-white focus:ring-2 focus:ring-indigo-400 focus:outline-none">
                        <option value="">Select Storage Server</option>
                        <option value="Server1">Storage Server 1</option>
                        <option value="Server2">Storage Server 2</option>
                        <option value="Server3">Storage Server 3</option>
                    </select>
                </div>

                <div class="text-center">
                    <button type="submit" class="px-6 py-3 bg-gradient-to-r from-indigo-600 to-purple-600 text-white font-semibold rounded-full shadow hover:shadow-lg transform hover:scale-105 transition-all duration-300">
                        Upload File
                    </button>
                </div>
            </form>
        </div>
    </main>
</div>

<!-- Footer -->
<footer class="bg-white text-center py-4 border-t text-sm text-gray-500">
    © 2025 EdgeDedupe. All rights reserved.
</footer>

</body>
</html>
