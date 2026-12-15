<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="java.util.*,com.cropknowledge.model.Crop,com.cropknowledge.web.Html" %>
<%
    String root = request.getContextPath();
    List<Crop> crops = (List<Crop>) request.getAttribute("crops");
    String status = request.getParameter("status");
%>
<!DOCTYPE html>
<html lang="zh-CN">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width,initial-scale=1">
        <title>管理员后台 · 作物资料</title>
        <link rel="stylesheet" href="<%= root %>/assets/site.css?v=20261215">
        <link rel="stylesheet" href="<%= root %>/assets/admin.css?v=20261215">
    </head>
    <body>
        <a class="skip-link" href="#main">跳到主要内容</a>
        <%@ include file="/WEB-INF/views/_header.jspf" %>
        <main id="main" class="page admin-page">
            <header class="page-head">
                <div>
                    <p class="eyebrow">ADMINISTRATION</p>
                    <h1>资料维护</h1>
                    <p>管理作物资料、审核状态、样品检测数据和图片。</p>
                </div>
                <div class="head-actions">
                    <a class="button" href="<%= root %>/admin/crops/edit">新增作物</a>
                    <a class="button ghost" href="<%= root %>/admin/ai-suggest">OCR 建议</a>
                </div>
            </header>

            <section class="admin-toolbar">
                <form method="get" action="<%= root %>/admin/crops">
                    <input name="name" value="<%= Html.escape(request.getParameter("name")) %>" placeholder="按作物名称搜索" aria-label="按作物名称搜索">
                    <select name="status" aria-label="审核状态">
                        <option value="ALL">全部状态</option>
                        <% for (String option : new String[]{"DRAFT", "PENDING", "APPROVED", "REJECTED"}) {
                               String optionLabel = "APPROVED".equals(option) ? "已发布"
                                   : "PENDING".equals(option) ? "待审核"
                                   : "DRAFT".equals(option) ? "草稿" : "已驳回";
                        %>
                            <option value="<%= option %>" <%= option.equals(status) ? "selected" : "" %>><%= optionLabel %></option>
                        <% } %>
                    </select>
                    <button class="button small" type="submit">筛选</button>
                </form>
            </section>

            <% if (crops == null || crops.isEmpty()) { %>
                <div class="empty-state">
                    没有符合条件的资料。
                </div>
            <% } else { %>
                <div class="table-scroll">
                    <table class="admin-table">
                        <thead>
                            <tr>
                                <th>作物</th>
                                <th>学名</th>
                                <th>科属</th>
                                <th>状态</th>
                                <th>来源页</th>
                                <th>操作</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% for (Crop crop : crops) {
                                   String reviewStatus = crop.reviewStatus;
                                   String reviewLabel = "APPROVED".equals(reviewStatus) ? "已发布"
                                       : "PENDING".equals(reviewStatus) ? "待审核"
                                       : "DRAFT".equals(reviewStatus) ? "草稿"
                                       : "REJECTED".equals(reviewStatus) ? "已驳回" : reviewStatus;
                            %>
                                <tr>
                                    <td><strong><%= Html.escape(crop.chineseName) %></strong></td>
                                    <td><%= Html.escape(crop.latinName) %></td>
                                    <td><%= Html.escape(crop.family) %> / <%= Html.escape(crop.genus) %></td>
                                    <td><span class="status status-<%= Html.escape(reviewStatus) %>" title="<%= Html.escape(reviewStatus) %>"><%= Html.escape(reviewLabel) %></span></td>
                                    <td><%= crop.sourcePage == 0 ? "—" : crop.sourcePage %></td>
                                    <td><a class="button small ghost" href="<%= root %>/admin/crops/edit?id=<%= crop.id %>">编辑</a></td>
                                </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>
            <% } %>
        </main>
        <%@ include file="/WEB-INF/views/_footer.jspf" %>
    </body>
</html>
