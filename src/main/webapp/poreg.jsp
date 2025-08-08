<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<html>
<head>
    <title>Placement Officer Registration</title>
</head>
<body>
    <%@include file="adminnavbar.jsp" %>
    <h3 style="text-align: center;">Placement Officer Registration</h3>
    <div class="form-container">
        <form method="post" action="insertpo">
            <table>
                <tr>
                    <td><label for="poname">Enter Name</label></td>
                    <td><input type="text" id="poname" name="poname" required/></td>
                </tr>
                <tr>
                    <td><label for="poemail">Enter Email ID</label></td>
                    <td><input type="email" id="poemail" name="poemail" required/></td>
                </tr>
                <tr>
                    <td><label for="popwd">Enter Password</label></td>
                    <td><input type="password" id="popwd" name="popwd" required/></td>
                </tr>
                <tr>
                    <td><label for="pophone">Enter Phone</label></td>
                    <td><input type="text" id="pophone" name="pophone" required/></td>
                </tr>
                <tr>
                    <td><label for="podepartment">Enter Department</label></td>
                    <td><input type="text" id="podepartment" name="podepartment" required/></td>
                </tr>
                <tr>
                    <td colspan="2" class="button-container">
                        <input type="submit" value="Register"/>
                        <input type="reset" value="Clear"/>
                    </td>
                </tr>
            </table>
        </form>
    </div>
</body>
</html>
