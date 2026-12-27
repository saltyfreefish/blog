package controller;

import model.Blog;
import model.BlogDao;
import model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

/**
 * Created with IntelliJ IDEA.
 * Description:
 *1.检查当前用户是否登录
 *2.获取到参数中的 blogId
 *3.获取要删除的博客信息
 *4.再次校验，当前用户是否就是博客的作者
 *5.确认无误，开始删除
 *6.重定向到博客列表
 * User: WangWZ
 * Date: 2023-05-09
 * Time: 14:49
 */
@WebServlet("/deleteblog")
public class BlogDeleteServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        //通过这个方法来删除博客
        //1.检查当前用户是否登录
        HttpSession session = req.getSession();
        if (session == null) {
            resp.setContentType("text/html;charset=utf8");
            resp.getWriter().write("当前尚未登录，不能删除");
            return;
        }
        User user = (User) session.getAttribute("user");
        if (user == null) {
            resp.setContentType("text/html;charset=utf8");
            resp.getWriter().write("当前尚未登录，不能删除");
            return;
        }

        //2.获取到参数中的 blogId
        String blogId = req.getParameter("blogId");
        if (blogId == null || "".equals(blogId)) {
            resp.setContentType("text/html;charset=utf8");
            resp.getWriter().write("当前博客Id参数不对");
            return;
        }

        //3.获取要删除的博客信息
        BlogDao blogDao = new BlogDao();
        Blog blog = blogDao.selectOne(Integer.parseInt(blogId));
        if (blog == null) {
            resp.setContentType("text/html;charset=utf8");
            resp.getWriter().write("要删除的博客不存在");
            return;
        }

        //4.再次校验，当前用户是否就是博客的作者
        if (user.getUserId() != blog.getUserId()) {
            //这里虽然在前端已经判断过了，此处再校验一次
            resp.setContentType("text/html;charset=utf8");
            resp.getWriter().write("当前登录的用户不是作者，没有权限进行删除");
            return;
        }

        //5.确认无误，开始删除
        blogDao.delete(Integer.parseInt(blogId));
        //6.重定向到博客列表
        resp.sendRedirect("index.jsp");
    }
}
