<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>University Management System</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: #f0f2f5; }
        .header { background: linear-gradient(135deg, #1a237e, #283593); color: white; padding: 30px; text-align: center; }
        .header h1 { font-size: 28px; margin-bottom: 8px; }
        .header p { font-size: 14px; opacity: 0.85; }
        .container { max-width: 1000px; margin: 30px auto; padding: 0 20px; }
        .grid { display: grid; grid-template-columns: repeat(2, 1fr); gap: 20px; }
        .card { background: white; border-radius: 10px; padding: 30px; box-shadow: 0 2px 8px rgba(0,0,0,0.08); transition: transform 0.2s, box-shadow 0.2s; }
        .card:hover { transform: translateY(-4px); box-shadow: 0 8px 25px rgba(0,0,0,0.12); }
        .card h2 { color: #1a237e; font-size: 20px; margin-bottom: 10px; }
        .card p { color: #666; font-size: 14px; margin-bottom: 20px; line-height: 1.5; }
        .card a { display: inline-block; background: #1a237e; color: white; padding: 10px 24px; border-radius: 6px; text-decoration: none; font-size: 14px; }
        .card a:hover { background: #283593; }
        .icon { font-size: 36px; margin-bottom: 12px; display: block; }
        .footer { text-align: center; margin-top: 40px; padding: 20px; color: #999; font-size: 13px; }
    </style>
</head>
<body>

<div class="header">
    <h1>🏫 University Management System</h1>
    <p>Spring MVC — Distributed University Management System</p>
</div>

<div class="container">
    <div class="grid">

        <div class="card">
            <span class="icon">🏛️</span>
            <h2>Department Management</h2>
            <p>Create, view, update, and delete university departments.</p>
            <a href="${pageContext.request.contextPath}/departments">Manage Departments</a>
        </div>

        <div class="card">
            <span class="icon">🎓</span>
            <h2>Student Management</h2>
            <p>Register students, view records, update details, and manage enrollment.</p>
            <a href="${pageContext.request.contextPath}/students">Manage Students</a>
        </div>

        <div class="card">
            <span class="icon">👨‍🏫</span>
            <h2>Lecturer Management</h2>
            <p>Add lecturers, assign departments, and manage lecturer records.</p>
            <a href="${pageContext.request.contextPath}/lecturers">Manage Lecturers</a>
        </div>

        <div class="card">
            <span class="icon">📚</span>
            <h2>Course Management</h2>
            <p>Create courses, assign lecturers, set credits, and manage course details.</p>
            <a href="${pageContext.request.contextPath}/courses">Manage Courses</a>
        </div>

    </div>

    <div class="footer">
        <p>© 2026 University Management System — Built with Spring MVC</p>
    </div>
</div>

</body>
</html>
