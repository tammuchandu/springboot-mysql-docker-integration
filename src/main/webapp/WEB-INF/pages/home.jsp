<%@ page isELIgnored="false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <title>Employee Management System</title>

    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        body {
            background: url('<c:url value="/images/bg14.png"/>')
                        no-repeat center center fixed;
            background-size: cover;
        }

        .overlay {
            background-color: rgba(0, 0, 0, 0.6);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .home-card {
            background: rgba(255, 255, 255, 0.95);
            padding: 50px;
            border-radius: 15px;
            text-align: center;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.3);
        }

        .home-card h1 {
            font-weight: 700;
        }

        .btn-custom {
            padding: 12px 30px;
            font-size: 18px;
            border-radius: 30px;
        }
    </style>
</head>

<body>

<div class="overlay">
    <div class="home-card">

        <h1 class="mb-3 text-primary">
            Employee Management System
        </h1>

        <p class="lead text-muted mb-4">
            Manage employee records efficiently and professionally
        </p>

        <a href="${pageContext.request.contextPath}/emp_report"
           class="btn btn-success btn-custom">
            View Employees
        </a>

        <a href="${pageContext.request.contextPath}/emp_add"
           class="btn btn-outline-primary btn-custom ms-3">
            Add Employee
        </a>

    </div>
</div>

</body>
</html>