<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <!DOCTYPE html>
        <html>

        <head>
            <title>Departments — University Management</title>
            <style>
                * {
                    margin: 0;
                    padding: 0;
                    box-sizing: border-box;
                }

                body {
                    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                    background: #f0f2f5;
                }

                .header {
                    background: linear-gradient(135deg, #1a237e, #283593);
                    color: white;
                    padding: 20px 30px;
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                }

                .header h1 {
                    font-size: 22px;
                }

                .header a {
                    color: white;
                    text-decoration: none;
                    background: rgba(255, 255, 255, 0.15);
                    padding: 8px 16px;
                    border-radius: 6px;
                    font-size: 13px;
                }

                .container {
                    max-width: 900px;
                    margin: 30px auto;
                    padding: 0 20px;
                }

                .btn {
                    display: inline-block;
                    padding: 10px 20px;
                    border-radius: 6px;
                    text-decoration: none;
                    font-size: 14px;
                    margin-bottom: 20px;
                }

                .btn-primary {
                    background: #1a237e;
                    color: white;
                }

                .btn-primary:hover {
                    background: #283593;
                }

                table {
                    width: 100%;
                    background: white;
                    border-radius: 10px;
                    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
                    border-collapse: collapse;
                    overflow: hidden;
                }

                th {
                    background: #e8eaf6;
                    color: #1a237e;
                    padding: 14px 16px;
                    text-align: left;
                    font-size: 14px;
                }

                td {
                    padding: 12px 16px;
                    border-top: 1px solid #eee;
                    font-size: 14px;
                    color: #333;
                }

                tr:hover {
                    background: #f5f5f5;
                }

                .actions a {
                    margin-right: 10px;
                    text-decoration: none;
                    font-size: 13px;
                    padding: 5px 12px;
                    border-radius: 4px;
                }

                .edit {
                    background: #42a5f5;
                    color: white;
                }

                .delete {
                    background: #ef5350;
                    color: white;
                }

                .empty {
                    text-align: center;
                    padding: 40px;
                    color: #999;
                }
            </style>
        </head>

        <body>

            <div class="header">
                <h1>🏛️ Department Management</h1>
                <a href="${pageContext.request.contextPath}/">← Back to Home</a>
            </div>

            <div class="container">
                <a href="${pageContext.request.contextPath}/departments/new" class="btn btn-primary">+ Add New
                    Department</a>

                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Department Name</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="dept" items="${departments}">
                            <tr>
                                <td>${dept.id}</td>
                                <td>${dept.departmentName}</td>
                                <td class="actions">
                                    <a href="${pageContext.request.contextPath}/departments/edit/${dept.id}"
                                        class="edit">Edit</a>
                                    <a href="${pageContext.request.contextPath}/departments/delete/${dept.id}"
                                        class="delete"
                                        onclick="return confirm('Are you sure you want to delete this department?')">Delete</a>
                                </td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty departments}">
                            <tr>
                                <td colspan="3" class="empty">No departments found. Add one to get started!</td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>
            </div>

        </body>

        </html>