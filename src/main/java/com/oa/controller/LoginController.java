package com.oa.controller;

import com.oa.entity.User;
import com.oa.service.UserService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import javax.annotation.Resource;
import javax.servlet.http.HttpSession;

@Controller
public class LoginController {

    @Resource
    private UserService userService;

    // 跳转到登录页面
    @RequestMapping("/login")
    public String toLogin() {
        return "login";
    }

    // 处理登录提交
    @RequestMapping("/doLogin")
    public String doLogin(String username, String password, Model model, HttpSession session) {
        User user = userService.login(username, password);
        if (user != null) {
            session.setAttribute("loginUser", user);
            // 登录成功跳首页
            return "redirect:/index";
        } else {
            model.addAttribute("error", "账号或密码错误");
            return "login";
        }
    }

    // 退出登录
    @RequestMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/login";
    }
}
