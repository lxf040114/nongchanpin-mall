# 农产品电商平台（微信小程序）

> 基于 **微信小程序 + Spring Boot** 的农产品电商平台，本科毕业设计项目。

一个面向农产品交易的电商平台，用户可浏览和购买农产品、管理购物车与订单、参与社区论坛、在线聊天、账户充值等；同时提供商家端与后台管理系统。

---

## 功能模块

| 模块 | 说明 |
| --- | --- |
| 用户系统 | 注册 / 登录 / 忘记密码 / 个人中心 / 资料编辑 |
| 商品交易 | 农产品浏览、分类、搜索、购物车、下单、订单管理、物流查询 |
| 收货地址 | 地址增删改查、默认地址 |
| 社区论坛 | 发帖、回帖、我的帖子、帖子管理 |
| 在线聊天 | 好友列表、即时聊天、消息记录 |
| 账户充值 | 余额充值、支付确认、充值记录 |
| 商家模块 | 商家入驻、商品发布 |
| 后台管理 | Vue 管理后台（数据看板、商品/订单/用户管理） |

---

## 技术栈

| 层 | 技术 |
| --- | --- |
| 小程序前端 | uni-app（编译为微信小程序，mp-weixin） |
| 管理后台 | Vue 2 + Element UI + Vuex + Vue Router + ECharts |
| 后端 | Spring Boot 2.2.2 + MyBatis-Plus 2.3 + Shiro 1.3.2 |
| 数据库 | MySQL 5.7+ |
| 其他 | HanLP（中文分词）、阿里云短信、WebSocket |

---

## 项目结构

```
├── mp-weixin/                    # 微信小程序前端（uni-app 编译产物）
│   ├── pages/                    # 页面（首页/购物车/订单/论坛/聊天等）
│   ├── components/               # 组件
│   └── app.json                  # 小程序配置
│
└── springbootve5iydcc/           # Spring Boot 后端
    ├── src/main/java/com/        # 后端源码
    │   ├── controller/           # 控制层
    │   ├── service/              # 业务层
    │   ├── dao/                  # 数据访问层
    │   ├── entity/               # 实体类
    │   ├── config/               # 配置（拦截器、MyBatis-Plus）
    │   └── ws/                   # WebSocket
    ├── src/main/resources/
    │   ├── admin/                # Vue 管理后台（源码 + 编译产物 dist）
    │   ├── front/                # H5 端前端资源
    │   ├── mapper/               # MyBatis 映射文件
    │   ├── static/upload/        # 上传文件
    │   └── application.yml       # 后端配置
    ├── db/springbootve5iydcc.sql # 数据库初始化脚本
    └── pom.xml                   # Maven 依赖
```

---

## 快速开始

### 环境要求

- JDK 1.8
- Maven 3.6+
- MySQL 5.7+
- 微信开发者工具
- Node.js（如需重新构建管理后台）

### 1. 初始化数据库

```bash
mysql -u root -p < springbootve5iydcc/db/springbootve5iydcc.sql
```

### 2. 启动后端

修改 `springbootve5iydcc/src/main/resources/application.yml` 中的数据库连接信息（默认用户名 `root`、密码 `123456`）：

```bash
cd springbootve5iydcc
mvn spring-boot:run
```

启动后访问：`http://localhost:8080/springbootve5iydcc`

### 3. 运行小程序前端

1. 打开微信开发者工具，导入 `mp-weixin/` 目录
2. 在 `mp-weixin/project.config.json` 中确认 `appid`（当前为测试号，需替换为自己的 AppID）
3. 编译预览

### 4. 运行管理后台

管理后台编译产物已内置在 `springbootve5iydcc/src/main/resources/admin/dist/`，随后端一起启动即可访问。如需二次开发：

```bash
cd springbootve5iydcc/src/main/resources/admin
npm install
npm run serve
```

---

## 注意事项

- `application.yml` 中的数据库密码（`123456`）为本地开发默认值，上线或公开前请务必修改。
- 小程序 `appid` 为测试号，正式发布请替换为自己的 AppID，并妥善保管 AppSecret（切勿提交到仓库）。
- 管理后台的 `dist/` 为编译产物，直接运行后端即可使用；重新构建后需将产物放回该目录。
