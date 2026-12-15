<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="com.cropknowledge.web.Html,com.cropknowledge.web.SearchHistoryFormatter,com.cropknowledge.model.SearchRecord,java.util.List" %>
<%
    String root = request.getContextPath();
    List<SearchRecord> searchRecords = (List<SearchRecord>) request.getAttribute("searchRecords");
    String accountName = String.valueOf(session.getAttribute("username") == null ? "" : session.getAttribute("username"));
    String accountInitial = accountName.isEmpty() ? "·" : accountName.substring(0, 1).toUpperCase();
    boolean accountIsAdmin = "ADMIN".equals(session.getAttribute("role"));
%>
<!DOCTYPE html>
<html lang="zh-CN">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>我的账户 · 作物知识库</title>
        <link rel="stylesheet" href="<%= root %>/assets/site.css?v=20261210">
    </head>
    <body>
        <a class="skip-link" href="#main">跳到主要内容</a>
        <%@ include file="/WEB-INF/views/_header.jspf" %>
        <main id="main" class="page account-page">
            <header class="page-head">
                <div class="account-id">
                    <span class="avatar big" aria-hidden="true"><%= Html.escape(accountInitial) %></span>
                    <div>
                        <p class="eyebrow">ACCOUNT</p>
                        <h1>我的账户</h1>
                        <p>你好，<%= Html.escape(accountName) %></p>
                    </div>
                </div>
                <% if (accountIsAdmin) { %>
                    <span class="role-chip">管理员</span>
                <% } %>
            </header>

            <div class="quick-grid">
                <a class="quick-card" href="<%= root %>/search">
                    <span class="quick-icon" aria-hidden="true">
                        <svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
                            <circle cx="10.5" cy="10.5" r="6.5" stroke="currentColor" stroke-width="1.7"/>
                            <path d="M15.4 15.4 20 20" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/>
                        </svg>
                    </span>
                    <h2>作物资料</h2>
                    <p>按名称、科属、用途和检测数据查找资料。</p>
                    <span class="quick-action">开始查询 <span aria-hidden="true">→</span></span>
                </a>
                <a class="quick-card" href="<%= root %>/assistant">
                    <span class="quick-icon" aria-hidden="true">
                        <svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
                            <path d="M12 3.5 13.7 9l5.5 1.7-5.5 1.7L12 18l-1.7-5.6L4.8 10.7 10.3 9 12 3.5Z" stroke="currentColor" stroke-width="1.6" stroke-linejoin="round"/>
                            <path d="M18.5 16.5 19.2 19l2.3.7-2.3.8-.7 2.4" stroke="currentColor" stroke-width="1.4" stroke-linecap="round" stroke-linejoin="round" opacity=".55"/>
                        </svg>
                    </span>
                    <h2>AI 问答</h2>
                    <p>优先参考已审核资料生成回答，并标注来源链接。</p>
                    <span class="quick-action">打开问答 <span aria-hidden="true">→</span></span>
                </a>
            </div>

            <section class="panel search-history">
                <div class="panel-head">
                    <h2>最近搜索</h2>
                    <span class="panel-meta"><%= searchRecords == null ? 0 : searchRecords.size() %> 条记录</span>
                </div>
                <% if (searchRecords == null || searchRecords.isEmpty()) { %>
                    <p class="subtle" style="margin-top:12px">还没有搜索记录。</p>
                <% } else { %>
                    <ul>
                        <% int visibleSearchCount = 0; %>
                        <% for (SearchRecord record : searchRecords) { %>
                            <% String displayQuery = SearchHistoryFormatter.display(record.queryText); %>
                            <% if (!displayQuery.isEmpty()) { visibleSearchCount++; %>
                            <li><span><%= Html.escape(displayQuery) %></span><small><%= record.resultCount %> 条结果</small></li>
                            <% } %>
                        <% } %>
                        <% if (visibleSearchCount == 0) { %><li class="search-history-empty">还没有有效的搜索记录。</li><% } %>
                    </ul>
                <% } %>
            </section>
        </main>
        <%@ include file="/WEB-INF/views/_footer.jspf" %>
    </body>
</html>
