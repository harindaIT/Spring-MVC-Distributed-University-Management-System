<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <!DOCTYPE html>
        <html>

        <head>
            <title>Students — University Management</title>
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
                    max-width: 1100px;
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
                    font-size: 13px;
                }

                td {
                    padding: 12px 16px;
                    border-top: 1px solid #eee;
                    font-size: 13px;
                    color: #333;
                }

                tr:hover {
                    background: #f5f5f5;
                }

                .actions a {
                    margin-right: 8px;
                    text-decoration: none;
                    font-size: 12px;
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

                .status {
                    padding: 4px 10px;
                    border-radius: 12px;
                    font-size: 11px;
                    font-weight: 600;
                }

                .status-active {
                    background: #e8f5e9;
                    color: #2e7d32;
                }

                .status-inactive {
                    background: #fce4ec;
                    color: #c62828;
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
                <h1>🎓 Student Management</h1>
                <a href="${pageContext.request.contextPath}/">← Back to Home</a>
            </div>

            <div class="container">
                <a href="${pageContext.request.contextPath}/students/new" class="btn btn-primary">+ Add New Student</a>

                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Reg. Number</th>
                            <th>Full Name</th>
                            <th>Email</th>
                            <th>Department</th>
                            <th>Year</th>
                            <th>Status</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="s" items="${students}">
                            <tr>
                                <td>${s.id}</td>
                                <td>${s.registrationNumber}</td>
                                <td>${s.fullName}</td>
                                <td>${s.email}</td>
                                <td>${s.departmentName}</td>
                                <td>${s.academicYear}</td>
                                <td>
                                    <span
                                        class="status ${s.status == 'ACTIVE' ? 'status-active' : 'status-inactive'}">${s.status}</span>
                                </td>
                                <td class="actions">
                                    <a href="${pageContext.request.contextPath}/students/edit/${s.id}"
                                        class="edit">Edit</a>
                                    <a href="${pageContext.request.contextPath}/students/delete/${s.id}" class="delete"
                                        onclick="return confirm('Delete this student?')">Delete</a>
                                </td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty students}">
                            <tr>
                                <td colspan="8" class="empty">No students found. Add one to get started!</td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>
            </div>

        </body>

        </html>