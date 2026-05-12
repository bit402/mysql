# show global status like 'com_select';
# show global status like 'com_insert';
# show global status like 'com_update';
# show global status like 'com_delete';
# show global status like 'com_______';
# 慢查询日志：默认情况下慢查询日志是关闭的，查看慢查询日志功能是否开启：
# show global variables like 'slow_query_log';
# 查看当前数据库是否支持profile操作
# select @@have_profiling;
# # 查看profiling开关是否开启
# select @@profiling;
# show profiles可以通过它查看所有的select语句的好耗时情况（是所有的select语句的耗时情况）
# select empno,ename from emp;
# select empno,ename from emp where empno=7369;
# select count(*) from emp;
# show profiles ;
# 查看某个sql语句在执行过程中，每个阶段的耗时情况：
# show profile for query 1;
# 也可以查看整个执行过程中cpu的耗时占用情况
# show profile cpu for query 19;
# 查看某个select语句的执行计划：
explain select * from emp where empno=7369;