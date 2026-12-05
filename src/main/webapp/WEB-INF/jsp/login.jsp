<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>登录 - OA系统</title>
    <style>
        * { margin:0; padding:0; box-sizing: border-box; font-family: system-ui,"Microsoft YaHei",sans-serif; }
        body{ background:#f0f2f5; display:flex; justify-content:center; align-items:center; min-height:100vh; }
        .login-box{ width:420px; background:#fff; padding:40px 32px; border-radius:14px; box-shadow:0 4px 16px rgba(0,0,0,0.1); }
        h2{ text-align:center; color:#2c3e50; margin-bottom:28px; }
        .flash{ background:#ffe9e9; color:#c0392b; padding:10px 14px; border-radius:6px; margin-bottom:18px; }
        .item{ margin-bottom:18px; }
        label{ display:block; margin-bottom:6px; color:#444; }
        input{ width:100%; padding:11px 14px; border:1px solid #dcdfe6; border-radius:8px; font-size:15px; }
        button{ width:100%; padding:12px; background:#2980b9; color:white; border:none; border-radius:8px; font-size:16px; cursor:pointer; }
        button:hover{ background:#1f618d; }
    </style>
</head>
<body>
<div class="login-box">
    <h2>系统登录</h2>
    <c:if test="${not empty error}">
        <div class="flash">${error}</div>
    </c:if>
    <form method="POST" action="/ssm-oa/doLogin">
        <div class="item">
            <label>账号</label>
            <input type="text" name="username" required>
        </div>
        <div class="item">
            <label>密码</label>
            <input type="password" name="password" required>
        </div>
        <div>
            <button type="submit">登录</button>
        </div>
    </form>
</div>
</body>
</html>
