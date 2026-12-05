<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>通知公告</title>
  <style>
    * { margin: 0; padding: 0; box-sizing: border-box; font-family: system-ui, "Microsoft YaHei", sans-serif; }
    body { background: #f0f2f5; padding: 40px 20px; }
    .container { max-width: 1100px; margin: 0 auto; }
    nav { background: #2c3e50; padding: 16px 24px; border-radius: 10px; margin-bottom: 24px; }
    nav a { color: #fff; text-decoration: none; margin-right: 22px; font-size: 15px; }
    nav a:hover { color: #74b9ff; }
    .card { background: #fff; padding: 32px; border-radius: 12px; box-shadow: 0 2px 12px rgba(0, 0, 0, 0.08); }
    h2 { color: #2c3e50; margin-bottom: 20px; }
    .notice-item { border-bottom: 1px solid #eee; padding: 16px 0; }
    .notice-item:last-child { border-bottom: none; }
    .title { font-size: 17px; font-weight: 500; color: #222; margin-bottom: 6px; }
    .time { font-size: 13px; color: #888; margin-bottom: 8px; }
    .content { color: #555; line-height: 1.7; }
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
    <h2>通知公告</h2>
    <c:forEach items="${noticeList}" var="n">
      <div class="notice-item">
        <div class="title">${n.title}</div>
        <div class="time"><fmt:formatDate value="${n.createTime}" pattern="yyyy-MM-dd HH:mm"/></div>

        <div class="content">${n.content}</div>
      </div>
    </c:forEach>
    <c:if test="${empty noticeList}">
      <p>暂无公告</p>
    </c:if>
  </div>
</div>
</body>
</html>
