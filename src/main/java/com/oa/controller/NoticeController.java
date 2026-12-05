package com.oa.controller;

import com.oa.entity.Notice;
import com.oa.service.NoticeService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import javax.annotation.Resource;
import java.util.List;

@Controller
public class NoticeController {

    @Resource
    private NoticeService noticeService;

    // 查询公告列表并跳转页面
    @RequestMapping("/notice/list")
    public String list(Model model) {
        List<Notice> noticeList = noticeService.listAll();
        model.addAttribute("noticeList", noticeList);
        return "noticeList";
    }
}
