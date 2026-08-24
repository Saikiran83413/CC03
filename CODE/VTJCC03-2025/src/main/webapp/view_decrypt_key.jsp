<%@ page import="com.Dbcon.Database" %>
<%@ page import="java.sql.*, java.io.*, javax.servlet.*, javax.servlet.http.*" %>
<%
    String requester = (String) session.getAttribute("cemailid");
    if (requester == null) {
        response.sendRedirect("CLogin.jsp");
        return;
    }

    Connection con = Database.getconnection();
    PreparedStatement ps = null;
    ResultSet rs = null;
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="ISO-8859-1">
  <title>View Decrypt Key | EdgeDedupe</title>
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
        <a href="SearchFile.jsp" class="block hover:bg-gray-200 py-2 px-4 rounded-md text-gray-700">Search File</a>
      </li>
      <li>
        <a href="view_decrypt_key.jsp" class="block bg-indigo-100 text-indigo-700 font-medium py-2 px-4 rounded-md">View Decrypt Key</a>
      </li>
    </ul>
  </aside>

  <!-- Main Content -->
  <main class="w-3/4 pl-6 bg-white p-6 rounded-lg shadow">
    <h2 class="text-2xl font-bold text-purple-700 mb-6">Approved Decryption Keys & File Downloads</h2>

    <div class="overflow-x-auto">
      <table class="min-w-full table-auto border border-gray-300 rounded-md bg-white">
        <thead class="bg-gray-100 text-gray-700 font-semibold">
          <tr>
            <th class="px-6 py-3 border-b">Filename</th>
            <th class="px-6 py-3 border-b">Decryption Key</th>
            <th class="px-6 py-3 border-b">Download</th>
          </tr>
        </thead>
        <tbody>
        <%
            try {
                ps = con.prepareStatement(
                    "SELECT dr.file_id, dr.decrypt_key, uf.filename FROM decrypt_requests dr " +
                    "JOIN uploaded_files uf ON dr.file_id = uf.id " +
                    "WHERE dr.requester_id = ? AND dr.status = 'approved'");
                ps.setString(1, requester);
                rs = ps.executeQuery();

                while (rs.next()) {
        %>
            <tr class="text-center hover:bg-gray-50">
              <td class="px-6 py-4 border-b text-gray-800 font-medium"><%= rs.getString("filename") %></td>
              <td class="px-6 py-4 border-b text-purple-600 font-mono break-words"><%= rs.getString("decrypt_key") %></td>
              <td class="px-6 py-4 border-b">
                <form method="get" action="DownloadFile">
                  <input type="hidden" name="fileId" value="<%= rs.getInt("file_id") %>">
                  <button type="submit"
                          class="bg-indigo-600 hover:bg-indigo-700 text-white px-4 py-2 rounded-md transition">
                    Download
                  </button>
                </form>
              </td>
            </tr>
        <%
                }
            } catch (Exception e) {
                out.println("<tr><td colspan='3' class='text-red-500 px-6 py-4'>Error: " + e.getMessage() + "</td></tr>");
                e.printStackTrace();
            } finally {
                if (rs != null) rs.close();
                if (ps != null) ps.close();
                if (con != null) con.close();
            }
        %>
        </tbody>
      </table>
    </div>
  </main>
</div>

<br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br>

<!-- Footer -->
<footer class="bg-gray-900 text-white py-6 text-center text-sm mt-16">
  Designed by Sandeep &copy; 2025. All rights reserved.
</footer>

</body>
</html>
