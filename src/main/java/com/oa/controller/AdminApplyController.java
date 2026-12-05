package com.oa.controller;

import com.oa.entity.Apply;
import com.oa.service.ApplyService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import javax.annotation.Resource;
import java.util.List;

@Controller
public class AdminApplyController {

    @Resource
    private ApplyService applyService;

    // 审批列表页，支持按状态筛选
    @RequestMapping("/admin/apply")
    public String list(String status, Model model) {
        List<Apply> applyList = applyService.listByStatus(status);
        model.addAttribute("applyList", applyList);
        model.addAttribute("currentStatus", status);
        return "adminApply";
    }

    // 审批通过/驳回
    @RequestMapping("/approve")
    public String approve(Integer aid, String act) {
        applyService.approve(aid, act);
        return "redirect:/admin/apply";
    }
}
