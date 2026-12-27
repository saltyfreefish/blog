package controller;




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
 * User: WangWZ
 * Date: 2023-05-09
 * Time: 9:59
 */
@WebServlet("/logout")
public class LogoutServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        //通过这个方法实现注销，即从会话中删除 user 属性。
        HttpSession session = req.getSession();
        if (session == null) {
            //没有会话，说明用户没有登录，谈不上注销
            resp.getWriter().write("当前用户尚未登录！无法注销！");
            return;
        }

        //有会话，在会话中将 user 属性删除。
        session.removeAttribute("user");
        //删除后注销了，跳转到登录页面
        resp.sendRedirect("index.jsp");
    }
}
