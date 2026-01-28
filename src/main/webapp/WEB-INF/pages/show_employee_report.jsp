<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page isELIgnored="false" %>
<style>
    body {
        background-image: url('<c:url value="/images/bg12.png"/>');
        background-size: cover;      /* Full-screen background */
        background-repeat: no-repeat;
        background-attachment: fixed; /* Background stays while scrolling */
        background-position: center;
        font-family: Arial, sans-serif;
    }

    table {
        background: rgba(255, 255, 255, 0.85); /* Transparent white background */
    }
</style>

<c:choose>
    <c:when test="${!empty pageData.content}">
        <h1 style="color:red; text-align:center;">Employees Report</h1>
        <h2 style="color:orange; text-align:center;">${resultMsg}</h2>

        <table border="1" align="center" bgcolor="cyan" cellpadding="8" cellspacing="0">
            <tr style="color:red; text-align:center;">
                <th>Emp No</th>
                <th>Emp Name</th>
                <th>Job</th>
                <th>Salary</th>
                <th>Dept No</th>
                <th>Operations</th>
            </tr>

            <c:forEach var="emp" items="${pageData.content}">
                <tr style="color:blue; text-align:center;">
                    <td>${emp.empno}</td>
                    <td>${emp.ename}</td>
                    <td>${emp.job}</td>
                    <td>${emp.sal}</td>
                    <td>${emp.deptno}</td>
                    <td>
                        <a href="<c:url value='emp_edit?no=${emp.empno}'/>">
                            <img src="<c:url value='/images/edit1.png'/>" width="30" height="30" alt="Edit"> Edit
                        </a>

                        &nbsp;&nbsp;

                        <a href="<c:url value='emp_delete?no=${emp.empno}'/>"
                           onclick="return confirm('Are you sure you want to delete this employee?');">
                            <img src="<c:url value='/images/delete1.png'/>" width="30" height="30" alt="Delete"> Delete
                        </a>
                    </td>
                </tr>
            </c:forEach>
        </table>

        <br>
        <center>
            <c:if test="${!pageData.first}">
                <a href="?page=${pageData.number - 1}">Previous</a>
            </c:if>

            <c:forEach begin="0" end="${pageData.totalPages - 1}" var="i">
                <c:choose>
                    <c:when test="${i == pageData.number}">
                        <b>[${i + 1}]</b>
                    </c:when>
                    <c:otherwise>
                        <a href="?page=${i}">${i + 1}</a>
                    </c:otherwise>
                </c:choose>
            </c:forEach>

            <c:if test="${!pageData.last}">
                <a href="?page=${pageData.number + 1}">Next</a>
            </c:if>
        </center>
    </c:when>

    <c:otherwise>
        <h2 style="color:red; text-align:center;">No Employees Found</h2>
    </c:otherwise>
</c:choose>

<br><br>

<center>
    <a href="emp_add">
        <img src="<c:url value='/images/add1.png'/>" width="40px" height="50px" alt="Add Employee"> Add Employee
    </a>
    &nbsp;&nbsp;&nbsp;
    <a href="./">
        <img src="<c:url value='/images/home1.png'/>" width="40px" height="50px" alt="Home"> Home
    </a>
</center>
