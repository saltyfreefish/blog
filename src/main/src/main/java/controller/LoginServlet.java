package controller;

import com.fasterxml.jackson.databind.ObjectMapper;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.User;
import model.UserDao;

import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.setContentType("application/json;charset=UTF-8");
        HttpSession session = req.getSession();
        User user= (User) session.getAttribute("user");
        if(user==null){
            user=new User();
            String userJson=new ObjectMapper().writeValueAsString(user);
            resp.getWriter().write(userJson);
            return;
        }
        user.setPassword("");
        String userJson=new ObjectMapper().writeValueAsString(user);
        resp.getWriter().write(userJson);
    }
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");
        resp.setContentType("text/html;charset=UTF-8");
        String username = req.getParameter("username");
        String password = req.getParameter("password");
        if(username==null|| username.isEmpty() ||password==null|| password.isEmpty()){

            resp.getWriter().write("用户名或密码为空");
            return;
        }
        UserDao userDao = new UserDao();
        User user=userDao.selectByName(username);
        if(user==null||password.equals(user.getPassword())){
            resp.getWriter().write("用户名或密码错误");
            return;
        }
        HttpSession session = req.getSession();
        session.setAttribute("user",user);
        resp.sendRedirect("index.jsp");
    }
}
