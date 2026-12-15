<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="com.cropknowledge.web.Html" %>
<%
    String root = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="zh-CN">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>注册 · 作物知识库</title>
        <link rel="stylesheet" href="<%= root %>/assets/site.css?v=20261215">
    </head>
    <body>
        <a class="skip-link" href="#main">跳到主要内容</a>
        <%@ include file="/WEB-INF/views/_header.jspf" %>
        <main id="main" class="auth-shell">
            <aside class="auth-aside">
                <p class="eyebrow">CROP KNOWLEDGE BASE</p>
                <h2>一次注册，<br>开始检索整套作物资料</h2>
                <p>账户用于保存检索条件与最近搜索记录，管理员账号还可以维护作物资料与图片。</p>
                <ul class="aside-list">
                    <li>用户名可重复，邮箱用于登录且必须唯一</li>
                    <li>密码以随机盐 PBKDF2 哈希保存</li>
                    <li>普通账号默认只能查看已审核资料</li>
                </ul>
                <p class="aside-note">忘记密码暂不支持自助重置，请先确认邮箱填写无误。</p>
            </aside>
            <section class="auth-panel">
                <form class="auth-form" method="post" action="<%= root %>/register" id="registerForm">
                    <input type="hidden" name="_csrf" value="<%= Html.escape(com.cropknowledge.web.Csrf.token(request)) %>">
                    <h1>创建账户</h1>
                    <p class="subtle">用户名可与他人重复，邮箱用于登录且必须唯一</p>
                    <% if (request.getAttribute("error") != null) { %>
                        <p class="error" role="alert"><%= Html.escape(request.getAttribute("error")) %></p>
                    <% } %>
                    <label>
                        用户名
                        <input name="username" required minlength="3" maxlength="30" pattern="[A-Za-z0-9_]+" autocomplete="username"
                               value="<%= Html.escape(request.getParameter("username")) %>">
                    </label>
                    <label>
                        邮箱
                        <input name="email" type="email" required maxlength="100" autocomplete="email"
                               value="<%= Html.escape(request.getParameter("email")) %>">
                    </label>
                    <label>
                        密码
                        <input name="password" type="password" required minlength="8" maxlength="128" autocomplete="new-password">
                    </label>
                    <label>
                        确认密码
                        <input name="confirmPassword" type="password" required minlength="8" maxlength="128" autocomplete="new-password">
                    </label>
                    <p class="error" id="formError" role="alert" hidden></p>
                    <button class="button" type="submit">注册</button>
                    <p class="form-footer">已有账户？
                        <a href="<%= root %>/login">登录</a>
                    </p>
                </form>
            </section>
        </main>
        <%@ include file="/WEB-INF/views/_footer.jspf" %>
        <script src="<%= root %>/assets/auth.js"></script>
    </body>
</html>
