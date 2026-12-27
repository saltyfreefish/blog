<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>文章列表 - 我的博客</title>
    <link rel="stylesheet" href="css/blog.css">
</head>
<body>
<header class="navbar">
    <div class="navbar-inner">
        <a href="index.jsp" class="logo">我的博客</a>
        <div class="nav-links">
            <a href="index.jsp" class="nav-link">首页</a>
            <a href="blog_list.jsp" class="nav-link primary">文章列表</a>
            <a href="blog_add.jsp" class="nav-link">写博客</a>
            <div class="user-area">
                <div class="card"><h3></h3></div>
                <a href="logout" class="nav-link">退出登录</a>
            </div>
        </div>
    </div>
</header>

<section class="page-banner">
    <h1>全部文章</h1>
    <p>浏览博客系统中的所有文章</p>
</section>

<main class="container">
    <div class="right"></div>
</main>

<footer class="footer">© 2026 我的博客 · 基于 Servlet + JSP 构建</footer>

<script src="http://libs.baidu.com/jquery/2.0.0/jquery.min.js"></script>
<script src="js/common.js"></script>
<script>
    // 在页面加载的时候，就通过调用函数 getBlogList 来通过 ajax 给服务器发送数据，获取博客列表信息，并且显示在界面上
    function getBlogList() {
        $.ajax({
            type: 'get',
            url: 'bloglist',
            success: function(body) {
                //获取到的 body 就是一个 js 数组。（ajax 自动帮我们转换了）
                //每个元素就是一个 js 对象，根据这个对象，构造 div

                //1、先把之前的 div 里的内容清空。
                let rightDiv = document.querySelector('.right');
                rightDiv.innerHTML = '';
                if (!body || body.length === 0) {
                    rightDiv.innerHTML = '<div class="state-box">还没有文章，快去<a href="blog_add.jsp">写一篇</a>吧！</div>';
                    return;
                }
                //2、遍历服务器端传来的body，构造出一个个的 blogDiv
                for (let blog of body) {
                    let blogDiv = document.createElement('div');
                    blogDiv.className = 'blog';
                    //构造标题
                    let titleDiv = document.createElement('div');
                    titleDiv.className = 'title';
                    titleDiv.textContent = blog.title;
                    blogDiv.appendChild(titleDiv);
                    //构造博客发布时间
                    let dateDiv = document.createElement('div');
                    dateDiv.className = 'date';
                    dateDiv.textContent = blog.postTime;
                    blogDiv.appendChild(dateDiv);
                    //构造博客摘要
                    let descDiv = document.createElement('div');
                    descDiv.className = 'desc';
                    descDiv.textContent = blog.content;
                    blogDiv.appendChild(descDiv);
                    //构造 查看全文
                    let a = document.createElement('a');
                    a.innerHTML = '查看全文 &gt;&gt';
                    //此处希望点击之后能跳转到 博客详情页，
                    //跳转的过程中需要告诉服务器是哪个博客的详情页
                    a.href = "blog_detail.jsp?blogId=" + blog.blogId;
                    blogDiv.appendChild(a);

                    //最后把 blogDiv 挂到 dom 树上
                    rightDiv.appendChild(blogDiv);
                }
            }
        })
    }
    getBlogList();
</script>
</body>
</html>
