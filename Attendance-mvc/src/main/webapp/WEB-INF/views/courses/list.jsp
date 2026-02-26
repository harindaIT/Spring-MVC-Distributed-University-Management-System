<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <!DOCTYPE html>
        <html>

        <head>
            <title>Courses — University Management</title>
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
                    max-width: 1000px;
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

                .credits {
                    background: #e3f2fd;
                    color: #1565c0;
                    padding: 4px 10px;
                    border-radius: 12px;
                    font-size: 12px;
                    font-weight: 600;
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
                <h1>📚 Course Management</h1>
                <a href="${pageContext.request.contextPath}/">← Back to Home</a>
            </div>

            <div class="container">
                <a href="${pageContext.request.contextPath}/courses/new" class="btn btn-primary">+ Add New Course</a>

                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Course Code</th>
                            <th>Course Name</th>
                            <th>Credits</th>
                            <th>Lecturer</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="c" items="${courses}">
                            <tr>
                                <td>${c.id}</td>
                                <td><strong>${c.courseCode}</strong></td>
                                <td>${c.courseName}</td>
                                <td><span class="credits">${c.credits}</span></td>
                                <td>${c.lecturerName}</td>
                                <td class="actions">
                                    <a href="${pageContext.request.contextPath}/courses/edit/${c.id}"
                                        class="edit">Edit</a>
                                    <a href="${pageContext.request.contextPath}/courses/delete/${c.id}" class="delete"
                                        onclick="return confirm('Delete this course?')">Delete</a>
                                </td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty courses}">
                            <tr>
                                <td colspan="6" class="empty">No courses found. Add one to get started!</td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>
            </div>

        </body>

        </html>