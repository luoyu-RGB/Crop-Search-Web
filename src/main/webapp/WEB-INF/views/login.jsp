<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="com.cropknowledge.web.Html" %>
<%
    String root = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="zh-CN">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>登录 · 作物知识库</title>
        <link rel="stylesheet" href="<%= root %>/assets/site.css?v=20261215">
    </head>
    <body>
        <a class="skip-link" href="#main">跳到主要内容</a>
        <%@ include file="/WEB-INF/views/_header.jspf" %>
        <main id="main" class="auth-shell">
            <aside class="auth-aside">
                <p class="eyebrow">CROP KNOWLEDGE BASE</p>
                <h2>把植物资料整理成<br>可检索、可追溯的知识</h2>
                <p>按名称与字段组合检索，保留 PDF 来源页码，并用 AI 生成带来源的辅助回答。</p>
                <ul class="aside-list">
                    <li>只有已审核资料会出现在检索结果中</li>
                    <li>支持科属、形态、分布与油脂指标筛选</li>
                    <li>AI 回答优先引用数据库中的作物资料</li>
                </ul>
                <p class="aside-note">资料整理自《课程设计资料》PDF，逐页保留出处，便于与原文核对。</p>
            </aside>
            <section class="auth-panel">
                <form class="auth-form" method="post" action="<%= root %>/login">
                    <input type="hidden" name="_csrf" value="<%= Html.escape(com.cropknowledge.web.Csrf.token(request)) %>">
                    <h1>登录</h1>
                    <p class="subtle">使用注册邮箱访问你的作物知识库账户</p>
                    <% if (request.getParameter("registered") != null) { %>
                        <p class="success">注册成功，请登录。</p>
                    <% } %>
                    <% if (request.getAttribute("error") != null) { %>
                        <p class="error" role="alert"><%= Html.escape(request.getAttribute("error")) %></p>
                    <% } %>
                    <label>
                        邮箱
                        <input name="email" type="email" required maxlength="100" autocomplete="email"
                               value="<%= Html.escape(request.getParameter("email")) %>">
                    </label>
                    <label>
                        密码
                        <input name="password" type="password" required autocomplete="current-password">
                    </label>
                    <button class="button" type="submit">登录</button>
                    <p class="form-footer">还没有账户？
                        <a href="<%= root %>/register">注册</a>
                    </p>
                </form>
            </section>
        </main>
        <%@ include file="/WEB-INF/views/_footer.jspf" %>
    </body>
</html>
