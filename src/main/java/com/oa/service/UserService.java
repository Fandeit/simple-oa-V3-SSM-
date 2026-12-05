package com.oa.service;

import com.oa.entity.User;

public interface UserService {
    // 登录校验，返回登录用户，失败返回null
    User login(String username, String password);
}
