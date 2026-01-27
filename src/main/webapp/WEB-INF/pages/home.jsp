<%@ page isELIgnored="false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <title>Employee Report</title>
    <style>
       
        body {
            background-image: url('<c:url value="/images/bg1.png"/>');
            background-size: cover;
            background-repeat: no-repeat;
            background-attachment: fixed;
            background-position: center;
            font-family: Arial, sans-serif;
            text-align: center;
            margin-top: 80px;
        }

       
        h1 a {
            text-decoration: none;
            font-size: 2.5em;
            background: linear-gradient(90deg, red, orange, yellow, green, blue, indigo, violet);
            background-clip: text;
            -webkit-background-clip: text;
            color: transparent;
            animation: rainbow 3s linear infinite;
        }

        @keyframes rainbow {
            to {
                background-position: 100% center;
            }
        }

        
        .welcome {
            color: orange;
            font-size: 2em;
            margin-top: 50px;
        }

       
       .report-img {
    margin-top: 5px;    /* FIXED */
    text-align: center;
}

    </style>
</head>

<body>
   
    <h1><a href="emp_report">Get Employee Data</a></h1>

    
    <h1 class="welcome">Welcome to Our Website</h1>

   
    <div class="report-img">
        <img src="<c:url value='/images/report.png'/>" width="400" height="400" alt="Image not found">
    </div>
</body>
</html>
