<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <!DOCTYPE html>
        <html>

        <head>
            <title>Course Form — University Management</title>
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
                    max-width: 600px;
                    margin: 30px auto;
                    padding: 0 20px;
                }

                .form-card {
                    background: white;
                    border-radius: 10px;
                    padding: 30px;
                    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
                }

                .form-group {
                    margin-bottom: 18px;
                }

                label {
                    display: block;
                    margin-bottom: 6px;
                    font-weight: 600;
                    color: #333;
                    font-size: 14px;
                }

                input[type="text"],
                input[type="number"],
                select {
                    width: 100%;
                    padding: 10px 14px;
                    border: 1px solid #ddd;
                    border-radius: 6px;
                    font-size: 14px;
                }

                input:focus,
                select:focus {
                    outline: none;
                    border-color: #1a237e;
                    box-shadow: 0 0 0 2px rgba(26, 35, 126, 0.1);
                }

                .btn {
                    padding: 12px 24px;
                    border: none;
                    border-radius: 6px;
                    font-size: 14px;
                    cursor: pointer;
                }

                .btn-primary {
                    background: #1a237e;
                    color: white;
                }

                .btn-primary:hover {
                    background: #283593;
                }

                .btn-secondary {
                    background: #e0e0e0;
                    color: #333;
                    text-decoration: none;
                    display: inline-block;
                    padding: 12px 24px;
                    border-radius: 6px;
                    font-size: 14px;
                    margin-left: 10px;
                }

                .row {
                    display: grid;
                    grid-template-columns: 1fr 1fr;
                    gap: 16px;
                }
            </style>
        </head>

        <body>

            <div class="header">
                <h1>${course.id != null ? 'Edit' : 'Add New'} Course</h1>
                <a href="${pageContext.request.contextPath}/courses">← Back to List</a>
            </div>

            <div class="container">
                <div class="form-card">
                    <form action="${pageContext.request.contextPath}/courses/${course.id != null ? 'update' : 'save'}"
                        method="post">

                        <c:if test="${course.id != null}">
                            <input type="hidden" name="id" value="${course.id}" />
                        </c:if>

                        <div class="row">
                            <div class="form-group">
                                <label for="courseCode">Course Code</label>
                                <input type="text" id="courseCode" name="courseCode" value="${course.courseCode}"
                                    required placeholder="e.g. CS101" />
                            </div>

                            <div class="form-group">
                                <label for="credits">Credits</label>
                                <input type="number" id="credits" name="credits"
                                    value="${course.credits != null ? course.credits : 3}" min="1" max="20" />
                            </div>
                        </div>

                        <div class="form-group">
                            <label for="courseName">Course Name</label>
                            <input type="text" id="courseName" name="courseName" value="${course.courseName}"
                                required />
                        </div>

                        <div class="form-group">
                            <label for="lecturerId">Assign Lecturer</label>
                            <select id="lecturerId" name="lecturerId">
                                <option value="">-- Select Lecturer --</option>
                                <c:forEach var="l" items="${lecturers}">
                                    <option value="${l.id}" ${course.lecturerId==l.id ? 'selected' : '' }>${l.fullName}
                                    </option>
                                </c:forEach>
                            </select>
                        </div>

                        <button type="submit" class="btn btn-primary">${course.id != null ? 'Update' : 'Save'}
                            Course</button>
                        <a href="${pageContext.request.contextPath}/courses" class="btn-secondary">Cancel</a>
                    </form>
                </div>
            </div>

        </body>

        </html>