<%--
  Created by IntelliJ IDEA.
  User: Chen
  Date: 2026/12/26
  Time: 19:31
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
  <head>
    <title>登录</title>
    <link rel="stylesheet" href="css/blog.css">
  </head>
  <body>
    <header class="navbor">
        <div class="navbar-inner">
            <a href="index.jsp" class="logo">我的博客</a>
            <div class ="nav-links">
                <a href="index.jsp" class="nav-link">首页</a>
                <a href="blog_list.jsp" class="nav-link">文章列表</a>
            </div>
        </div>
    </header>
    <div class="login-wrapper">
        <div class="login-wrapper">
            <form action="login" method="post">
                <div class="login-dialog">
                    <h3>登录</h3>
                    <div class="row">
                        <span>用户名</span>
                        <input type="text" id="username" name="username" placeholder="请输入用户名">
                    </div>
                    <div class="row">
                        <span>密码</span>
                        <input type="password" id="password" name="password" placeholder="请输入密码">
                    </div>
                    <div class="row">
                        <span>密码</span>
                        <input type="submit" id="submit" value="登录">
                    </div>
                </div>
            </form>
        </div>
    </div>
    <footer class="footer">
        @CopyRight 2026 我的博客
    </footer>
  </body>
</html>
