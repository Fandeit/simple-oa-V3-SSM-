package com.oa.dao;

import com.oa.entity.Apply;
import org.apache.ibatis.annotations.Param;
import java.util.List;

public interface ApplyDao {
    // 新增申请
    int insertApply(Apply apply);

    // 按状态查询，status 为空则查全部
    List<Apply> findByStatus(@Param("status") String status);

    // 根据ID更新审批状态
    int updateStatus(@Param("id") Integer id, @Param("status") String status);
}
