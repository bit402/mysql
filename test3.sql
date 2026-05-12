# # 将传入的工资sal上调10%
# drop procedure if exists p1;
# create procedure p1(in sal int,out newsal int)
# begin
#     set newsal :=sal*1.1;
# end;
# call p1(10000,@newsal);
# select @newsal;
# # 方案二
# drop procedure if exists p1;
# create procedure p1(inout sal int)
# begin
#     set sal=sal*1.1;
# end;
# set @sal=10000;
# call p1(@sal);
# select @sal;
# 根据不同的月份输出不同的季节，3、4、5月份为春季。6、7、8月份为夏季。9、10、11月份为秋季。12、1、2为冬季。其他非法
# drop procedure if exists p1;
# create procedure p1(in month int,out season varchar(20))
# begin
#     case month
#         when 3 then set season='春季';
#         when 4 then set season='春季';
#         when 5 then set season='春季';
#         when 6 then set season='夏季';
#         when 7 then set season='夏季';
#         when 8 then set season='夏季';
#         when 9 then set season='秋季';
#         when 10 then set season='秋季';
#         when 11 then set season='秋季';
#         when 12 then set season='冬季';
#         when 1 then set season='冬季';
#         when 2 then set season='冬季';
#         else set season='其他';
#         end case;
# end;
# call p1(8,@season);
# select @season;
# drop procedure if exists p1;
# create procedure p1(in month int,out season varchar(255))
# begin
#     case
#         when month between 3 and 5 then set season='春季';
#         when month between 6 and 8 then set season='夏季';
#         when month between 9 and 11 then set season='秋季';
#         when month in (12,1,2) then set season='冬季';
#         else set season='其他';
#         end case ;
# end;
# call p1(120,@season);
# select @season;
# while循环案例：传入一个数字n，计算1~n中的所有的数字和
# drop procedure if exists p1;
# create procedure p1(in n int,out sum int)
# begin
# set sum=0;
# while n>=1 do
#     if n%2=0 then
#         set sum=sum+n;
#     end if;
#     set n=n-1;
#     end while;
# end;
# call p1(100,@sum);
# select @sum;
# repeat循环案例：传入一个数字n计算1~n的所有数字和：
# drop procedure if exists p1;
# create procedure p1(in n int,out sum int)
# begin
#     set sum=0;
#     repeat
#         if n%2=0 then
#             set sum=sum+n;
#         end if;
#         set n=n-1;
#     until n<1
#         end repeat;
# end;
# call p1(100,@sum);
# select @sum;
# set @sum=null;
# loop循环案例：输出1-5：
# drop procedure if exists p1;
# create procedure p1()
# begin
#     declare i int default 0;
#     set i=1;
#     my_loop:loop
#         select i;
#         if i>=5 then
#             leave my_loop;
#         end if;
#         set i=i+1;
#     end loop;
# end;
# call p1();
# 游标cursor案例：从dept表中查询部门编号和部门名，创建一张新表dept2,将查询结果插入到新表中。
#  drop procedure if exists p1;
# create procedure p1()
# begin
#     declare den int default 0;
#     declare dnm varchar(255);
#     declare i int default 0;
#     declare total int default 0;
#     declare my_cursor cursor for select deptno,dname from dept;
#     drop table if exists dept2;
#     create table  dept2(
#         deptno2 int,
#         dname2 varchar(255)
#     );
#     select count(*) into total from dept;
#     open my_cursor;
#     myloop:while i<total do
#         fetch my_cursor into den,dnm;
#         insert dept2(deptno2,dname2) values(den,dnm);
#         set i=i+1;
#         end while;
#     close my_cursor;
# end;
# call p1();
# select * from dept2;
# show tables;
# 存储函数案例：计算1~n的所有偶数和：
# drop function if exists f1;
# create function f1(n int) returns int deterministic
# begin
#     declare sum int default 0;
#     set sum=0;
#     while n>=1 do
#         if n%2=0 then
#             set sum=sum+n;
#         end if;
#         set n=n-1;
#         end while;
#     return sum;
# end;
# set @result=f1(100);
# select @result;
# 触发器案例：当向dept表中insert插入数据之后（after），在oper_log中记录日志
-- 操作日志表的创建
# drop table if exists oper_log;
#
# create table oper_log(
#                          id bigint primary key auto_increment,
#                          table_name varchar(100) not null comment '操作的哪张表',
#                          oper_type varchar(100) not null comment '操作类型包括insert delete update',
#                          oper_time datetime not null comment '操作时间',
#                          oper_id bigint not null comment '操作的那行记录的id',
#                          oper_desc text comment '操作描述'
# );
# drop trigger if exists my_trigger;
# create trigger my_trigger
#     after insert on book for each row
#     begin
#         insert into oper_log(id,table_name,oper_type,oper_time,oper_id,oper_desc)
#             values(null,'book','insert',now(),new.book_id
#                   ,concat('插入数据：book_id:',new.book_id,'boo_name:',new.book_name,
#                    'book_price:',new.price));
#     end;
# 触发器案例：当向表book更新数据update之后，在oper_log中记录日志
# drop trigger if exists tg1;
# create trigger tg1
#     after update on book for each row
#     begin
#         insert into oper_log(id,table_name,oper_type,oper_time,oper_id,oper_desc)
#             values(null,'book','update',now(),new.book_id,
#                    concat('更新数据:boo_id:',new.book_id,'book_name:',new.book_name,
#                    'price:',new.price));
#     end;
# 触发器案例：向表book删除数据delete之后，在oper_log中记录日志
# drop trigger if exists tg1;
# create trigger tg1
#     after delete on book for each row
#     begin
#         insert into oper_log(id,table_name,oper_type,oper_time,oper_id,oper_desc)
#                         values(null,'book','delete',now(),old.book_id,
#                    concat('删除的:boo_id:',old.book_id,'book_name:',old.book_name,
#                    'price:',old.price));
#     end;
# drop table if exists t_user1;
# create table t_user1(
#     id int primary key,
#     name varchar(255) unique ,
#     age int
# );
# show index from t_user1;
# insert into t_user1(id,name,age) values(1,'张三',20);
# insert into t_user1(id,name,age) values(2,'李四',30);
# insert into t_user1(id,name,age) values(3,'王五',40);
drop table if exists t_user1;
create table t_user1(
    id int,
    name varchar(255),
    index ix(name),
    age int
);
insert into t_user1(id,name) values(1,'张三');
insert into t_user1(id,name) values (2,'李四');
alter table t_user1 add index ix2(id);
create index ix3 on t_user1(age);
show index from t_user1;
alter table t_user1 drop index ix3;