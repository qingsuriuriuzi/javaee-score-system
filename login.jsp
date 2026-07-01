<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<jsp:useBean id="user" class="mytrain.formbean.UserBean" scope="session"/>
<%
    String inputName = request.getParameter("loginName");
    String inputPwd = request.getParameter("loginPwd");

    if(inputName != null && inputPwd != null) {
        if(inputName.equals(user.getName()) && inputPwd.equals(user.getPassword())) {
%>
            <h3>✅ 登录成功！欢迎 <%=user.getName()%></h3>
<%
        } else {
%>
            <h3>❌ 用户名或密码错误！</h3>
<%
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="GBK">
<title>用户登录</title>
</head>
<body>
    <h3>用户登录</h3>
    <form action="login.jsp" method="post">
        姓名：<input type="text" name="loginName" required><br>
        密码：<input type="password" name="loginPwd" required><br>
        <input type="submit" value="登录">
    </form>
</body>
</html>