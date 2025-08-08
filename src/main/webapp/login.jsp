<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<html>
<head>
    <title>Login Here</title>
</head>
<body>
  <%@include file="mainnavbar.jsp" %>
 
    <h3 style="text-align: center;"><u>Login</u></h3>

    <div class="form-container">
        <div align = "center" color = "red">
            <c:out value="${message}"></c:out><br>
        </div>
        <form method="post" action="checklogin">
            <table>
                <tr>
                    <td><label for="semail">Enter Email ID</label></td>
                    <td><input type="text" id="semail" name="email" required/></td>
                </tr>
                 <tr>
                    <td><label for="spwd">Enter Password</label></td>
                    <td><input type="password" id="spwd" name="pwd" required/></td>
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