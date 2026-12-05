<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>发起申请</title>
  <style>
    * { margin: 0; padding: 0; box-sizing: border-box; font-family: system-ui, "Microsoft YaHei", sans-serif; }
    body { background-color: #f0f2f5; padding: 40px 20px; }
    .container { max-width: 1100px; margin: 0 auto; }
    nav { background: #2c3e50; padding: 16px 24px; border-radius: 10px; margin-bottom: 24px; }
    nav a { color: #fff; text-decoration: none; margin-right: 22px; font-size: 15px; }
    nav a:hover { color: #74b9ff; }
    .card { background: #fff; padding: 36px; border-radius: 12px; box-shadow: 0 2px 12px rgba(0,0,0,0.08); max-width: 700px; }
    h2 { color: #2c3e50; margin-bottom: 24px; }
    .form-item { margin-bottom: 20px; }
    label { display: block; margin-bottom: 7px; color: #333; }
    input[type="text"], textarea { width: 100%; padding: 12px; border: 1px solid #ddd; border-radius: 8px; font-size: 15px; }
    textarea { min-height: 140px; resize: vertical; }
    button { padding: 12px 26px; background: #27ae60; color: white; border: none; border-radius: 8px; font-size: 15px; cursor: pointer; }
    button:hover { background: #219653; }
  </style>
</head>
<body>
<div class="container">
  <nav>
    <a href="/ssm-oa/index">首页</a>
    <a href="/ssm-oa/notice/list">通知公告</a>
    <a href="/ssm-oa/apply">发起申请</a>
    <c:if test="${loginUser.role == 'admin'}">
      <a href="/ssm-oa/admin/apply">审批管理</a>
    </c:if>
    <a href="/ssm-oa/logout">退出登录</a>
  </nav>

  <div class="card">
    <h2>发起工作申请</h2>
    <form method="POST" action="/ssm-oa/applySubmit">
      <div class="form-item">
        <label>申请标题</label>
        <input type="text" name="title" required>
      </div>
      <div class="form-item">
        <label>申请理由</label>
        <textarea name="reason" required></textarea>
      </div>
      <div>
        <button type="submit">提交申请</button>
      </div>
    </form>

  </div>
</div>
</body>
</html>
