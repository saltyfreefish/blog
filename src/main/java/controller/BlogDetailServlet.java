package controller;



import model.Blog;
import model.BlogDao;
import com.fasterxml.jackson.databind.ObjectMapper;


import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

/**
 * Created with IntelliJ IDEA.
 * Description: 通过这个类，处理 blog 路径对应的请求
 * 用于 博客列表页
 * User: WangWZ
 * Date: 2023-05-07
 * Time: 19:20
 */
@WebServlet("/blog")
public class BlogDetailServlet extends HttpServlet {
    private ObjectMapper objectMapper = new ObjectMapper();
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        BlogDao blogDao = new BlogDao();
        resp.setContentType("application/json;charset=utf8");
        //判断传过来的参数中是否有 blogId 的参数
        //1.先尝试获取 req 中的blogId 参数，如果参数存在，说明是要请求博客详情的。
        //如果参数不存在，说明是请求博客的列表。
        String param = req.getParameter("blogId");
        if (param == null) {
            //不存在参数 blogId，说明要请求博客列表。
            //从数据库中查询到博客列表，转成 JSON 格式，然后直接返回即可
            List<Blog> blogs = blogDao.selectAll();
            //把 blog 对象转成 JSON 格式
            String respJson = objectMapper.writeValueAsString(blogs);
            resp.getWriter().write(respJson);
        } else {
            //存在参数 blogId，说明要请求博客的详情
            //这里要赋值 blogId，但是我们使用 req.getParameter 获取的是 String类型的值
            //因此使用 Integer.parseInt(),将 String 类型转为 int类型。
            int blogId = Integer.parseInt(param);
            Blog blog = blogDao.selectOne(blogId);
            //把 blog 对象转成 json 对象格式
            String respJson = objectMapper.writeValueAsString(blog);
            resp.getWriter().write(respJson);
        }


    }
}