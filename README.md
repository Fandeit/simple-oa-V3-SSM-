# SSM 简易 OA 办公系统

基于 Spring + SpringMVC + MyBatis 经典 SSM 架构实现的轻量化办公审批系统，包含登录认证、公告查看、工作申请、管理员审批等完整业务流程，附带登录拦截、角色权限校验等安全控制。

## 一、技术栈与运行环境

### 后端技术
- Spring 5.3.x：IoC 容器、依赖注入、事务管理
- SpringMVC：请求路由、控制器、视图解析
- MyBatis 3.5.x：ORM 数据访问，Mapper XML 映射
- MyBatis-Spring：Spring 与 MyBatis 整合
- Druid：数据库连接池
- MySQL 8.0：关系型数据库

### 前端技术
- JSP + JSTL：页面渲染与标签遍历
- 原生 HTML/CSS：响应式页面样式

### 开发与运行环境
- JDK 11
- Maven 3.8+
- Tomcat 9.0
- IntelliJ IDEA
- Windows / Linux 均可部署运行

## 二、功能模块

### 核心业务功能
1. **登录认证**
    - 账号密码校验登录
    - Session 保存登录状态
    - 退出登录销毁会话
2. **首页导航**
    - 展示当前登录用户名、角色
    - 顶部导航栏跳转各功能页面
3. **通知公告**
    - 公告列表按发布时间倒序展示
    - 公告标题、内容、发布时间完整展示
4. **工作申请（普通用户）**
    - 填写申请标题、申请理由提交单据
    - 自动记录当前登录申请人
5. **审批管理（管理员）**
    - 查看全部申请单据
    - 审批通过 / 驳回操作
    - 申请状态中文展示：待审批 / 已通过 / 已驳回

### 安全与交互优化
1. **登录拦截器**：未登录访问任何业务页面，自动跳转登录页
2. **角色权限校验**：普通用户无法访问管理员审批页面，自动拦截返回首页
3. **操作按钮控制**：已审批完成的单据隐藏通过/驳回按钮，避免重复操作
4. **状态筛选**：审批列表支持按「全部 / 待审批 / 已通过 / 已驳回」分类筛选
5. **时间格式化**：公告、申请时间统一显示为 `yyyy-MM-dd HH:mm` 格式
6. **编码统一**：全局 UTF-8 字符编码过滤器，中文无乱码

## 三、项目目录结构

```
ssm-oa
├── src
│   ├── main
│   │   ├── java/com/oa
│   │   │   ├── controller    控制层：请求路由、页面跳转
│   │   │   ├── service       业务层接口
│   │   │   │   └── impl      业务层实现类
│   │   │   ├── dao           数据访问层接口
│   │   │   ├── entity        实体类：User、Notice、Apply
│   │   │   └── interceptor  登录拦截器与权限校验
│   │   └── resources
│   │       ├── mapper        MyBatis Mapper XML
│   │       ├── applicationContext.xml  Spring 核心配置
│   │       ├── spring-mvc.xml          SpringMVC 配置
│   │       └── db.properties           数据库连接配置
│   └── main/webapp
│       └── WEB-INF
│           └── jsp            所有 JSP 页面
├── pom.xml                    Maven 依赖配置
└── README.md                  项目说明文档
```



## 四、数据库初始化

### 1. 创建数据库
登录 MySQL 后执行：
```sql
CREATE DATABASE ssm_oa DEFAULT CHARACTER SET utf8mb4;
USE ssm_oa;

    
### 2. 创建数据表

### 用户表
CREATE TABLE sys_user (
    id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(100) NOT NULL,
    name VARCHAR(50),
    role VARCHAR(20) DEFAULT 'user'
);


### 公告表
CREATE TABLE notice (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100) NOT NULL,
    content TEXT,
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP
);

### 申请表
CREATE TABLE apply (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100) NOT NULL,
    reason TEXT,
    applicant_username VARCHAR(50),
    status VARCHAR(20) DEFAULT 'pending',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP
);


### 3. 创建测试账号
管理员账号（拥有审批权限）
INSERT INTO sys_user(username, password, name, role)
VALUES ('admin', '123456', '管理员', 'admin');

普通用户账号（仅查看公告、发起申请）
INSERT INTO sys_user(username, password, name, role)
VALUES ('user', '123456', '普通用户', 'user');

如需新增其他账号，复制上面 INSERT 语句，修改 `username`、`name` 即可；`role` 填 `admin` 为管理员，填 `user` 为普通用户。

## 五、本地部署运行步骤

### 1. 修改数据库连接配置

打开 `src/main/resources/db.properties`，按自己的数据库环境修改：
jdbc.driver=com.mysql.cj.jdbc.Driver
# 修改为自己的数据库 IP、端口、库名
jdbc.url=jdbc:mysql://127.0.0.1:3306/ssm_oa?useUnicode=true&characterEncoding=utf8&serverTimezone=GMT%2B8
# 数据库用户名
jdbc.username=root
# 数据库密码
jdbc.password=你的数据库密码

### 2. Maven 加载依赖

IDEA 右侧 Maven 面板点击刷新，等待所有依赖下载完成；确保 JDK 版本为 11。

### 3. 配置 Tomcat 部署

1. 添加 Tomcat 9 本地服务器配置
2. 部署工件选择 `ssm-oa:war exploded`
3. 应用上下文路径设置为 `/ssm-oa`

### 4. 启动访问

启动 Tomcat，浏览器访问：
http://localhost:8080/ssm-oa/login


## 六、测试账号说明

表格

| 角色     | 账号  | 密码    | 权限                      |
| 管理员   | admin | 123456  | 公告查看、发起申请、审批管理 |
| 普通用户 | user   | 123456 | 公告查看、发起申请，无审批入口 |