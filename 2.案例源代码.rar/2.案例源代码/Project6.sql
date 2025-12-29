# project6
# begin
##############################################
#task 1：程序基础

#【例6.1】MySQL中用户变量赋值。
#语句1
SET @id=10 ;
#语句2
SELECT @x1:=1, @x2:=@x1+1, @x3:=@x2+1 ; 
#语句3
SELECT cname FROM category WHERE cid=1 INTO @name ;
SELECT @name ;
#语句4
SELECT @id:=@id+1,cname FROM category ;

#【例6.2】使用SHOW VARIABLES查看系统变量。
SHOW VARIABLES ;          		#查看MySQL的系统变量

#【例6.3】设置和查看系统变量。
SET @@profiling = 0;               #设置系统变量，关闭profiles功能
SET @@event_scheduler = 0; 00;   #设置系统变量，开启事件调度器
SELECT @@version;         		  #查看系统变量version,获知mysql的版本号
SHOW VARIABLES LIKE 'profiling'  #同上


#【例6.4】定义名称为proc_add的存储过程，该存储过程有两个int类型的参数，分别为a和b。
DELIMITER //
CREATE PROCEDURE proc_add(in a int, in b int)
BEGIN
    DECLARE c int DEFAULT 0;
    SET c = a + b;
    SELECT c AS 'Result';
END //


#【例6.5】查询uid为3的用户是否购买过商品（判断其是否有订单）。
DELIMITER //
CREATE PROCEDURE proc_orders()     #定义存储过程，用于包含IF语句
BEGIN
		DECLARE num int;       #定义局部变量
		#计算订单数并存储num中
		SELECT count(*)INTO num FROM orders WHERE uid = 3; 
		IF num > 0 THEN        #IF语句 判断num值
		SELECT '有订单';     
		ELSE
		SELECT '无订单';       
		END IF;                  #结束IF语句
END //


#【例6.6】判断参数grade，当值为A时返回“优秀”，值为B时返回“良好”，其他值返回“一般”。
DELIMITER //      
CREATE PROCEDURE proc_grade1(grade char)     #定义存储过程，用于包含CASE语句
BEGIN
DECLARE result char(2) ;       #定义局部变量result
CASE grade                     
WHEN 'A' THEN SET result = '优秀';
WHEN 'B' THEN SET result = '良好';
ELSE SET result = '一般';
END CASE;
   SELECT result ;           #返回result
END //

#【例6.7】使用CASE搜索结构实现【例6.6】
DELIMITER //      
CREATE PROCEDURE proc_grade2(grade char(1))   #定义存储过程，用于包含CASE语句
BEGIN
DECLARE result char(2) ;       #定义局部变量result
CASE                     
WHEN grade = 'A' THEN SET result = '优秀';
WHEN grade = 'B' THEN SET result = '良好';
ELSE SET result = '一般';
END CASE;
   SELECT result ;           #返回result
END //


#【例6.8】使用WHILE语句，求1到100的和。
DELIMITER //
CREATE PROCEDURE proc_doWhile()
BEGIN
DECLARE i int default 1 ;       #定义局部变量i
DECLARE s int default 0 ;       #定义局部变量s

	WHILE i <= 100 DO               #开始循环
	    SET s = s + i;
	    SET i = i + 1;
	END WHILE;                       #结束循环
	SELECT s;
END //


#【例6.9】LOOP语句示例。
add_num: LOOP
	SET i = i + 1;
END LOOP add_num;


#【例6.10】修改【例6.9】，使用LEAVE语句跳出循环。
add_num: LOOP
	SET i = i + 1;
	IF i = 100 THEN 
         LEAVE add_num;
END LOOP add_num;


#【例6.11】以1为基数，每天进步0.01，计算一年后的进步有多大? 
SELECT power((1+0.01), 365) as progress;

#【例6.12】输出合并的两个字符串，并在两个子串之间插入1个空格。
SELECT CONCAT('Hunan', SPACE(1), 'Changsha') as str;


#【例6.13】从字符串“mysql”取出“sql”的子串。
SELECT mid('mysql', 3, 3)  ;

#【例6.14】获取系统当前日期时间的年份值、月份值、日期值、小时值和分钟值。
SET @mydate = CURDATE();
SET @mytime = CURTIME();
SELECT YEAR(@mydate), MONTH(@mydate), DAYOFMONTH (@mydate), HOUR(@mytime), MINUTE(@mytime);

#【例6.15】计算100天后的日期
SELECT date_add(current_date(), interval 100 day) ;

#【例6.16】数据类型转换函数示例。
SELECT CAST('2021-10-01 16:50:21' as date) ;		# 输出2021-10-01
SELECT convert('132str',SIGNED) ;					# 输出123
SELECT convert('大' USING utf8mb4) ,convert('大' USING ascii);  #输出 大,？

#【例6.17】条件控制函数示例。
SELECT if(TRUE,'A','B'), if(FALSE,'A','B');    # 输出A B
SELECT ifnull('A','B'),  ifnull(null,'B');     # 输出A B
SELECT nullif('A','B'), nullif('A','A') ;      # 输出A null
SELECT isnull(null), isnull('A');              # 输出1 0

#【例6.18】查询图书类商品的名称和销售状态(sale_status)，若gishot为1，显示“热销”，否则显示为“一般”
SELECT gname, if(gishot=1,'热销','一般') AS status 
FROM goods JOIN category USING(cid)
WHERE cname = '图书';

#【例6.19】加密和散列函数示例。
SELECT md5('abc'), sha1('abc'), 
       convert(aes_decrypt(aes_encrypt('abc','zz'),'zz') using ascii) as str;
			 
#【例6.20】JSON函数示例。
#创建一个json数组
SELECT json_array('id', 12, 'name', '李明') ;  #输出["id",12,"name","李明"]
#创建一个json对象
SELECT json_object('id', 12, 'name', '李明');  #输出{"id":12,"name":"李明"}
#定义用户变量@info 
SET @info = '{"name":[{"id":12,"name":"李明"},{"id":13,"name":"刘立"}]}';
#取json对象的所有键
SELECT json_keys(@info,"$.name[0]");    #输出["id","name"]
#取json对象的键值
SELECT json_value(@info,"$.name[2]");   #输出{"id":12, "name":"李明"}

#【例6.21】将category表中cid小于4的每一行记录，生成成一个JSON对象。
SELECT json_object('cid',cid,'cname',cname)
FROM category
 WHERE cid < 4 ;

#【例6.22】将category表中cid小于4的记录，生成成一个JSON数组。
SELECT json_objectagg(json_object('cid',cid,'cname',cname)) AS cjson
FROM category
WHERE cid < 4 ;

#重写如下
SELECT @j = (SELECT json_objectagg(json_object('cid',cid,'cname',cname))
							FROM category 
							WHERE cid < 4);
SET @category_json = (SELECT json_object("category", @j));
SELECT @category_json;

#【例6.23】将【例6.22】生成的@category_json变量值还原成关系表。
SELECT * 
FROM json_table(@category_json,
'$.category[*]' COLUMNS(cid int path '$.cid', 
cname varchar(30) path '$.cname')) as t


#【例6.24】获取当前登录用户、连接id和数据库名。
SELECT user(), connection_id(), database();

#【例6.25】IP地址转换函数示例。
SELECT inet_aton('192.168.0.1') ;
SELECT inet_ntoa(3232235521) ;

##################################################
#task2:使用存储函数实现访问数据

#【例6.26】创建函数func_count，返回商品类别的数量。
CREATE FUNCTION func_count ()
RETURNS integer
DETERMINISTIC
    RETURN (SELECT COUNT(*) FROM category);

#【例6.27】创建函数func_getName，根据指定的商品id，查询商品名称。
CREATE FUNCTION func_getName (in_id int)   #定义参数in_id用于接受商品id值
RETURNS varchar(50)
DETERMINISTIC
    RETURN (SELECT gname FROM goods WHERE gid = in_id);
		
		drop function  func_getName;

#【例6.28】创建函数func_getRandStr，返回指定长度的字母数字随机串。
DELIMITER //
CREATE FUNCTION func_getRandStr (n int)    #定义参数n
RETURNS varchar(255)   
NO SQL
BEGIN   
    -- 定义字符库，由字母和数据组成
    DECLARE chars_str varchar(100) DEFAULT 
    'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789' ;   
    DECLARE return_str varchar(255) DEFAULT '' ;   #定义局部变量return_str
    DECLARE i int DEFAULT 0 ;   #定义局部变量i, 用于循环计数
    WHILE i < n DO   
        SET @len = length(chars_str) ;     #计算chars_str字符串长度 
        SET @pos = ceiling(rand()*@len) ;  #随机生成0-@len范围内的数 
        # 取字符串chars_str中的@pos位的字母，并使用concat函数连接成串 
        SET return_str = concat(return_str,mid(chars_str ,@pos,1));
        SET i = i +1 ;                         #循环变量加1
    END WHILE ;   
    RETURN return_str;                        #返回字符串return_str
END // 


##################################################
#task3:使用存储过程实现访问数据

#【例6.35】创建存储过程，查询goods表中前3条商品的gid, gname和gprice。
DELIMITER //
CREATE PROCEDURE proc_getgoods()
READS SQL DATA
BEGIN
    SELECT gid, gname, gprice FROM goods LIMIT 3;
END //

#【例6.36】执行名为proc_getgoods的存储过程，输出相应商品的名称和价格。
CALL proc_getgoods ();

#【例6.37】创建存储过程proc_getGoodsPage，根据指定的页码(假定每页3件商品)，显示该页中商品的gid, gname和gprice。
DELIMITER //
CREATE PROCEDURE proc_getGoodsPage(page int)
READS SQL DATA
BEGIN 
    DECLARE startpos int ;            #定义局部变量startpos
    SET startpos = (page - 1)*3 ;     #计算查询记录的开始位置 
    SELECT gid, gname, gprice
    FROM goods
    LIMIT startpos, 3 ;
END //

#drop PROCEDURE proc_getGoodsPage;


#【例6.38】执行存储过程proc_ getGoodsPage，查询第2页商品的信息。
CALL proc_getGoodsPage(2);


#【例6.39】创建存储过程proc_ getGoodsPage2，在返回【例6.38】结果的基础上，返回总页数。
DELIMITER //
CREATE PROCEDURE proc_getGoodsPage2(page int, out total_pages int)
READS SQL DATA
BEGIN 
    DECLARE startpos int ;            #定义局部变量startpos
    SET startpos = (page - 1)*3 ;    #计算查询记录的开始位置 
    SELECT gid, gname, gprice
    FROM goods
    LIMIT startpos, 3 ;
    #计算总页数等于商品总数除以总页数向上取整
    SET total_pages = ceiling((SELECT count(*) FROM goods)/3) ; 
END //


#【例6.40】调用存储过程proc_ getGoodsPages，结果如下。
CALL proc_getGoodsPages(2, @pages) ;
SELECT @pages;

#【例6.41】查看存储过程proc_ getGoodsPages的定义。
SHOW CREATE PROCEDURE proc_ getGoodsPages ;

#【例6.42】删除名为proc_getGoodsPage的存储过程。
DROP PROCEDURE proc_getGoodsPage ;

#【例6.43】错误处理的应用示例。
DELIMITER //
CREATE PROCEDURE proc_errorHandler()   #创建存储过程 proc_errorHandler
BEGIN 
#当遇到状态码为23000的错误时，设置@flag值为10，程序继续执行
	DECLARE CONTINUE HANDLER FOR SQLSTATE '23000' SET @flag = 10 ;
	
	INSERT INTO category values(7,'鲜花') ; 
	SET @flag = 1 ;                                   
	INSERT INTO category values(7,'鲜花') ; 
  	SET @flag = @flag + 1;
END //

#【例6.44】调用存储过程proc_errorHandler，查看用户变量@flag的值。
CALL proc_ errorHandler() ;
SELECT @flag;


##################################################
#task4:使用触发器实现自动任务

#【例6.45】创建触发器trig_ins_addnum，当uid为1的用户向购物车中添加商品时，自动记录该用户添加商品的总数量。
CREATE TRIGGER trig_ins_addnum      #触发器命名建议以trig_开头，其中ins表示是insert触发器
AFTER INSERT
ON cart
FOR EACH ROW 
	SET @total = @total + NEW.cnum;

#验证触发器的使用
SET @total = 0 ;
INSERT INTO cart(uid, gid, cnum) VALUES(1, 1, 5), (1, 2, 3), (1, 3, 1) ;
SELECT @total ;


#【例6.46】判断输入的密码长度，若长度小于6，则拒绝插入新用户，并提示密码长度太短。若长度大于等于6，则按md5算法对密码加密处理。
DELIMITER //
CREATE TRIGGER trig_ins_checkpwd   
BEFORE INSERT                      #数据插入前执行
ON users
FOR EACH ROW 
BEGIN
	IF length(new.upwd) >=6 THEN 
	   SET new.upwd = md5(upwd) ;        
	ELSE 
	   #给出错误提示，数据插入不成功
		 SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = '密码长度小于6，请重新输入';   
	END IF;
END //

#测试触发器
INSERT INTO users(ulogin, uname, upwd) 
VALUES('1390800000','lily','123');


#【例6.47】查看cart表上定义的触发器。
SHOW TRIGGERS like 'cart%';


#【例6.48】删除名称为trig_ins_addnum的触发器。
DROP TIGGER trig_ins_addnum;


##################################################
#task5:使用事件实现自动任务

#【例6.49】查看MySQL服务器事件调度器的状态。
 SHOW VARIABLES LIKE 'event_scheduler';

#【例6.50】打开MySQL服务器事件调度器。
SET @@GLOBAL.event_scheduler = ON ;

#【例6.51】从当前时间开始的5分钟后，修改乐器类商品的价格为原价9折。
CREATE EVENT event_discount
ON SCHEDULE AT CURRENT_TIMESTAMP + INTERVAL 5 MINUTE
DO 
UPDATE goods g JOIN category c
    ON g.cid = c.cid
SET gprice = gprice * 0.9
WHERE cname = '乐器' ;

#【例6.52】创建名为event_huge_sales事件，从2021年10月1日起，每天晚上8点后，蔬菜水果类商品的价格修改为原价的8折。
CREATE EVENT event_huge_sales
ON SCHEDULE EVERY 1 DAY 
STARTS '2021-10-1 20:00:00'
DO 
UPDATE goods g JOIN category c
    ON g.cid = c.cid
SET gprice = gprice * 0.8
WHERE cname = '蔬菜水果' ;


#【例6.53】创建名为event_reindex_goods事件，每周调用存储过程proc_reindex_goods,用于重建goods表上索引ix_gname。
#1. 创建存储过程
DELIMITER //
CREATE PROCEDURE proc_reindex_goods()
DETERMINISTIC
BEGIN 
    IF EXISTS(SELECT * 
		            FROM information_schema.statistics 
								WHERE table_schema = 'onlinedb'          #筛选数据库名
										AND table_name = 'goods'             #筛选表名
										AND index_name = 'ix_gname' )        #筛选索引名
						DROP INDEX ix_gname on goods;			
		END IF;
		
		CREATE INDEX ix_gname on goods(gname);     #建立索引
END //

#2. 创建事件
CREATE EVENT event_reindex_goods
ON SCHEDULE EVERY 1 WEEK 
STARTS '2022-1-1 03:00:00'
DO 
CALL proc_reindex_goods();

#【例6.55】禁用event_reindex_goods的事件。
ALTER EVENT event_reindex_goods DISABLE ;

#【例6.56】启用名为event_reindex_goods的事件。
ALTER EVENT event_reindex_goods ENABLE ;

#【例6.57】修改事件event_reindex_goods的为即时事件，事件执行完后不删除，并重新命名为event_reindex。
修改事件的语句如下。
ALTER EVENT event_reindex_goods
ON SCHEDULE AT CURRENT_TIMESTAMP
ON COMPLETION PRESERVE
RENAME TO event_reindex
DO
 CALL proc_reindex_goods();

#【例6.58】删除名为event_reindex 的事件。
 DROP EVENT event_reindex ;

######################################################
ends