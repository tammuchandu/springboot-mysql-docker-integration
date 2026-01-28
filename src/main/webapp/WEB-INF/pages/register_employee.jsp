<%@ page isELIgnored="false" %>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Register Employee</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background: url('<c:url value="/images/bg12.png"/>') no-repeat center center fixed;
            background-size: cover;
            font-family: 'Segoe UI', sans-serif;
            color: #333;
            min-height: 200vh;
        }

        .card {
            background: rgba(255, 255, 255, 0.9);
            border-radius: 15px;
            box-shadow: 0px 5px 20px rgba(0,0,0,0.3);
            margin-top: 20px;
        }

        /* Form container: slightly left-shifted */
        .right-block {
            width: 450px;
            margin-left: auto; 
            margin-right: 80px; /* decreased from 120px to shift left */
        }

        /* Titles slightly left of the form */
        .main-title {
            color: #fff;
            font-size: 32px;
            font-weight: bold;
            text-align: right;
            margin-right: 160px; /* a bit less than form's margin-right */
            text-shadow: 1px 1px 2px black;
        }

        .sub-title {
            color: #fff;
            font-size: 22px;
            text-align: right;
            margin-right: 150px; /* a bit less than form's margin-right */
            margin-top: -5px;
            margin-bottom: 15px;
            text-shadow: 1px 1px 2px black;
        }

        @media (max-width: 576px) {
            .right-block {
                width: 100%;
                margin-right: 0;
            }
            .main-title, .sub-title {
                text-align: center;
                margin-right: 0;
            }
        }
    </style>
</head>

<body>

    <h1 class="main-title">Employee Portal</h1>
    <h2 class="sub-title">Employee Registration Form</h2>

    <div class="right-block">
        <div class="card p-4">
            <div class="card-body">

                <form:form modelAttribute="emp" method="post" action="emp_add">

                    <div class="mb-3">
                        <label class="form-label">Employee Name</label>
                        <form:input path="ename" class="form-control" placeholder="Enter employee name"/>
                        <form:errors path="ename" cssClass="error"/>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Job Title</label>
                        <form:input path="job" class="form-control" placeholder="Enter job title"/>
                        <form:errors path="job" cssClass="error"/>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Salary</label>
                        <form:input path="sal" class="form-control" placeholder="Enter salary"/>
                        <form:errors path="sal" cssClass="error"/>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Department Number</label>
                        <form:input path="deptno" class="form-control" placeholder="Enter department number"/>
                        <form:errors path="deptno" cssClass="error"/>
                    </div>

                    <div class="text-center">
                        <button type="submit" class="btn btn-success btn-lg">Register</button>
                        <a href="emp_report" class="btn btn-secondary btn-lg ms-2">Back</a>
                    </div>

                </form:form>

                <c:if test="${not empty resultMsg}">
                    <div class="alert alert-success mt-3 text-center">
                        ${resultMsg}
                    </div>
                </c:if>

            </div>
        </div>
    </div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
