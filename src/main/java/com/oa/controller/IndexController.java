package com.oa.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
public class IndexController {

    // 首页
    @RequestMapping("/index")
    public String toIndex() {
        return "index";
    }

    // 发起申请页
    @RequestMapping("/apply")
    public String toApply() {
        return "apply";
    }
}
