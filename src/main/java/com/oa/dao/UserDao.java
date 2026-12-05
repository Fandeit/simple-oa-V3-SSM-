package com.oa.dao;

import com.oa.entity.User;
import org.apache.ibatis.annotations.Param;

public interface UserDao {
    // 根据用户名和密码查询登录用户
    User findByUsernameAndPassword(@Param("username") String username, @Param("password") String password);
}
