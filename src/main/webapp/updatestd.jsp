<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%
com.klef.jfsd.sdp.PlacementPortal.model.Student student = (com.klef.jfsd.sdp.PlacementPortal.model.Student) session.getAttribute("student");
if (student == null) {
    response.sendRedirect("studentsessionfail");
    return;
}
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Update Student</title>
</head>
<body>
    <%@include file="studentnavbar.jsp" %>
    <h3 style="text-align: center;">Update Student</h3>
    <div class="form-container">
        <div align="center" style="color: red;">
            <c:out value="${message}"></c:out><br>
        </div>
        <form method="post" action="updatestudent">
            <table>
                <tr>
                    <td><label for="studentid">Student ID</label></td>
                    <td><input type="number" id="studentid" name="studentid" value="<%=student.getId()%>" readonly required/></td>
                </tr>
                <tr>
                    <td><label for="studentname">Name</label></td>
                    <td><input type="text" id="studentname" name="studentname" value="<%=student.getName()%>" required/></td>
                </tr>
                <tr>
                    <td><label>Gender</label></td>
                    <td>
                        <input type="radio" id="male" name="studentgender" value="MALE" <%= "MALE".equals(student.getGender()) ? "checked" : "" %> required/>
                        <label for="male">Male</label>
                        <input type="radio" id="female" name="studentgender" value="FEMALE" <%= "FEMALE".equals(student.getGender()) ? "checked" : "" %> required/>
                        <label for="female">Female</label>
                        <input type="radio" id="others" name="studentgender" value="OTHERS" <%= "OTHERS".equals(student.getGender()) ? "checked" : "" %> required/>
                        <label for="others">Others</label>
                    </td>
                </tr>
                <tr>
                    <td><label for="studentdob">Date of Birth</label></td>
                    <td><input type="date" id="studentdob" name="studentdob" value="<%=student.getDateofbirth()%>" required/></td>
                </tr>
                <tr>
                    <td><label for="studentdepartment">Department</label></td>
                    <td>
                        <select id="studentdepartment" name="studentdepartment" required>
                            <option value="">---Select---</option>
                            <option value="SCIENCE" <%= "SCIENCE".equals(student.getDepartment()) ? "selected" : "" %>>Science</option>
                            <option value="COMMERCE" <%= "COMMERCE".equals(student.getDepartment()) ? "selected" : "" %>>Commerce</option>
                            <option value="ARTS" <%= "ARTS".equals(student.getDepartment()) ? "selected" : "" %>>Arts</option>
                        </select>
                    </td>
                </tr>
                <tr>
                    <td><label for="studentemail">Email</label></td>
                    <td><input type="email" id="studentemail" name="studentemail" value="<%=student.getEmail()%>" readonly required/></td>
                </tr>
                <tr>
                    <td><label for="studentpwd">Password</label></td>
                    <td><input type="password" id="studentpwd" name="studentpwd" value="<%=student.getPassword()%>" required/></td>
                </tr>
                <tr>
                    <td><label for="studentcontact">Contact</label></td>
                    <td><input type="text" id="studentcontact" name="studentcontact" value="<%=student.getContact()%>" required/></td>
                </tr>
                <tr>
                    <td colspan="2" class="button-container">
                        <input type="submit" value="Update"/>
                        <input type="reset" value="Clear"/>
                    </td>
                </tr>
            </table>
        </form>
    </div>
</body>
</html>
