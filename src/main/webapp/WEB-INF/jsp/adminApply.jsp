<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>审批管理</title>
  <style>
    * { margin: 0; padding: 0; box-sizing: border-box; font-family: system-ui, "Microsoft YaHei", sans-serif; }
    body { background: #f0f2f5; padding: 40px 20px; }
    .container { max-width: 1200px; margin: 0 auto; }
    nav { background: #2c3e50; padding: 16px 24px; border-radius: 10px; margin-bottom: 24px; }
    nav a { color: #fff; text-decoration: none; margin-right: 22px; font-size: 15px; }
    nav a:hover { color: #74b9ff; }
    .filter-bar { margin-bottom: 16px; }
    .filter-bar a { display: inline-block; margin-right: 12px; padding: 6px 14px; border: 1px solid #dcdfe6; border-radius: 6px; text-decoration: none; color: #444; font-size: 14px; }
    .filter-bar a.active { background: #2980b9; color: #fff; border-color: #2980b9; }
    .card { background: #fff; padding: 30px; border-radius: 12px; box-shadow: 0 2px 12px rgba(0, 0, 0, 0.08); }
    h2 { color: #2c3e50; margin-bottom: 20px; }
    table { width: 100%; border-collapse: collapse; }
    th, td { border: 1px solid #e2e2e2; padding: 13px 10px; text-align: left; }
    th { background: #f7f8fa; }
    tr:hover { background: #f4f7fb; }
    .pass-btn { background: #27ae60; color: white; border: none; padding: 7px 12px; border-radius: 6px; cursor: pointer; margin-right: 6px; }
    .reject-btn { background: #e74c3c; color: white; border: none; padding: 7px 12px; border-radius: 6px; cursor: pointer; }
    form { display: inline-block; }
  </style>
</head>
<body>
<div class="container">
  <nav>
    <a href="/ssm-oa/index">首页</a>
    <a href="/ssm-oa/notice/list">通知公告</a>
    <a href="/ssm-oa/apply">发起申请</a>
    <a href="/ssm-oa/admin/apply">审批管理</a>
    <a href="/ssm-oa/logout">退出登录</a>
  </nav>

  <div class="card">
    <h2>审批管理（管理员）</h2>

    <!-- 状态筛选导航 -->
    <div class="filter-bar">
      <a href="/ssm-oa/admin/apply" class="${empty currentStatus ? 'active' : ''}">全部</a>
      <a href="/ssm-oa/admin/apply?status=pending" class="${currentStatus == 'pending' ? 'active' : ''}">待审批</a>
      <a href="/ssm-oa/admin/apply?status=pass" class="${currentStatus == 'pass' ? 'active' : ''}">已通过</a>
      <a href="/ssm-oa/admin/apply?status=reject" class="${currentStatus == 'reject' ? 'active' : ''}">已驳回</a>
    </div>

    <table>
      <thead>
      <tr>
        <th>申请ID</th>
        <th>申请人</th>
        <th>标题</th>
        <th>内容</th>
        <th>状态</th>
        <th>提交时间</th>
        <th>操作</th>
      </tr>
      </thead>
      <tbody>
      <c:forEach items="${applyList}" var="item">
        <tr>
          <td>${item.id}</td>
          <td>${item.applicantUsername}</td>
          <td>${item.title}</td>
          <td>${item.reason}</td>
          <td>
            <c:choose>
              <c:when test="${item.status == 'pending'}">待审批</c:when>
              <c:when test="${item.status == 'pass'}">已通过</c:when>
              <c:otherwise>已驳回</c:otherwise>
            </c:choose>
          </td>
          <td><fmt:formatDate value="${item.createTime}" pattern="yyyy-MM-dd HH:mm"/></td>
          <td>
              <%-- 只有待审批状态才显示操作按钮 --%>
            <c:if test="${item.status == 'pending'}">
              <form method="POST" action="/ssm-oa/approve">
                <input type="hidden" name="aid" value="${item.id}">
                <button class="pass-btn" name="act" value="pass">通过</button>
              </form>
              <form method="POST" action="/ssm-oa/approve">
                <input type="hidden" name="aid" value="${item.id}">
                <button class="reject-btn" name="act" value="reject">驳回</button>
              </form>
            </c:if>
            <c:if test="${item.status != 'pending'}">-</c:if>
          </td>
        </tr>
      </c:forEach>
      <c:if test="${empty applyList}">
        <tr><td colspan="7">暂无申请记录</td></tr>
      </c:if>
      </tbody>
    </table>
  </div>
</div>
</body>
</html>
