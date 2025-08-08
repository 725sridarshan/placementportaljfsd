<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<html>
<head>
    <title>Placement Officer Login</title>
    <link rel="stylesheet" href="path/to/your/stylesheet.css">
</head>
<body>
    <%@include file="mainnavbar.jsp" %>
 
    <h3 style="text-align: center;"><u>Placement Officer Login</u></h3>
    <div class="form-container">
        <form method="post" action="checkpologin">
            <table>
                <tr>
                    <td><label for="poemail">Enter Email ID</label></td>
                    <td><input type="email" id="poemail" name="poemail" required/></td>
                </tr>
                <tr>
                    <td><label for="popwd">Enter Password</label></td>
                    <td><input type="password" id="popwd" name="popwd" required/></td>
                </tr>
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
