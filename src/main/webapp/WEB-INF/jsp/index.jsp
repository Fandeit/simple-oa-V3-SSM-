<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>简易OA办公系统</title>
  <style>
    * { margin: 0; padding: 0; box-sizing: border-box; font-family: system-ui, "Microsoft YaHei", sans-serif; }
    body { background-color: #f0f2f5; padding: 40px 20px; }
    .container { max-width: 1100px; margin: 0 auto; }
    nav { background: #2c3e50; padding: 16px 24px; border-radius: 10px; margin-bottom:24px; }
    nav a { color:#fff; text-decoration: none; margin-right:22px; font-size:15px; }
    nav a:hover { color:#74b9ff; }
    .card { background:#ffffff; padding:36px; border-radius:12px; box-shadow: 0 2px 12px rgba(0,0,0,0.08); }
    h1 { color:#2c3e50; margin-bottom:16px; }
    .info-text { font-size:16px; color:#555; line-height:1.8; }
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
    <h1>欢迎进入OA办公系统</h1>
    <div class="info-text">
      <p>当前登录用户：${loginUser.username}</p>
      <p>角色：${loginUser.role}</p>
      <br>
      <p>可以上方导航栏查看公告、发起工作申请；管理员可进入审批管理处理单据。</p>
    </div>
  </div>
</div>
</body>
</html>
