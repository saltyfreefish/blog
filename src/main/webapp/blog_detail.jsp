<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>文章详情 - 我的博客</title>
    <link rel="stylesheet" href="editor.md-master/css/editormd.css">
    <link rel="stylesheet" href="css/blog.css">
</head>
<body>
<header class="navbar">
    <div class="navbar-inner">
        <a href="index.jsp" class="logo">我的博客</a>
        <div class="nav-links">
            <a href="index.jsp" class="nav-link">首页</a>
            <a href="blog_list.jsp" class="nav-link">文章列表</a>
            <a href="blog_add.jsp" class="nav-link">写博客</a>
            <div class="user-area">
                <div class="card"><h3></h3></div>
                <a href="logout" class="nav-link">退出登录</a>
            </div>
        </div>
    </div>
</header>

<section class="page-banner">
    <h1>文章详情</h1>
    <p>阅读博客正文内容</p>
</section>

<main class="container">
    <div class="blog-content">
        <h3></h3>
        <div class="meta-row">
            <div class="date"></div>
            <div class="nav"></div>
        </div>
        <div id="content"></div>
    </div>
</main>

<footer class="footer">© 2026 我的博客 · 基于 Servlet + JSP 构建</footer>

<script src="http://libs.baidu.com/jquery/2.0.0/jquery.min.js"></script>
<script src="editor.md-master/lib/marked.min.js"></script>
<script src="editor.md-master/lib/prettify.min.js"></script>
<script src="editor.md-master/editormd.js"></script>
<script src="js/common.js"></script>
<script>
    function getBlogDetail() {
        $.ajax({
            type: 'get',
            // 注意：
            //① 这里的 blog ：相对路径; /blog ：绝对路径
            //② loction.search 拿到了形如 '?blog=1' 这样的一段内容
            url: 'blog' + location.search,
            success:function(body) {
                //请求成功，对于服务器返回来的 body 进行页面的构造
                //1.构造博客标题
                let h3 = document.querySelector(".blog-content>h3");
                h3.textContent = body.title || '无标题';
                //2.构造博客发布时间
                let date = document.querySelector('.date');
                date.textContent = body.postTime || '';
                //3.构造正文
                // 注意我们写的博客是用 merkdown 写的，因此如果直接把 content 设为 innerHTML ，此时展示在界面上的内容，是原始的 Markdown 字符串
                // 而我们这里需要的是渲染后的，带有格式的效果的正文。
                //因此这里还要导入 Markdown的依赖，利用里面提供的方法进行转换。
                //第一个参数对应 id=content 的 html 标签，渲染后得到的 html 片段就会被放到这个标签下。
                editormd.markdownToHTML('content',{
                    markdown: body.content || ''
                });
            }
        });
    }
    getBlogDetail();
</script>
</body>
</html>
