<%@ page import="java.util.*, java.sql.*" %>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%
    String emailid = (String) session.getAttribute("cemailid");
    if (emailid == null) {
        response.sendRedirect("CLogin.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="ISO-8859-1">
    <title>Search File | EdgeDedupe</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Poppins', sans-serif;
        }
    </style>
</head>
<body class="bg-gray-100">

<!-- Header -->
<header class="bg-gradient-to-r from-indigo-700 to-purple-700 text-white py-6 shadow-md">
    <div class="max-w-7xl mx-auto px-4 flex justify-between items-center">
        <h1 class="text-3xl font-bold">EdgeDedupe</h1>
        <nav class="space-x-6 text-lg font-medium">
            <a href="CHome.jsp" class="hover:underline">Home</a>
            <a href="CLogin.jsp" class="hover:underline">Logout</a>
        </nav>
    </div>
</header>

<!-- Main Layout -->
<div class="flex max-w-7xl mx-auto mt-10 px-4">

    <!-- Sidebar -->
    <aside class="w-1/4 pr-6 border-r border-gray-300">
        <h2 class="text-xl font-semibold mb-4">Modules</h2>
        <ul class="space-y-2 text-lg">
            <li>
                <a href="SearchFile.jsp" class="block bg-indigo-100 text-indigo-700 font-medium py-2 px-4 rounded-md">Search File</a>
            </li>
            <li>
                <a href="view_decrypt_key.jsp" class="block hover:bg-gray-200 py-2 px-4 rounded-md text-gray-700">View Decrypt Key</a>
            </li>
        </ul>
    </aside>

    <!-- Main Content -->
    <main class="w-3/4 pl-6 bg-white p-6 rounded-lg shadow">
        <h2 class="text-2xl font-bold text-purple-700 mb-6">Search Encrypted Files</h2>

        <!-- Search Form -->
        <form action="FileSearch" method="get" class="space-y-6">
            <label for="search" class="block font-medium text-gray-800">Enter Keyword</label>
            <input type="text" id="search" name="search" required
                   class="w-full px-4 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-purple-500">
            <input type="submit" value="Search"
                   class="bg-purple-600 hover:bg-purple-700 text-white px-6 py-2 rounded-md transition">
        </form>

        <%
            Boolean fileFound = (Boolean) request.getAttribute("fileFound");
            if (fileFound != null && fileFound) {
                String filename = (String) request.getAttribute("filename");
                String publicKey = (String) request.getAttribute("publicKey");
                int fileId = (Integer) request.getAttribute("fileId");
        %>

        <!-- File Found -->
        <hr class="my-10 border-t">
        <div class="bg-gray-50 p-6 rounded-md shadow-inner">
            <h3 class="text-xl font-semibold mb-4 text-gray-700">File Found: <span class="text-purple-700"><%= filename %></span></h3>
            <form method="post" class="space-y-4">
                <input type="hidden" name="fileId" value="<%= fileId %>">

                <div>
                    <label class="block font-medium mb-1">Public Key (Read-Only):</label>
                    <textarea readonly cols="80" rows="5" class="w-full p-3 border border-gray-300 rounded-md bg-gray-100"><%= publicKey %></textarea>
                </div>

                <div>
                    <label class="block font-medium mb-1">Enter Public Key to View Details:</label>
                    <textarea name="enteredKey" cols="80" rows="5" required
                              class="w-full p-3 border border-gray-300 rounded-md"></textarea>
                </div>

                <input type="submit" value="Verify Key"
                       class="bg-indigo-600 hover:bg-indigo-700 text-white px-6 py-2 rounded-md transition">
            </form>

            <%
                if ("POST".equalsIgnoreCase(request.getMethod())) {
                    String enteredKey = request.getParameter("enteredKey");
                    if (enteredKey != null && enteredKey.trim().equals(request.getAttribute("publicKey").toString().trim())) {
                        String ownerId = request.getAttribute("ownerId").toString();
                        String encryptedData = request.getAttribute("encryptedData").toString();
                        String fileHash = request.getAttribute("fileHash").toString();
                        String storage = request.getAttribute("storageserver").toString();
            %>

            <!-- Match Found -->
            <div class="mt-8 p-6 bg-green-50 border border-green-200 rounded-md">
                <h4 class="text-lg font-semibold text-green-700 mb-2"> Public Key Verified!</h4>
                <p><strong>Owner ID:</strong> <%= ownerId %></p>
                <p class="mt-2"><strong>Encrypted Data:</strong></p>
                <textarea readonly rows="6" cols="100" class="w-full p-3 border rounded-md bg-gray-100"><%= encryptedData %></textarea>
                <p class="mt-2"><strong>File Hash:</strong> <%= fileHash %></p>
                <p><strong>Storage Server:</strong> <%= storage %></p>

                <form action="RequestDecrypt" method="post" class="mt-4">
                    <input type="hidden" name="fileId" value="<%= fileId %>">
                    <input type="hidden" name="ownerId" value="<%= ownerId %>">
                    <button type="submit"
                            class="bg-purple-600 hover:bg-purple-700 text-white px-6 py-2 rounded-md">Request Decryption</button>
                </form>
            </div>

            <%
                    } else {
            %>
            <p class="mt-4 text-red-600 font-semibold"> Public key does not match.</p>
            <%
                    }
                }
            %>
        </div>
        <% } %>
    </main>
</div>

<!-- Footer -->
<footer class="bg-gray-900 text-white py-6 text-center text-sm mt-16">
    Designed by Sandeep &copy; 2025. All rights reserved.
</footer>

</body>
</html>
