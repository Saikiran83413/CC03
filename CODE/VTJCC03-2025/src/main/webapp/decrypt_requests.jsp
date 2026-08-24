<%@page import="com.Dbcon.Database"%>
<%@page import="java.sql.*"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%
    String ownerId = (String) session.getAttribute("uemailid");
    if (ownerId == null) {
        response.sendRedirect("ULogin.jsp");
        return;
    }

    Connection con = Database.getconnection();
    try {
        String action = request.getParameter("action");
        String requestId = request.getParameter("id");

        if ("approve".equals(action) && requestId != null) {
            PreparedStatement getReq = con.prepareStatement("SELECT file_id FROM decrypt_requests WHERE id=?");
            getReq.setString(1, requestId);
            ResultSet rs1 = getReq.executeQuery();
            if (rs1.next()) {
                int fileId = rs1.getInt("file_id");

                PreparedStatement getKey = con.prepareStatement("SELECT private_key FROM uploaded_files WHERE id=? AND userid=?");
                getKey.setInt(1, fileId);
                getKey.setString(2, ownerId);
                ResultSet rsKey = getKey.executeQuery();
                if (rsKey.next()) {
                    String privateKey = rsKey.getString("private_key");

                    PreparedStatement update = con.prepareStatement("UPDATE decrypt_requests SET status='approved', decrypt_key=? WHERE id=?");
                    update.setString(1, privateKey);
                    update.setString(2, requestId);
                    update.executeUpdate();
                }
            }
        } else if ("reject".equals(action) && requestId != null) {
            PreparedStatement update = con.prepareStatement("UPDATE decrypt_requests SET status='rejected' WHERE id=?"); 
            update.setString(1, requestId);
            update.executeUpdate();
        }

        PreparedStatement ps = con.prepareStatement("SELECT dr.id, dr.file_id, dr.requester_id, dr.request_time, uf.filename FROM decrypt_requests dr JOIN uploaded_files uf ON dr.file_id = uf.id WHERE dr.owner_id = ? AND dr.status = 'pending'");
        ps.setString(1, ownerId);
        ResultSet rs = ps.executeQuery();
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <title>Decrypt Requests</title>
    <link href="https://cdn.jsdelivr.net/npm/tailwindcss@2.2.19/dist/tailwind.min.css" rel="stylesheet">
</head>
<body class="bg-gray-100">

<!-- Header -->
<header class="bg-gradient-to-r from-indigo-600 to-purple-600 text-white shadow-md p-4 flex justify-between items-center">
    <h1 class="text-2xl font-bold">EdgeDedupe</h1>
    <nav>
        <a href="UHome.jsp" class="mr-6 hover:underline">Home</a>
        <a href="ULogin.jsp" class="hover:underline">Logout</a>
    </nav>
</header>

<div class="flex min-h-screen">
    <!-- Sidebar -->
    <aside class="w-64 bg-white shadow-lg p-6">
        <h2 class="text-xl font-semibold mb-4">Modules</h2>
        <ul class="space-y-2">
            <li>
                <a href="FileUpload.jsp" class="block px-4 py-2 rounded-lg text-purple-700 hover:bg-purple-100 transition">File Upload</a>
            </li>
            <li>
                <a href="decrypt_requests.jsp" class="block px-4 py-2 bg-purple-100 text-purple-900 font-medium rounded-lg">Decrypt Requests</a>
            </li>
        </ul>
    </aside>

    <!-- Main Content -->
    <main class="flex-1 p-10">
        <h2 class="text-3xl font-bold text-purple-700 mb-6">Pending Decrypt Requests</h2>
        <div class="overflow-x-auto">
            <table class="min-w-full bg-white border border-gray-300 rounded-lg">
                <thead class="bg-purple-100 text-purple-900">
                    <tr>
                        <th class="py-2 px-4 border-b">File ID</th>
                        <th class="py-2 px-4 border-b">Filename</th>
                        <th class="py-2 px-4 border-b">Requester</th>
                        <th class="py-2 px-4 border-b">Request Time</th>
                        <th class="py-2 px-4 border-b">Action</th>
                    </tr>
                </thead>
                <tbody>
                <% while (rs.next()) { %>
                    <tr class="text-center">
                        <td class="py-2 px-4 border-b"><%= rs.getInt("file_id") %></td>
                        <td class="py-2 px-4 border-b"><%= rs.getString("filename") %></td>
                        <td class="py-2 px-4 border-b"><%= rs.getString("requester_id") %></td>
                        <td class="py-2 px-4 border-b"><%= rs.getString("request_time") %></td>
                        <td class="py-2 px-4 border-b">
                            <form method="post" class="flex justify-center gap-2">
                                <input type="hidden" name="id" value="<%= rs.getInt("id") %>">
                                <button type="submit" name="action" value="approve" class="bg-green-500 text-white px-3 py-1 rounded hover:bg-green-600">Approve</button>
                                <button type="submit" name="action" value="reject" class="bg-red-500 text-white px-3 py-1 rounded hover:bg-red-600">Reject</button>
                            </form>
                        </td>
                    </tr>
                <% } %>
                </tbody>
            </table>
        </div>
    </main>
</div>

<!-- Footer -->
<footer class="bg-white border-t mt-10 p-4 text-center text-sm text-gray-600">
    &copy; 2025 EdgeDedupe. All rights reserved.
</footer>

</body>
</html>
<%
    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
        e.printStackTrace();
    } finally {
        if (con != null) con.close();
    }
%>
