<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>写博客 - 我的博客</title>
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
            <a href="blog_add.jsp" class="nav-link primary">写博客</a>
            <div class="user-area">
                <div class="card"><h3></h3></div>
                <a href="logout" class="nav-link">退出登录</a>
            </div>
        </div>
    </div>
</header>

<main class="add-page">
    <!-- 包裹整个博客编辑页内容的顶级容器 -->
    <div class="blog-edit-container">
        <form action="addblog" method="post" style="height: 100%;">
            <div class="title">
                <input type="text" placeholder="在此处输入标题" name="title">
                <input type="submit" value="发布文章" id="submit">
            </div>
            <!-- 放置 md 编辑器 -->
            <div id="editor">
                <!-- 为了进行 form 的提交，此处使用一个 textarea 多行编辑框，借助这个编辑框来实现表单的提交 -->
                <!-- 可以设置 editor.md，让编辑器把 markdown 内容也同步的保存到这个隐藏的 textarea 中，从而可以进行 form 提交 -->
                <textarea name="content" style="display: none;"></textarea>
            </div>
        </form>
    </div>
</main>

<footer class="footer">© 2026 我的博客 · 基于 Servlet + JSP 构建</footer>

<script src="http://libs.baidu.com/jquery/2.0.0/jquery.min.js"></script>
<script src="js/common.js"></script>
<script src="editor.md-master/editormd.js"></script>
<script>
    // 初始化编辑器
    var editor = editormd("editor", {
        // 这里的尺寸必须在这里设置. 设置样式会被 editormd 自动覆盖掉.
        width: "100%",
        // 高度自适应视口
        height: "calc(100vh - 280px)",
        // 编辑器中的初始内容
        markdown: "# 在这里写下一篇博客",
        // 指定 editor.md 依赖的插件路径
        path: "editor.md-master/lib/",
        // 注意要加上这个选项，有了这个选项，editor.md就会自动把用户在编辑器输入的内容同步保存到隐藏的 textarea 中了
        saveHTMLTOTextarea: true,
    });
</script>
</body>
</html>
