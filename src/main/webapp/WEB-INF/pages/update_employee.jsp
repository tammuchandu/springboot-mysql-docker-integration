<%@ page isELIgnored="false" %>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="frm" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Employee</title>

<style>
    body {
        font-family: Arial, sans-serif;
        background-image: url('<c:url value="/images/bg13.png"/>');
        background-size: cover;
        background-position: center;
        background-attachment: fixed;
        margin: 0;
        padding: 0;
    }

    .form-box {
        width: 450px;
        margin: 80px auto;
        background: rgba(255, 255, 255, 0.92);
        color: #333;
        padding: 25px;
        border-radius: 12px;
        box-shadow: 0 0 12px rgba(0, 0, 0, 0.4);
        backdrop-filter: blur(3px);
    }

    h1 {
        text-align: center;
        color: #222;
        margin-bottom: 15px;
    }

    table {
        width: 100%;
    }

    td {
        padding: 8px;
        font-weight: bold;
    }

    input[type="text"], 
    input[type="number"] {
        width: 100%;
        padding: 7px;
        border: 1px solid #aaa;
        border-radius: 5px;
        font-size: 14px;
    }

    .error {
        color: red;
        font-size: 0.85em;
        font-weight: normal;
    }

    .buttons {
        text-align: center;
        margin-top: 15px;
    }

    input[type="submit"], 
input[type="button"] {
    padding: 10px 18px;
    border: 2px solid #007bff;
    border-radius: 6px;
    font-size: 15px;
    cursor: pointer;
    margin: 0 6px;
    transition: 0.3s;
    background-color: white;
    color: #007bff !important;     /* TEXT BLUE */
    font-weight: bold;
}

input[type="submit"]:hover,
input[type="button"]:hover {
    background-color: #007bff;
    color: white !important;       /* TEXT TURNS WHITE ON HOVER */
}


   .msg {
    text-align: center;
    font-size: 1.1em;
    font-weight: bold;
    color: yellow;
    text-shadow: 0 0 8px black;
}

</style>
</head>
<body>

<div class="form-box">
    <h1>Update Employee</h1>

    <c:if test="${not empty resultMsg}">
        <div class="msg">${resultMsg}</div>
    </c:if>

    <frm:form modelAttribute="emp" action="emp_update" method="post">
        <table>
            <tr>
                <td>Employee No:</td>
                <td><frm:input path="empno" readonly="true"/></td>
            </tr>

            <tr>
                <td>Employee Name:</td>
                <td>
                    <frm:input path="ename"/>
                    <frm:errors path="ename" cssClass="error"/>
                </td>
            </tr>

            <tr>
                <td>Job:</td>
                <td>
                    <frm:input path="job"/>
                    <frm:errors path="job" cssClass="error"/>
                </td>
            </tr>

            <tr>
                <td>Salary:</td>
                <td>
                    <frm:input path="sal"/>
                    <frm:errors path="sal" cssClass="error"/>
                </td>
            </tr>

            <tr>
                <td>Dept No:</td>
                <td>
                    <frm:input path="deptno"/>
                    <frm:errors path="deptno" cssClass="error"/>
                </td>
            </tr>
        </table>

        <div class="buttons">
            <input type="submit" value="Update Employee">
            <input type="button" value="Cancel" onclick="window.location.href='emp_report';">

        </div>
    </frm:form>
</div>

</body>
</html>
