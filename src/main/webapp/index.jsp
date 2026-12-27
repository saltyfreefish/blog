<%--
  Created by IntelliJ IDEA.
  User: Administrator
  Date: 2026/12/27
  Time: 8:35
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>首页</title>
    <link rel="stylesheet" href="css/blog.css">
</head>
<body>
    <header class="navbar">
        <div class="navbar-inner">
            <a class="logo" href="index.jsp">我的博客</a>
            <div class="nav-links">
                <a class="nav-link" href="index.jsp">首页</a>
                <a class="nav-link" href="blog_list.jsp">文章列表</a>
                <a class="nav-link primary" href="blog_add.jsp" id="writeBtn">写博客</a>
                <div id="userArea" class="user-area"></div>
            </div>
        </div>
    </header>
    <section class="hero">
        <h1>记录思考，分享成长</h1>
        <p>一个简单的个人博客系统，支持文章的发布、阅读和删除</p>
    </section>
    <main class="container">
        <div class="list-header">
            <h2>最新文章</h2>
            <span class="list-count" id="blogCount"></span>
        </div>
        <div class="blog-list" id="blogList">
            <div class="state-box">正在加载文章...</div>
        </div>
    </main>
    <footer class="footer">@Copyright 2026  我的博客</footer>

    <script>
        var currentUser = null;

        // 获取当前登录状态，渲染导航栏
        function loadUser() {
            return fetch('login', { credentials: 'same-origin' })
                .then(function (res) { return res.json(); })
                .then(function (user) {
                    if (user && user.userId > 0) {
                        currentUser = user;
                    } else {
                        currentUser = null;
                    }
                    renderUserArea();
                })
                .catch(function () {
                    currentUser = null;
                    renderUserArea();
                });
        }

        function renderUserArea() {
            var area = document.getElementById('userArea');
            var writeBtn = document.getElementById('writeBtn');
            area.innerHTML = '';

            if (currentUser) {
                var nameSpan = document.createElement('span');
                nameSpan.className = 'user-name';
                nameSpan.textContent = currentUser.username;
                area.appendChild(nameSpan);

                var logoutLink = document.createElement('a');
                logoutLink.className = 'nav-link';
                logoutLink.href = 'logout';
                logoutLink.textContent = '退出登录';
                area.appendChild(logoutLink);

                writeBtn.href = 'blog_add.jsp';
            } else {
                var loginLink = document.createElement('a');
                loginLink.className = 'nav-link';
                loginLink.href = 'blog_login.jsp';
                loginLink.textContent = '登录';
                area.appendChild(loginLink);

                // 未登录时点击“写博客”先去登录
                writeBtn.href = 'blog_login.jsp';
            }
        }

        // 获取博客列表并渲染
        function loadBlogs() {
            var listEl = document.getElementById('blogList');
            var countEl = document.getElementById('blogCount');
            fetch('bloglist', { credentials: 'same-origin' })
                .then(function (res) { return res.json(); })
                .then(function (blogs) {
                    listEl.innerHTML = '';
                    countEl.textContent = '共 ' + blogs.length + ' 篇';

                    if (!blogs || blogs.length === 0) {
                        var empty = document.createElement('div');
                        empty.className = 'state-box';
                        if (currentUser) {
                            empty.innerHTML = '还没有文章，<a href="blog_add.jsp">写第一篇文章</a>吧！';
                        } else {
                            empty.innerHTML = '还没有文章，<a href="blog_login.jsp">登录</a>后即可发布文章。';
                        }
                        listEl.appendChild(empty);
                        return;
                    }

                    for (var i = 0; i < blogs.length; i++) {
                        listEl.appendChild(createBlogCard(blogs[i]));
                    }
                })
                .catch(function () {
                    listEl.innerHTML = '<div class="state-box">文章加载失败，请刷新页面重试。</div>';
                });
        }

        function createBlogCard(blog) {
            var card = document.createElement('article');
            card.className = 'blog-card';

            var title = document.createElement('h3');
            title.className = 'blog-title';
            title.textContent = blog.title || '无标题';
            card.appendChild(title);

            var meta = document.createElement('div');
            meta.className = 'blog-meta';
            meta.textContent = (blog.postTime || '') + ' · 文章编号 #' + blog.blogId;
            card.appendChild(meta);

            var desc = document.createElement('div');
            desc.className = 'blog-desc';
            desc.textContent = blog.content || '';
            card.appendChild(desc);

            var actions = document.createElement('div');
            actions.className = 'blog-actions';

            var readLink = document.createElement('a');
            readLink.className = 'btn btn-read';
            readLink.href = 'blog_detail.jsp?blogId=' + blog.blogId;
            readLink.textContent = '阅读全文';
            actions.appendChild(readLink);

            // 只在当前用户是文章作者时显示删除按钮
            if (currentUser && currentUser.userId === blog.userId) {
                var deleteBtn = document.createElement('button');
                deleteBtn.className = 'btn btn-delete';
                deleteBtn.type = 'button';
                deleteBtn.textContent = '删除';
                deleteBtn.addEventListener('click', function () {
                    if (confirm('确定要删除《' + (blog.title || '无标题') + '》吗？删除后不可恢复。')) {
                        location.href = 'deleteblog?blogId=' + blog.blogId;
                    }
                });
                actions.appendChild(deleteBtn);
            }

            card.appendChild(actions);
            return card;
        }

        // 先获取登录状态，再加载列表（列表需要判断是否显示删除按钮）
        loadUser().then(loadBlogs);
    </script>
</body>
</html>
