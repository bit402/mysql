# 请编写SQL语句，查询每个学生学校的名字，显示每个学生的姓名和学校的名
# desc t_student;
# desc t_school;
# select name,school_no from t_student;
# select name,sname from (select name,school_no from t_student) y1 join t_school y2 on y1.school_no=y2.sno;
/*
第一题
*/
# drop table if exists t_student;
# create table t_student(
#                           name varchar(255),
#                           kecheng varchar(255),
#                           fenshu double(3,1)
# );
# insert into t_student values('张三', '语文', 81);
# insert into t_student values('张三', '数学', 75);
# insert into t_student values('王五', '英语', 90);
# select * from t_student;
# 用一条sql语句查询出来每门课程都大于80分的学生姓名。
# select distinct name from t_student where fenshu<80;
# select distinct name from t_student where name not in (select distinct name from t_student where fenshu<80);
/*
第二题
*/
# drop table if exists g_cardapply;
# create table g_cardapply(
#                             g_applyno varchar(8) primary key,
#                             g_applydate varchar(255),
#                             g_state varchar(2)
# );
#
# insert into g_cardapply values(1, '2008-08-08', '01');
# insert into g_cardapply values(2, '2022-10-11', '01');
# insert into g_cardapply values(3, '2023-03-23', '01');
# insert into g_cardapply values(4, '2007-12-12', '02');
# insert into g_cardapply values(5, '2009-12-11', '02');
# select * from g_cardapply;
#
# drop table if exists g_cardapplydetail;
# create table g_cardapplydetail(
#                                   g_applyno varchar(8),
#                                   g_name varchar(8),
#                                   g_idcard varchar(30),
#                                   g_state varchar(2)
# );
#
# insert into g_cardapplydetail values('1', '张三', '440401430103082', '01');
# insert into g_cardapplydetail values('2', '张三', '440401430103082', '01');
# insert into g_cardapplydetail values('3', '张三', '440401430103082', '01');
# insert into g_cardapplydetail values('4', '李四', '440401430111111', '02');
# insert into g_cardapplydetail values('5', '王五', '440401430122222', '02');
# select * from g_cardapplydetail;
# 查询身份证号为：440401430103082的申请日期
# select g_applyno,g_idcard from g_cardapplydetail where g_idcard=440401430103082;
# select y1.g_applydate from g_cardapply y1 join
#     (select g_applyno,g_idcard from g_cardapplydetail where g_idcard=440401430103082) y2
# on y1.g_applyno=y2.g_applyno
# 查询同一个身份证号码有两条以上记录的身份证号码以及记录的个数
# select g_cardapplydetail.g_idcard,count(g_idcard) as cishu from g_cardapplydetail group by g_idcard
# having cishu>=2;
# 将身份证号码为：440401430103082的记录在两张表中的申请状态改为07。
# update g_cardapplydetail t1 join g_cardapply t2 on t1.g_applyno=t2.g_applyno
# set t1.g_state='07',t2.g_state='07' where g_idcard=440401430103082;
# 删除detail表中所有姓李的记录
# delete t1,t2 from g_cardapplydetail t1 join g_cardapply t2 on t1.g_applyno=t2.g_applyno
#              where g_name like '李%';
/*
第三题：
*/
# drop table if exists stuscore;
# create table stuscore(
#                          name varchar(255),
#                          subject varchar(255),
#                          score int,
#                          stuid int
# );
# insert into stuscore values('张三', '数学', 89, 1);
# insert into stuscore values('张三', '语文', 80, 1);
# insert into stuscore values('张三', '英语', 70, 1);
# insert into stuscore values('李四', '数学', 90, 2);
# insert into stuscore values('李四', '语文', 70, 2);
# insert into stuscore values('李四', '英语', 80, 2);
# select * from stuscore;
# 统计如下：课程不及格【0-59】的多少个，良【60-80】的多少个，优【81-100】的多少个。
# select count(score) as 不及格 from stuscore where score between 0 and 59;
# select count(score) as 良 from stuscore where score between 60 and 80;
# select count(score) as 优 from stuscore where score between 81 and 100;
# select case when score between 0 and 59 then '0-59'
# when score between 60 and 80 then '60-80'
# when stuscore.score between 81 and 100 then '81-100'
# else '其它' end
# as score_range,count(*)
# from stuscore group by score_range
# 计算科科及格的人的平均成绩
# select distinct name from stuscore where score<60;
# select name,avg(stuscore.score) as avgscore from stuscore
#     where name not in(select distinct name from stuscore where score<60)
# group by name;
/*
第四题：
*/
# drop table if exists WCMEmploy;
#
# create table WCMEmploy(
#                           no int,
#                           name varchar(255),
#                           dname varchar(255),
#                           job varchar(255),
#                           sal double(10,2)
# );
#
# insert into WCMEmploy values(1, '张三', 'A', '钳工', 1500);
# insert into WCMEmploy values(2, '李四', 'A', '钳工', 2800);
# insert into WCMEmploy values(3, '王五', 'A', '油漆工', 3000);
# insert into WCMEmploy values(4, '赵六', 'A', '水电工', 4500);
# insert into WCMEmploy values(5, '钱七', 'B', '钳工', 1800);
# insert into WCMEmploy values(6, '小毛', 'B', '钳工', 2600);
# insert into WCMEmploy values(7, '小明', 'B', '油漆工', 2800);
# insert into WCMEmploy values(8, '小刚', 'B', '水电工', 5000);
# insert into WCMEmploy values(9, '孙悟空', 'C', '油漆工', 6000);
# insert into WCMEmploy values(10, '猪八戒', 'C', '钳工', 2000);
# insert into WCMEmploy values(11, '沙和尚', 'C', '水电工', 5000);
# insert into WCMEmploy values(12, '武松', 'C', '钳工', 2000);
# insert into WCMEmploy values(13, '阮小七', 'D', '水电工', 5000);
# insert into WCMEmploy values(14, '哪吒', 'D', '油漆工', 2500);
# insert into WCMEmploy values(15, '三太子', 'D', '钳工', 3000);
# insert into WCMEmploy values(16, '龙王', 'D', '钳工', 4000);
# insert into WCMEmploy values(17, '露西', 'D', '钳工', 3300);
#
# select * from WCMEmploy;
# 请用一条SQL语句查询出不同部门中担任‘钳工’的职工的平均工资。
# select * from wcmemploy where job='钳工';
# select dname,avg(sal) as avgsal from (select * from wcmemploy where job='钳工') y1
# group by dname;
# 请用一条SQL语句查询出不同部门中担任‘钳工’的职工平均工资高于2000的部门。
# select dname from(select dname,avg(sal) as avgsal from (select * from wcmemploy where job='钳工') y1
#                                                   group by dname)y2 where avgsal>2000;
/*
第五题：
*/
# drop table if exists Employee;
# create table Employee(
#                          `person-name` varchar(255) primary key,
#                          street varchar(255),
#                          city varchar(255)
# );
# insert into Employee values('bob', '街道1', '天津');
# insert into Employee values('frank', '街道2', '天津');
# insert into Employee values('jack', '街道3', '天津');
# insert into Employee values('lucy', '街道4', '天津');
# insert into Employee values('周二', '街道5', '石家庄');
# insert into Employee values('张三', '街道6', '北京');
# insert into Employee values('李四', '街道7', '北京');
# insert into Employee values('王五', '街道8', '北京');
# insert into Employee values('赵六', '街道9', '石家庄');
# insert into Employee values('钱七', '街道10', '石家庄');
# select * from Employee;
#
# drop table if exists Company;
# create table Company(
#                         `company-name` varchar(255) primary key,
#                         city varchar(255)
# );
# insert into Company values('Small Bank Corporation', '北京');
# insert into Company values('公司B', '石家庄');
# insert into Company values('公司C', '天津');
# select * from Company;
#
# drop table if exists Works;
# create table Works(
#                       `person-name` varchar(255) primary key,
#                       `company-name` varchar(255),
#                       salary double(10,2)
# );
# insert into Works values('bob', '公司C', 22000);
# insert into Works values('frank', '公司C', 99999);
# insert into Works values('jack', '公司C', 6000);
# insert into Works values('lucy', '公司C', 11000);
# insert into Works values('周二', '公司B', 31000);
# insert into Works values('张三', 'Small Bank Corporation', 11000);
# insert into Works values('李四', 'Small Bank Corporation', 5000);
# insert into Works values('王五', 'Small Bank Corporation', 8000);
# insert into Works values('赵六', '公司B', 12000);
# insert into Works values('钱七', '公司B', 21000);
# select * from Works;
#
# drop table if exists Manages;
# create table Manages(
#                         `person-name` varchar(255) primary key,
#                         `manager-name` varchar(255)
# );
# insert into Manages values('bob', 'frank');
# insert into Manages values('frank', NULL);
# insert into Manages values('jack', 'lucy');
# insert into Manages values('lucy', 'bob');
# insert into Manages values('周二', 'jack');
# insert into Manages values('张三', '李四');
# insert into Manages values('李四', '王五');
# insert into Manages values('王五', '赵六');
# insert into Manages values('赵六', '钱七');
# insert into Manages values('钱七', '周二');
# select * from Manages;
# 找出所有的居住地与工作的公司在同一座城市的员工的姓名。
# select works.`person-name`,works.`company-name`,company.city
# from works join company on works.`company-name`=company.`company-name`;
# select employee.`person-name` from employee
# join(select works.`person-name`,works.`company-name`,company.city
#      from works join company on works.`company-name`=company.`company-name`) y
# on employee.`person-name`=y.`person-name`
# where employee.city=y.city;
# 找出比SmallBank Corporation的所有员工收入都高的所有员工的姓名
# select max(works.salary) from works group by `company-name`
# having `company-name`='Small Bank Corporation';
# select works.`person-name`from works
# where salary>(select max(works.salary) from works group by `company-name`
# having `company-name`='Small Bank Corporation');
# 找出平均年薪在10000美元以上的公司及其平均年薪
# select works.`company-name`,avg(works.salary) as avgsal from works
# group by `company-name` having avgsal>10000;
/*
第六题：
*/
# drop table if exists Client;
# create table Client(
#                        client_id int,
#                        client_name varchar(255),
#                        phone varchar(255),
#                        address varchar(255)
# );
# insert into Client values(1, 'Zhao', 12522542470, '海淀区');
# insert into Client values(2, 'Wang', 12522542471, '朝阳区');
# insert into Client values(3, 'Sun', 12522542472, '大兴区');
# insert into Client values(4, 'Li', 12522542473, '东城区');
# select * from Client;
#
# drop table if exists `Order`;
# create table `Order`(
#                         order_id int,
#                         book_id int
# );
# insert into `Order` values(11,21);
# insert into `Order` values(12,22);
# insert into `Order` values(13,23);
# insert into `Order` values(14,24);
# insert into `Order` values(15,21);
# insert into `Order` values(16,22);
# insert into `Order` values(17,23);
# insert into `Order` values(18,24);
# select * from `Order`;
#
# drop table if exists ClientOrder;
# create table ClientOrder(
#                             client_id int,
#                             order_id int
# );
# insert into ClientOrder values(1,11);
# insert into ClientOrder values(1,12);
# insert into ClientOrder values(2,13);
# insert into ClientOrder values(2,14);
# insert into ClientOrder values(3,15);
# insert into ClientOrder values(3,16);
# insert into ClientOrder values(4,17);
# insert into ClientOrder values(4,18);
# select * from ClientOrder;
#
# drop table if exists Book;
# create table Book(
#                      book_id int,
#                      book_name varchar(255),
#                      price double(10,2)
# );
# insert into Book values(21, '管理学', 30);
# insert into Book values(22, '计算机网络', 50);
# insert into Book values(23, '国家地理杂志', 90);
# insert into Book values(24, '西游记', 20);
# select * from Book;
# 写出一条SQL语句，查询每个客户的所有订单并按照地址排序，要求输出的格式为：address client_name phone order_id
