<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!DOCTYPE html>
<html>
<head>
    <title>Registration Employee</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 40px;
            display: flex;
            justify-content: center;
        }

        .container {
            width: 450px;
            border: 1px solid #ddd;
            border-radius: 10px;
            padding: 30px 40px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }

        h2 {
            text-align: center;
            font-size: 24px;
            font-weight: bold;
            margin-bottom: 25px;
        }

        table {
            width: 100%;
        }

        td {
            padding: 8px;
            vertical-align: middle;
        }

        input[type="text"],
        input[type="email"],
        input[type="date"],
        textarea {
            width: 100%;
            padding: 6px 10px;
            border: 1px solid #ccc;
            border-radius: 5px;
            box-sizing: border-box;
        }

        input[type="radio"] {
            margin-right: 5px;
        }

        .btn {
            padding: 8px 16px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }

        .btn-back {
            background-color: #6c757d;
            color: white;
            margin-right: 10px;
        }

        .btn-register {
            background-color: #007bff;
            color: white;
        }

        .btn-back:hover {
            background-color: #5a6268;
        }

        .btn-register:hover {
            background-color: #0056b3;
        }

        .form-actions {
            text-align: center;
            margin-top: 15px;
        }

        .error {
            color: red;
            font-size: 13px;
        }
    </style>
</head>
<body>

<div class="container">
    <h2>REGISTRATION<br>EMPLOYEE</h2>

    <%-- Spring Form --%>
    <%--@elvariable id="employee" type="java"--%>
    <form:form action="${pageContext.request.contextPath}/save" method="post" modelAttribute="employee">
        <table>
            <tr>
                <td>First Name</td>
                <td>
                    <form:hidden path="id"/>
                    <form:input path="firstName" placeholder="First Name"/>
                    <form:errors path="firstName" cssClass="error"/>
                </td>
            </tr>
            <tr>
                <td>Last Name</td>
                <td>
                    <form:input path="lastName" placeholder="Last Name"/>
                    <form:errors path="lastName" cssClass="error"/>
                </td>
            </tr>
            <tr>
                <td>Email</td>
                <td>
                    <form:input path="email" type="email" placeholder="Email"/>
                    <form:errors path="email" cssClass="error"/>
                </td>
            </tr>
            <tr>
                <td>Date of Birth</td>
                <td>
                    <form:input path="dateOfBirth" type="date"/>
                    <form:errors path="dateOfBirth" cssClass="error"/>
                </td>
            </tr>
            <tr>
                <td>Phone number</td>
                <td>
                    <form:input path="phone" placeholder="Phone number"/>
                    <form:errors path="phone" cssClass="error"/>
                </td>
            </tr>
            <tr>
                <td>Gender</td>
                <td>
                    <form:radiobutton path="gender" value="male"/> Male
                    <form:radiobutton path="gender" value="female"/> Female
                    <form:errors path="gender" cssClass="error"/>
                </td>
            </tr>
            <tr>
                <td>Address</td>
                <td>
                    <form:input path="address" placeholder="Address"/>
                    <form:errors path="address" cssClass="error"/>
                </td>
            </tr>
        </table>

        <div class="form-actions">
            <a href="${pageContext.request.contextPath}/employees" class="btn btn-back">Back</a>
            <button type="submit" class="btn btn-register">Register</button>
        </div>
    </form:form>
</div>

</body>
</html>
