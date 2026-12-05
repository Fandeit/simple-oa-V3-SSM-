package com.oa.service.impl;

import com.oa.dao.NoticeDao;
import com.oa.entity.Notice;
import com.oa.service.NoticeService;
import org.springframework.stereotype.Service;
import javax.annotation.Resource;
import java.util.List;

@Service
public class NoticeServiceImpl implements NoticeService {

    @Resource
    private NoticeDao noticeDao;

    @Override
    public List<Notice> listAll() {
        return noticeDao.findAll();
    }
}
