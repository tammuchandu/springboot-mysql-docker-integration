<%@ page isELIgnored="false" %>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <title>Update Employee</title>

    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        body {
            background: url('<c:url value="/images/bg13.png"/>')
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

        .form-card {
            background: #ffffff;
            padding: 40px;
            border-radius: 15px;
            width: 500px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.3);
        }

        .error {
            color: red;
            font-size: 14px;
        }
    </style>
</head>

<body>

<div class="overlay">
    <div class="form-card">

        <h3 class="text-center mb-4 text-warning">
            Update Employee Details
        </h3>

        <form:form modelAttribute="emp"
                   method="post"
                   action="${pageContext.request.contextPath}/emp_update">

            <div class="mb-3">
                <label class="form-label">Employee No</label>
                <form:input path="empno"
                            cssClass="form-control"
                            readonly="true"/>
            </div>

            <div class="mb-3">
                <label class="form-label">Name</label>
                <form:input path="ename" cssClass="form-control"/>
                <form:errors path="ename" cssClass="error"/>
            </div>

            <div class="mb-3">
                <label class="form-label">Job</label>
                <form:input path="job" cssClass="form-control"/>
                <form:errors path="job" cssClass="error"/>
            </div>

            <div class="mb-3">
                <label class="form-label">Salary</label>
                <form:input path="sal" cssClass="form-control"/>
                <form:errors path="sal" cssClass="error"/>
            </div>

            <div class="mb-4">
                <label class="form-label">Department No</label>
                <form:input path="deptno" cssClass="form-control"/>
                <form:errors path="deptno" cssClass="error"/>
            </div>

            <div class="d-flex justify-content-between">

                <!-- Cancel Button -->
                <a href="${pageContext.request.contextPath}/emp_report"
                   class="btn btn-secondary">
                    Cancel
                </a>

                <!-- Update Button -->
                <input type="submit"
                       value="Update"
                       class="btn btn-warning">

            </div>

        </form:form>

    </div>
</div>

</body>
</html>