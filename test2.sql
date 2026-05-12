# # 写出一条SQL语句，查询每个客户的所有订单并按照地址排序，要求输出的格式为：address client_name phone order_id
# select client.address,client.client_name,client.phone,clientorder.order_id
# from client join clientorder on client.client_id=clientorder.client_id;
# # 请写一条SQL语句，查询每个客户订购的图书总价。要求输出格式为：client_name total_price
# select `order`.order_id,`order`.book_id,book.price from `order`
# join book on `order`.book_id=book.book_id;
# select y1.client_name,sum(y2.price) as total_price
# from(select client.address,client.client_name,client.phone,clientorder.order_id
#      from client join clientorder on client.client_id=clientorder.client_id)y1 join
# (select `order`.order_id,`order`.book_id,book.price from `order`join book on `order`.book_id=book.book_id)y2
# on y1.order_id=y2.order_id group by client_name;
/*
第八题：
*/
-- 1. 学生表 student
# DROP TABLE IF EXISTS student;
# CREATE TABLE student(
#                         s_id INT,
#                         sname VARCHAR(255)
# );
#
# INSERT INTO student VALUES(1, '学生1');
# INSERT INTO student VALUES(2, '学生2');
# INSERT INTO student VALUES(3, '学生3');
# INSERT INTO student VALUES(4, '学生4');
#
# SELECT * FROM student;
#
# -- 2. 课程表 `class`（注意是反引号包裹，避免和关键字冲突）
# DROP TABLE IF EXISTS `class`;
# CREATE TABLE `class`(
#                         c_id VARCHAR(255),
#                         c_name VARCHAR(255)
# );
#
# INSERT INTO `class` VALUES('C1', 'java');
# INSERT INTO `class` VALUES('C2', 'oracle');
# INSERT INTO `class` VALUES('C3', 'mysql');
#
# SELECT * FROM `class`;
#
# -- 3. 选课成绩表 chosen_class
# DROP TABLE IF EXISTS chosen_class;
# CREATE TABLE chosen_class(
#                              id INT,
#                              s_id INT,
#                              c_id VARCHAR(255),
#                              grade INT
# );
#
# INSERT INTO chosen_class VALUES(1, 1, 'C1', 66);
# INSERT INTO chosen_class VALUES(2, 2, 'C1', 77);
# INSERT INTO chosen_class VALUES(3, 3, 'C2', 88);
# INSERT INTO chosen_class VALUES(4, 3, 'C3', 99);
# INSERT INTO chosen_class VALUES(5, 3, 'C1', 22);
# INSERT INTO chosen_class VALUES(7, 4, 'C2', 33);
# INSERT INTO chosen_class VALUES(8, 4, 'C3', 56);
#
# SELECT * FROM chosen_class;
# 没有选修课程编号为c1的学生的姓名
# select chosen_class.s_id from chosen_class where c_id='c1';
# select distinct  student.sname from student join chosen_class on student.s_id=chosen_class.s_id
# where student.s_id not in(select chosen_class.s_id from chosen_class where c_id='c1');
# 列出每门课程名称和平均成绩，并按照成绩进行排序
# select class.c_name,avg(chosen_class.grade) as avggrade from class join chosen_class
# on class.c_id=chosen_class.c_id group by c_name order by avggrade
# 选了两门课以上的学生姓名：
# select chosen_class.s_id,count(chosen_class.c_id) as kcs from chosen_class group by s_id having kcs>2;
# select student.sname from student
# where s_id in(select chosen_class.s_id from chosen_class group by s_id having count(chosen_class.c_id) >2);
/*
第九题
*/
# drop table if exists t_temp;
# create table t_temp(
#                        year int,
#                        season varchar(255),
#                        count int
# );
# insert into t_temp values(2010,'一季度',100);
# insert into t_temp values(2010,'二季度',200);
# insert into t_temp values(2010,'三季度',300);
# insert into t_temp values(2010,'四季度',400);
# insert into t_temp values(2011,'一季度',150);
# insert into t_temp values(2011,'二季度',250);
# insert into t_temp values(2011,'三季度',350);
# insert into t_temp values(2011,'四季度',450);
# select * from t_temp;
# 要求使用行专列方式完成数据的透视操作
# select t_temp.year,max(case t_temp.season when '一季度' then t_temp.count else 0 end) as '一季度',
#        max(case t_temp.season when '二季度' then t_temp.count else 0 end) as '二季度',
#        max(case t_temp.season when '三季度' then t_temp.count else 0 end )as '三季度',
#        max(case t_temp.season when '四季度' then t_temp.count else 0 end )as '四季度'
# from t_temp group by year;
# select empno,ename,sal from emp;
# select empno,ename,sal,(lag(sal) over (order by sal asc ))as pre_sal from emp;
# select empno,ename,sal,(lead(sal) over (order by sal asc)) as next_sal from emp;
# select empno,ename,sal,(lead(sal) over (order by sal asc)) as next_sal,
#        (row_number() over (order by sal desc )) as rownu from emp;
/*
第十题
*/
# drop table if exists t;
# create table t(
#                   A int
# );
# insert into t values(1);
# insert into t values(2);
# insert into t values(3);
# insert into t values(5);
# insert into t values(6);
# insert into t values(7);
# insert into t values(8);
# insert into t values(10);
# select * from t;
# select t.A,(row_number() over (order by A)) as numa from t where A in(1,5,10);
# select t.A,(row_number() over (order by A)) as numb from t where A in(3,8,10);
# select y1.A,y2.A from(select t.A,(row_number() over (order by A)) as numa from t where A in(1,5,10))y1
# join (select t.A,(row_number() over (order by A)) as numb from t where A in(3,8,10))y2
# on y1.numa=y2.numb
# # 创建第一个存储过程
# create procedure p1()
# begin
#     select empno,ename,sal from emp;
# end;
# # 调用存储过程p1()
# call p1();
# # 删除存储过程
# drop procedure if exists p1;
# 查看创建存储过程的语句
# show create table emp;
# show create procedure p1;
# desc information_schema.ROUTINES;
# select SPECIFIC_NAME,ROUTINE_SCHEMA from information_schema.ROUTINES where ROUTINE_NAME='p1';
# 查看所有的系统变量
# show variables;
# show global variables;
# # 模糊查询
# show variables like '%char%';
# show variables like '%auto%';
# select @@autocommit;
# select @@session.autocommit;
# select @@global.autocommit;
# # 将当前的自动提交机制关闭
# set autocommit =0;
# set session autocommit =1;
# 定义用户变量赋值
# set @name='jackson';
# set @age :=20;
# set @gender :='男',@address :='北京朝阳';
# # 读取变量的值
# select @name,@age,@gender,@address;
# # 定义变量，给变量赋值，直接读取变量的值
# select @email :='jackson@123.com';
# select @email;
# # 将查询结果赋值给变量
# select sal into @sal from emp where ename='史密斯';
# select @sal
# 在存储的过程中声明局部变量，给局部变量赋值，读取局部变量的值
# drop procedure if exists p1;
# create procedure p1()
# begin
#     #     声明局部变量
#     declare emp_count int default 0;
#     declare sal double(10, 2) default 0.0;
# # 给变量赋值
#     select count(*) into emp_count from emp;
#     set sal :=800.0;
# #     读取变量的值
#     select emp_count;
#     select sal;
# end;
# call p1();
# select @emp_count,@sal;
# 案例：员工月薪：sal，超过10000的属于‘高收入’，6000到10000的属于‘中收入’，少于6000的属于低收入
# drop procedure if exists p1;
# create procedure p1()
# begin
#     declare sal int default 0;
#     declare grade varchar(20);
#     set sal := 7000;
#     if sal > 10000 then
#         set grade := '高收入';
#     elseif sal > 6000 then
#         set grade := '中收入';
#     else
#         set grade :='低收入';
#     end if;
# end;
# 员工月薪sal,超过10000的属于高收入，6000到10000的属于中等收入，少于6000的属于低收入
drop procedure if exists p1;
create procedure p1(in sal int,out grade varchar(20))
begin
if(sal>10000) then
    set grade :='高收入';
elseif(sal>6000) then
    set grade='中收入';
else
    set grade='低收入';
end if;
end;
call p1(17000,@grade);
select @grade;