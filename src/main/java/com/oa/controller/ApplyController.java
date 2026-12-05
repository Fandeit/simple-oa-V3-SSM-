package com.oa.controller;

import com.oa.entity.Apply;
import com.oa.entity.User;
import com.oa.service.ApplyService;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import javax.annotation.Resource;
import javax.servlet.http.HttpSession;

@Controller
public class ApplyController {

    @Resource
    private ApplyService applyService;

    // 提交工作申请
    @RequestMapping("/applySubmit")
    public String submit(Apply apply, HttpSession session) {
        User loginUser = (User) session.getAttribute("loginUser");
        applyService.submitApply(apply, loginUser.getUsername());
        return "redirect:/apply";
    }
}
