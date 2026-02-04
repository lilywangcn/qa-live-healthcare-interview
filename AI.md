1)帮我实现：给web端的首页添加中英文切换能力，在页面右上角添加语言切换下拉菜单，在用户选择 **中文/English**
选项时动态切换页面显示内容到对应语言。中英文语言资源文件需要保存在 `web/qa-web/src/locales` 目录中。
只需要处理首页本身含Home.vue，AppHeader.vue,AppFooter.vue的所有中文可以切换到英文，无需处理其他页面。

2）当前应用的数据全部使用json文件的方式在前端项目中存储，请将医生相关的数据doctor-user-list.json使用mysql数据库存储。具体要求如下：
- 创建 docker-compose.yml 用于创建mysql数据库，并挂接phpmyadmin作为数据库服务器管理界面
-
3）在 qa-service-user 服务中创建可以支持前端 [医生页面](web/qa-web/src/views/Doctors.vue) 显示医生列表所需要的api.
数据库脚本：/Users/lilycn/Downloads/vue/qa-live-healthcare-interview/db/init/01-create-tables.sql。 数据库ip：localhost:3306, 用户名：root，
密码是空字符串。需要自动创建controller，service，dao层 spring jdbc连接以及查询sql。

4）把http://localhost:8080/api/doctors 用于 web/qa-web/src/views/Doctors.vue 动态获取医生列表替换 store.state.doctors

5) 解决访问从vue前端访问http://localhost:8080/api/doctors跨域问题,修改后端代码

6）使用 curl 构建对于医生列表页面的 api (http://localhost:8080/api/doctors)的测试用例脚本 ,
提供 API_TEST.md 用于说明以上 api 测试的执行
7）生成 /docs/api.md 文档，用于对 qa-service-user 服务中的所有api测试进行说明
