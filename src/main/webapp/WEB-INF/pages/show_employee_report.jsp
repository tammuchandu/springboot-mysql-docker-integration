<%@ page isELIgnored="false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <title>Employee Report</title>

    <!-- Bootstrap CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
          rel="stylesheet">

</head>
<body class="bg-light">

<div class="container mt-5">

    <h2 class="text-center mb-4">Employee Report</h2>

    <!-- Success Message -->
    <c:if test="${not empty resultMsg}">
        <div class="alert alert-success text-center">
            ${resultMsg}
        </div>
    </c:if>

    <!-- Add Employee Button -->
    <div class="mb-3 text-end">
        <a href="${pageContext.request.contextPath}/emp_add"
           class="btn btn-primary">
            + Add Employee
        </a>
    </div>

    <!-- Employee Table -->
    <div class="card shadow">
        <div class="card-body">

            <table class="table table-bordered table-striped text-center">
                <thead class="table-dark">
                <tr>
                    <th>Emp No</th>
                    <th>Name</th>
                    <th>Job</th>
                    <th>Salary</th>
                    <th>Dept No</th>
                    <th>Actions</th>
                </tr>
                </thead>

                <tbody>
                <c:forEach var="emp" items="${pageData.content}">
                    <tr>
                        <td>${emp.empno}</td>
                        <td>${emp.ename}</td>
                        <td>${emp.job}</td>
                        <td>${emp.sal}</td>
                        <td>${emp.deptno}</td>
                        <td>
                            <a href="${pageContext.request.contextPath}/emp_edit?no=${emp.empno}"
                               class="btn btn-sm btn-warning">Edit</a>

                            <a href="${pageContext.request.contextPath}/emp_delete?no=${emp.empno}"
                               class="btn btn-sm btn-danger"
                               onclick="return confirm('Are you sure?');">
                                Delete
                            </a>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>

        </div>
    </div>

    <!-- Pagination -->
    <nav class="mt-4">
        <ul class="pagination justify-content-center">

            <!-- Previous -->
            <c:if test="${!pageData.first}">
                <li class="page-item">
                    <a class="page-link"
                       href="?page=${pageData.number - 1}&size=${pageData.size}">
                        Previous
                    </a>
                </li>
            </c:if>

            <!-- Page Numbers -->
            <c:forEach begin="0" end="${pageData.totalPages - 1}" var="i">
                <li class="page-item ${i == pageData.number ? 'active' : ''}">
                    <a class="page-link"
                       href="?page=${i}&size=${pageData.size}">
                        ${i + 1}
                    </a>
                </li>
            </c:forEach>

            <!-- Next -->
            <c:if test="${!pageData.last}">
                <li class="page-item">
                    <a class="page-link"
                       href="?page=${pageData.number + 1}&size=${pageData.size}">
                        Next
                    </a>
                </li>
            </c:if>

        </ul>
    </nav>

</div>

</body>
</html>