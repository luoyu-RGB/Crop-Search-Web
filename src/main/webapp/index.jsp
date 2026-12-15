<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    String root = request.getContextPath();
    boolean loggedIn = session.getAttribute("userId") != null;
%>
<!DOCTYPE html>
<html lang="zh-CN">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width,initial-scale=1">
        <meta name="description" content="作物知识库：作物资料查询与 AI 辅助问答平台">
        <title>作物知识库 · 作物资料查询与 AI 问答</title>
        <link rel="stylesheet" href="<%= root %>/assets/site.css?v=20261210">
    </head>
    <body>
        <a class="skip-link" href="#main">跳到主要内容</a>
        <%@ include file="/WEB-INF/views/_header.jspf" %>
        <main id="main" class="page home-page">
            <section class="hero">
                <div class="hero-copy">
                    <p class="eyebrow">CROP KNOWLEDGE BASE</p>
                    <h1>作物知识库</h1>
                    <p class="hero-lede">作物资料查询与 AI 辅助问答平台。资料整理自《课程设计资料》PDF，逐页保留来源，支持名称检索、组合筛选与油脂指标查询。</p>
                    <div class="hero-actions">
                        <% if (!loggedIn) { %>
                            <a class="button" href="<%= root %>/register">创建账户</a>
                            <a class="button ghost" href="<%= root %>/login">已有账户，登录</a>
                        <% } else { %>
                            <a class="button" href="<%= root %>/search">开始查询</a>
                            <a class="button ghost" href="<%= root %>/assistant">打开 AI 问答</a>
                        <% } %>
                    </div>
                    <ul class="hero-facts">
                        <li>中文名 / 英文名 / 拉丁学名 / 别名</li>
                        <li>科属 · 特征 · 分布 · 栽培 · 用途</li>
                        <li>含油率 · 碘值 · 酸值 · 皂化值</li>
                    </ul>
                </div>
                <div class="hero-art" aria-hidden="true">
                    <svg viewBox="0 0 400 400" fill="none" xmlns="http://www.w3.org/2000/svg">
                        <circle cx="200" cy="200" r="182" stroke="#d7e2d3"/>
                        <circle cx="200" cy="200" r="139" stroke="#e3eade" stroke-dasharray="1 9" stroke-linecap="round"/>
                        <path d="M200 352V112" stroke="#12523a" stroke-width="1.6" stroke-linecap="round"/>
                        <g stroke="#12523a" stroke-width="1.35" stroke-linejoin="round">
                            <path d="M200 286c-26-6-45-25-50-52 27 7 45 26 50 52Z" fill="#e6efe0"/>
                            <path d="M200 286c26-6 45-25 50-52-27 7-45 26-50 52Z" fill="#f2f6ec"/>
                            <path d="M200 230c-26-6-45-25-50-52 27 7 45 26 50 52Z" fill="#e6efe0"/>
                            <path d="M200 230c26-6 45-25 50-52-27 7-45 26-50 52Z" fill="#f2f6ec"/>
                            <path d="M200 174c-20-5-35-20-39-41 21 6 35 21 39 41Z" fill="#e6efe0"/>
                            <path d="M200 174c20-5 35-20 39-41-21 6-35 21-39 41Z" fill="#f2f6ec"/>
                        </g>
                        <circle cx="200" cy="96" r="17" fill="#12523a" fill-opacity=".12"/>
                        <circle cx="200" cy="96" r="7" fill="#12523a" fill-opacity=".45"/>
                        <path d="M92 318h216" stroke="#ccdcca" stroke-dasharray="2 7" stroke-linecap="round"/>
                    </svg>
                </div>
            </section>

            <section class="feature-grid" aria-label="平台能力">
                <article class="feature-card">
                    <span class="feature-index">01 / SEARCH</span>
                    <h2>按名称检索</h2>
                    <p>输入中文名、英文名、拉丁学名或别名，快速定位作物资料，并可直接进入详情页查看原始来源页码。</p>
                </article>
                <article class="feature-card">
                    <span class="feature-index">02 / FILTER</span>
                    <h2>组合筛选</h2>
                    <p>按科属、特征、分布、栽培和用途组合筛选，并用含油率、碘值、酸值、皂化值等数值范围缩小结果。</p>
                </article>
                <article class="feature-card">
                    <span class="feature-index">03 / ASK</span>
                    <h2>AI 辅助问答</h2>
                    <p>优先参考已审核作物资料回答；资料未覆盖时改用联网搜索，并列出网页来源供核对。</p>
                </article>
            </section>

            <section class="cta-band">
                <div>
                    <p class="eyebrow">GET STARTED</p>
                    <h2><%= loggedIn ? "继续查询已审核资料" : "登录后查询已审核资料" %></h2>
                    <p>普通用户只能检索已审核资料；AI 与 OCR 建议不会自动写入作物资料表。</p>
                </div>
                <% if (loggedIn) { %>
                    <a class="button" href="<%= root %>/search">开始查询</a>
                <% } else { %>
                    <a class="button" href="<%= root %>/register">创建账户</a>
                <% } %>
            </section>
        </main>
        <%@ include file="/WEB-INF/views/_footer.jspf" %>
    </body>
</html>
