<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>管理员-蔬菜列表</title>
    <style>
        table { width: 80%; margin: 20px auto; border-collapse: collapse; }
        th, td { border: 1px solid #ccc; padding: 10px; text-align: center; }
        th { background: #f0f0f0; }
        .btn { padding: 5px 10px; text-decoration: none; color: white; background: #0088ff; border-radius: 3px; }
        .btn-danger { background: #ff4444; }
        .add-btn { margin: 20px 10%; text-decoration: none; color: white; background: #00cc00; padding: 8px 15px; border-radius: 3px; }
        .admin-links { position: absolute; top: 20px; right: 10%; display: flex; gap: 20px; }
        .admin-links a { color: #ff4444; text-decoration: none; }
    </style>
</head>
<body>
<div class="admin-links">
    <a href="/admin/password">修改密码</a>
    <a href="/logout">退出登录</a>
</div>
<h2 style="text-align:center;">管理员-蔬菜管理</h2>
<a href="/admin/vegetable/toAdd" class="add-btn">添加蔬菜</a>
<table>
    <tr>
        <th>ID</th>
        <th>名称</th>
        <th>价格</th>
        <th>库存</th>
        <th>描述</th>
        <th>操作</th>
    </tr>
    <c:forEach items="${vegetables}" var="vegetable">
        <tr>
            <td>${vegetable.id}</td>
            <td>${vegetable.name}</td>
            <td>${vegetable.price}</td>
            <td>${vegetable.stock}</td>
            <td>${vegetable.description}</td>
            <td>
                <a href="/admin/vegetable/toUpdate?id=${vegetable.id}" class="btn">修改</a>
                <a href="/admin/vegetable/delete?id=${vegetable.id}" class="btn btn-danger" onclick="return confirm('确定删除？')">删除</a>
            </td>
        </tr>
    </c:forEach>
</table>
</body>
</html>