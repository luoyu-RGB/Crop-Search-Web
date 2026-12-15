# Railway 部署

此方案在同一个 Railway 项目中运行本项目的 Docker Web 服务和 MySQL 服务。Railway Free 计划目前列出每月 5 美元用量额度、最多 3 个服务和每服务 0.5 GB 的持久卷。服务空闲时会休眠，额度用完后服务会暂停。免费计划、休眠和存储规则可能调整，部署前请查看 [Railway Free Plan](https://docs.railway.com/pricing/free-plan)。

## 1. 创建 Railway 项目

1. 打开 [Railway](https://railway.com/) 并创建项目。
2. 选择从 GitHub 部署，连接 `luoyu-RGB/Crop-Search-Web` 仓库。
3. 选择包含最新改动的 `master` 分支。Railway 会使用根目录的 `Dockerfile`。
4. 在项目中添加 **MySQL** 服务。确认服务已使用持久卷。

本项目容器会读取平台提供的 `PORT`，Tomcat 会绑定 Railway 分配的端口。健康检查路径为 `/health`。

## 2. 初始化 MySQL

在 MySQL 服务的 Variables 页面确认用户名、密码、主机和端口变量。Railway 官方 MySQL 模板通常使用 `MYSQLUSER`、`MYSQLPASSWORD`、`MYSQLHOST` 和 `MYSQLPORT`。项目的 `database/schema.sql` 会创建并切换到 `crop_knowledge` 数据库，因此应用连接 URL 应明确使用这个库名，不要直接套用模板的默认 `MYSQLDATABASE` 值，除非它也正好是 `crop_knowledge`。

通过 MySQL Workbench 连接 Railway 给出的公网 TCP 地址和端口，按顺序导入项目文件：

```text
database/schema.sql
database/seed-crops.sql
database/seed-chemistry.sql
database/seed.sql
database/approve-initial-crops.sql
```

导入完成后可关闭 MySQL 公网 TCP Proxy，应用服务通过 Railway 内部网络连接数据库。已有旧数据库时，按照 `database/README.md` 执行邮箱登录迁移和其他增量脚本。

## 3. 配置 Web 服务变量

在 Java Web 服务的 Variables 页面添加以下值。`${{MySQL...}}` 中的 `MySQL` 必须替换成 Railway 项目中实际显示的数据库服务名称。请使用 Railway 的变量插入控件创建这些引用。如果你把 SQL 脚本导入了另一个数据库，则 URL 最后一段必须改成那个实际库名。

```text
CROP_DB_URL=jdbc:mysql://${{MySQL.MYSQLHOST}}:${{MySQL.MYSQLPORT}}/crop_knowledge?useUnicode=true&characterEncoding=UTF-8&serverTimezone=UTC
CROP_DB_USER=${{MySQL.MYSQLUSER}}
CROP_DB_PASSWORD=${{MySQL.MYSQLPASSWORD}}
CROP_UPLOAD_DIR=/tmp/crop-uploads
CROP_FORCE_HTTPS=true
DEEPSEEK_API_KEY=你的 DeepSeek API Key
DEEPSEEK_BASE_URL=https://api.deepseek.com
DEEPSEEK_MODEL=deepseek-chat
```

将 `CROP_DB_PASSWORD` 和 `DEEPSEEK_API_KEY` 设置为 Secret。DeepSeek Key 只在使用 AI 功能时需要。

## 4. 验证和设置管理员

部署成功后，在 Railway 分配的 `*.up.railway.app` 域名后访问 `/health`。正常时返回 `{"status":"ok"}`。随后注册账号，通过 MySQL Workbench 将该邮箱设为管理员：

```sql
USE crop_knowledge;
UPDATE users SET role = 'ADMIN' WHERE email = 'YOUR_REGISTERED_EMAIL';
```

退出并重新登录即可进入管理后台。

## 免费计划限制

- Web 与 MySQL 的运行都会消耗每月额度。超出后服务暂停，下一计费周期恢复。
- Web 和 MySQL 共用 Free 的资源限制，单服务为 1 vCPU 和 512 MB 内存。应观察 Railway Usage 页中的实际消耗。
- 闲置服务会休眠，首次访问需要等待唤醒。
- MySQL 必须挂载 Railway 持久卷。数据库内容在应用容器重启时会保留。不要删除数据库服务或其卷。
- 管理员上传的图片放在 `/tmp/crop-uploads`，容器重启后可能丢失。初始图片随 WAR 打包。
- 计划仅提供平台分配的 `*.up.railway.app` 域名。DeepSeek API 使用量另行计费。
