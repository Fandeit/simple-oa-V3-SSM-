package com.oa.dao;

import com.oa.entity.Notice;
import java.util.List;

public interface NoticeDao {
    // 查询所有公告
    List<Notice> findAll();
}
