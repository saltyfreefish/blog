package controller;


import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.Blog;
import model.BlogDao;
import model.User;

import java.io.IOException;

@WebServlet("/addblog")
public class BlogAddServlet extends HttpServlet {
    //通过这个方法实现发布博客
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException, IOException {
        //读取请求中的标题和正文，构造 blog 对象，并插入数据库。最后跳转到博客列表页
        HttpSession session = req.getSession(false);
        if (session == null) {
            //说明当前用户未登录，无法提交
            resp.setContentType("text/html;charset=utf8");
            resp.getWriter().write("当前用户未登录，不能提交博客");
            return;
        }
        //为了避免中文出现乱码：必须指定好请求按照哪种编码来解析
        req.setCharacterEncoding("utf8");
        String title = req.getParameter("title");
        String content = req.getParameter("content");
        //判断获取到的数据
        if (title == null || content == null || "".equals(title) || "".equals(content)) {
            //直接告诉客户端，请求参数不对
            resp.setContentType("text/html;charset=utf8");
            resp.getWriter().write("提交博客失败，缺少必要的参数");
            return;
        }

        //数据正常，构造blog 对象，进行插入数据库
        Blog blog = new Blog();
        blog.setTitle(title);
        blog.setContent(content);
        //这里还需要插入博客作者的 id，而这个id 存放在session 中，因此再使用 session 来获取 user属性中的 userId
        User user =(User)session.getAttribute("user");
        if (user == null) {
            //说明当前用户未登录，不能提交博客。
            resp.setContentType("text/html;charset=utf8");
            resp.getWriter().write("当前用户未登录，不能提交博客");
            return;
        }
        blog.setUserId(user.getUserId());

        //将 blog 对象插入数据库
        BlogDao blogDao = new BlogDao();
        blogDao.insert(blog);

        //发布完成，重定向到博客列表页
        resp.sendRedirect("index.jsp");


    }
}
