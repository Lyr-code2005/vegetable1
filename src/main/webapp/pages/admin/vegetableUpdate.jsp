<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>修改蔬菜</title>
    <style>
        .form-box { width: 400px; margin: 50px auto; padding: 20px; border: 1px solid #ccc; }
        .form-item { margin: 10px 0; }
        label { display: inline-block; width: 100px; }
        input, textarea { width: 280px; padding: 8px; box-sizing: border-box; }
        button { padding: 8px 20px; background: #0088ff; color: white; border: none; cursor: pointer; }
        .back { display: block; margin-top: 20px; text-decoration: none; color: #666; }
    </style>
</head>
<body>
<div class="form-box">
    <h2>修改蔬菜</h2>
    <form action="/admin/vegetable/update" method="post">
        <input type="hidden" name="id" value="${vegetable.id}">
        <div class="form-item">
            <label>蔬菜名称：</label>
            <input type="text" name="name" value="${vegetable.name}" required>
        </div>
        <div class="form-item">
            <label>价格：</label>
            <input type="number" step="0.01" name="price" value="${vegetable.price}" required>
        </div>
        <div class="form-item">
            <label>库存：</label>
            <input type="number" name="stock" value="${vegetable.stock}" required>
        </div>
        <div class="form-item">
            <label>描述：</label>
            <textarea name="description" rows="3">${vegetable.description}</textarea>
        </div>
        <div class="form-item">
            <label></label>
            <button type="submit">提交</button>
        </div>
    </form>
    <a href="/admin/vegetable/list" class="back">返回列表</a>
</div>
</body>
</html>