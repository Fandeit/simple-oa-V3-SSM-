package com.oa.interceptor;

import com.oa.entity.User;
import org.springframework.web.servlet.HandlerInterceptor;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class LoginInterceptor implements HandlerInterceptor {

    @Override
    public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) throws Exception {
        HttpSession session = request.getSession();
        User loginUser = (User) session.getAttribute("loginUser");

        // 1. 未登录：跳转登录页
        if (loginUser == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return false;
        }

        // 2. 权限校验：只有 admin 角色能访问 /admin 开头的审批路径
        String requestUri = request.getRequestURI();
        if (requestUri.contains("/admin/") && !"admin".equals(loginUser.getRole())) {
            response.sendRedirect(request.getContextPath() + "/index");
            return false;
        }

        // 校验通过，放行
        return true;
    }
}
