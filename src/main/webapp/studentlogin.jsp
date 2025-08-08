<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<html>
<head>
    <title>Student Login</title>
</head>
<body>
  <%@include file="mainnavbar.jsp" %>
 
    <h3 style="text-align: center;"><u>Student Login</u></h3>

    <div class="form-container">
        <div align = "center" color = "red">
            <c:out value="${message}"></c:out><br>
        </div>
        <form method="post" action="checkstdlogin">
            <table>
                <tr>
                    <td><label for="semail">Enter Email ID</label></td>
                    <td><input type="email" id="semail" name="semail" required/></td>
                </tr>
                 <tr>
                    <td><label for="spwd">Enter Password</label></td>
                    <td><input type="password" id="spwd" name="spwd" required/></td>
                </tr>
                <tr>
                <tr>
                    <td colspan="2" class="button-container">
                        <input type="submit" value="Login"/>
                        <input type="reset" value="Clear"/>
                    </td>
                </tr>
            </table>
        </form>
    </div>
</body>
</html>