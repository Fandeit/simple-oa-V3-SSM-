package com.oa.service.impl;

import com.oa.dao.ApplyDao;
import com.oa.entity.Apply;
import com.oa.service.ApplyService;
import org.springframework.stereotype.Service;
import javax.annotation.Resource;
import java.util.List;

@Service
public class ApplyServiceImpl implements ApplyService {

    @Resource
    private ApplyDao applyDao;

    @Override
    public void submitApply(Apply apply, String username) {
        apply.setApplicantUsername(username);
        applyDao.insertApply(apply);
    }

    @Override
    public List<Apply> listByStatus(String status) {
        return applyDao.findByStatus(status);
    }

    @Override
    public void approve(Integer id, String act) {
        String status = "pass".equals(act) ? "pass" : "reject";
        applyDao.updateStatus(id, status);
    }
}

