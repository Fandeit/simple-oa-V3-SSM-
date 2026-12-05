package com.oa.service;

import com.oa.entity.Apply;
import java.util.List;

public interface ApplyService {
    // 提交申请
    void submitApply(Apply apply, String username);

    // 按状态查询申请列表
    List<Apply> listByStatus(String status);

    // 审批操作：act = pass / reject
    void approve(Integer id, String act);
}
