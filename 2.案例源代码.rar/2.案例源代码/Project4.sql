# project4

#task 1：查询单表数据

USE onlinedb ;
#【例4.1】查询category（商品类别）表的所有列。
SELECT * FROM category ;

#【例4.2】查询goods（商品）表，列出商品编号、名称、价格及销售量。
SELECT gcode,gname,gprice,gsale_qty
FROM goods ;

#【例4.3】查询goods表，列出商品编号、名称、价格、销售量、上架时间和是否热销，并将上架时间列放到查询结果集的最后一列。
SELECT gcode,gname,gprice,gsale_qty,gishot,gaddtime
FROM goods ;

select * from goods ;

#【例4.4】查询goods表，列出商品名称和销售额，其中销售额=单价*销售量。
SELECT gname,gprice*gsale_qty
FROM goods ;

#【例4.5】查询users（用户信息表）中的用户名和年龄。
SELECT uname,year(now())-year(ubirthday)
FROM users ;

#【例4.6】查询goods表，列出商品名称、价格和销售量，结果集中各列的标题指定为商品名、价格和销售量。
SELECT gname AS 商品名,gprice AS 价格, gsale_qty AS 销售量
FROM goods;

#【例4.7】修改【例4.4】，为商品销售额指定列名为“sales_figures”
SELECT gname, gsale_qty*gprice as sales_figures
FROM goods ;

					#修改【例4.5】为计算出的用户年龄指定列标题为“uage”
					SELECT uname,year(now())-year(ubirthday) as uage
					FROM users;

#【例4.8】查询goods表, 找出热销商品（gishot值为1）的商品编号和名称。
SELECT gcode, gname
FROM goods 
WHERE gishot = 1 ;

#【例4.9】查询goods表, 找出销售量在40及以上的商品名称、价格和销售量。
SELECT gname, gprice, gsale_qty 
FROM goods
WHERE gsale_qty >= 40 ;

#【例4.10】查询goods表, 找出价格在100以下且销售额在3000及以上的商品名称、价格、销售量和销售额，销售额的列标题为sales_figures。
SELECT gname, gprice, gsale_qty, gprice*gsale_qty as sales_figures
FROM goods
WHERE gprice < 100 AND gprice*gsale_qty >= 3000;

#question :WHERE查询条件中使用列别名时提示1054错误。
SELECT gname, gprice, gsale_qty, gprice*gsale_qty as sales_figures
FROM goods
WHERE gprice < 100  AND sales_figures >= 3000;

#【例4.11】查询goods表, 找出销售量在40及以上或价格在3000元及以上的商品名称，价格和销量。
SELECT gname, gprice, gsale_qty
FROM goods
WHERE gsale_qty >= 50 OR gprice >= 3000;

#【例4.12】查询goods表, 找出非热销商品（gishot值为0）的商品编号和名称。
SELECT gcode, gname
FROM goods 
WHERE NOT gishot  ;

#【例4.13】查询goods表, 找出6月或7月上架且销量在40及以上的商品名称，销售量和上架时间。
SELECT gname, gsale_qty, gaddtime
FROM goods 
WHERE (MONTH(gaddtime) = 6 OR MONTH(gaddtime) = 7)  AND gsale_qty >= 40 ;

#ps: 没有括号时结果会不会一样？
SELECT gname, gsale_qty, gaddtime
FROM goods 
WHERE MONTH(gaddtime) = 6 OR MONTH(gaddtime) = 7  AND gsale_qty >= 40 ;

#ps：年月同时判断
SELECT gname, gsale_qty, gaddtime
FROM goods 
WHERE (DATE_FORMAT(gaddtime, '%y-%m') = '21-06' OR DATE_FORMAT(gaddtime, '%y-%m') = '21-07')  AND gsale_qty >= 40 ;


#【例4.14】查询goods表，找出价格中在200到400元的商品名称和价格。
SELECT gname, gprice
FROM goods 
WHERE gprice BETWEEN 200 AND 400 ;

#【例4.15】查询goods表, 找出类别ID(cid)为1、2、4的商品，列出类别ID和名称。
SELECT cid, gname
FROM goods 
WHERE cid IN (1, 2, 4) ;

#【例4.16】查询goods表, 找出2021年6月-7月上架的商品名称，销售量和上架时间。
SELECT gname, gsale_qty, gaddtime
FROM goods 
WHERE DATE_FORMAT(gaddtime, '%y-%m') IN ('21-06','21-07') ;

#【例4.17】查询users表，找出用户名（uname）以“李”开头的用户名、性别和登录名。
SELECT uname, ugender, ulogin
FROM users 
WHERE uname like '李%' ;

#【例4.18】查询users表，找出uname第2个字为“湘”的用户姓名、性别和所在城市。
SELECT uname, ugender, ucity
FROM users 
WHERE uname like '_湘%' ;

#【例4.19】查询goods表，找出含有“伏羲式_七弦琴”的商品名称，列出商品名称和价格 。
SELECT gname, gprice
FROM goods 
WHERE gname like '%伏羲式\_七弦琴%' ;

#【例4.20】修改【例4.19】的查询，模糊查询时指定转义字符为 '|' 。
SELECT gname, gprice
FROM goods 
WHERE gname like '%伏羲式|_七弦琴%' ESCAPE '|' ;


#【例4.21】查询goods表，找出含有“乐器”的商品名称，列出商品名称，价格和销售量。
SELECT gname, gprice, gsale_qty
FROM goods 
WHERE gname REGEXP '乐器' ;

#【例4.22】查询users表，找出登录名以“13，14，15，19”开头的用户，列出登录名、用户名和性别。
SELECT ulogin, uname, ugender
FROM users 
WHERE ulogin REGEXP '^1[3-59]' ;

#【例4.23】查询users表，找出未填写邮箱的用户，列出登录名和用户名。
SELECT ulogin, uname, uemail
FROM users 
WHERE uemail IS NULL OR uemail = '' ;

#【例4.24】查询users表, 列出用户来源的城市。
SELECT DISTINCT ucity
FROM users ;

#【例4.25】查询goods表，列出前3行商品的id、商品名称、价格。
SELECT gid, gname, gprice, gsale_qty
FROM goods 
LIMIT 3 ;

#【例4.26】查询goods表，列出第4至第6行商品的id、名称、价格和销售量。
SELECT gid, gname, gprice, gsale_qty
FROM goods 
LIMIT 3, 3 ;


#【例4.27】查询goods表，列出所有商品的名称和销售情况（goods_status），其中销售情况值根据gishot列的值确定，当gishot为1时值为“热销”，值为0时值为“非热销”
SELECT gname, gsale_qty, CASE gishot
													  WHEN 1 THEN '热销'
													  ELSE '非热销'
												 END AS goods_status
FROM goods 

#【例4.28】查询users表，列出前5名用户的用户名和积分，并根据积分的取值生成新的列“grade”以标识用户的等级，当积分在100分及以上，钻石会员，当积分在50及以上时为黄金会员，其余为普通会员。
SELECT uname, ucredit, CASE 
														WHEN ucredit >= 100 THEN '钻石会员'				
														WHEN ucredit >= 50 THEN '黄金会员'														
														ELSE '普通会员'
											 END AS grade
FROM users 
LIMIT 5 ;

#############################################################
#task2：排序、分组统计单表数据

#【例4.29】查询goods表，找出类别ID（cid）为1的商品名称、价格和销售量，并按价格升序排列。
SELECT gname, gprice, gsale_qty
FROM goods 
WHERE cid = 1 
ORDER BY gprice ;

#【例4.30】查询goods表，找出类别ID（cid）为1的商品名称、价格和销售量，并按价格升序排列，当价格相同时按销量降序排列。
SELECT gname, gprice, gsale_qty
FROM goods 
WHERE cid = 1 
ORDER BY gprice, gsale_qty DESC ;

#【例4.31】查询goods表，统计所有商品的总销售量。
SELECT SUM(gsale_qty) FROM goods ; 

#【例4.32】查询goods表，显示商品的最高和最低价格。
SELECT MAX(gprice), MIN(gprice) FROM goods ;  

#【例4.33】查询users表，统计用户总人数。
SELECT COUNT(*) FROM users ;  

#【例4.34】查询orders表，统计购买过商品的用户人数。
SELECT COUNT(DISTINCT uid) FROM orders ; 

#【例4.35】查询users表，统计各城市的用户人数。
SELECT ucity, COUNT(*)
FROM users
GROUP BY ucity ;  

#【例4.36】查询users表，按性别统计年龄的最小值, 列名为min_age。
SELECT ugender, min(year(CURRENT_DATE)-year(ubirthday)) AS min_age
FROM users
GROUP BY ugender ;  

#【例4.37】查询users表，按城市统计各性别的用户数，列名为city_nums，并按城市排序。
SELECT ucity, ugender, count(*) AS city_nums
FROM users
GROUP BY ucity, ugender 
ORDER BY ucity;  

#【例4.38】查询users表，将同一城市的uid值用逗号“,”连接起来，列名为uids。
SELECT ucity, GROUP_CONCAT(uid) as uids
FROM users
GROUP BY ucity ;  

#【例4.39】查询users表，将同一城市的uid值用下划线“_”连接起来，列名为uid。
SELECT uCity, GROUP_CONCAT(uid ORDER BY uid SEPARATOR '_') as uid
FROM users
GROUP BY ucity ;  

#【例4.40】修改例【4.35】，为查询结果添加汇总行。
SELECT ucity, COUNT(*)
FROM users
GROUP BY ucity
WITH ROLLUP ; 

#【例4.41】修改例【4.37】，为查询结果添加汇总行，并标识该行是对哪一列数据的汇总。
SELECT ucity, ugender, count(*) AS city_nums, 
				GROUPING(ucity) as grp_city,
				GROUPING(ugender) as grp_ugender
FROM users
GROUP BY ucity, ugender 
WITH ROLLUP ;  

		#调换分组列的顺序
		SELECT ucity, ugender, count(*) AS city_nums, 
						GROUPING(ucity) as grp_city,
						GROUPING(ugender) as grp_gender
		FROM users
		GROUP BY ugender, ucity
		WITH ROLLUP ;  

#【例4.42】查询users表，统计各城市的用户人数，显示人数在3人以上的城市。
SELECT ucity, COUNT(*)
FROM users
GROUP BY ucity
HAVING COUNT(*) >= 3 ;


#【例4.43】查询goods表，统计每类商品的总销售额，列出5000及以上的类别id和总销售额（列名为sale_total）。
SELECT cid, SUM(gprice * gsale_qty) as sale_total
FROM goods
GROUP BY cid
HAVING sale_total >= 3000 ;

#【例4.44】查询goods表，按商品id顺序分析商品销售累计量，列出商品id、名称和累计销量（列名为acc_num）。
SELECT gid, gname, gsale_qty,
       SUM(gsale_qty) OVER (ORDER BY gid) as acc_num
FROM goods ;

#【例4.45】查询goods表，按商品id顺序给每行记录加行号（列名为row_no）。
SELECT ROW_NUMBER() OVER (ORDER BY gid) as row_no, 
       cid, gname, gsale_qty
FROM goods ;

#【例4.46】查询goods表，分析各商品的销售量排名（列名为ranking），列出类别ID、商品名称和销售量排名。
SELECT cid, gname, gsale_qty,
			 RANK() OVER (ORDER BY gsale_qty DESC ) as ranking, 
			 DENSE_RANK() OVER (ORDER BY gsale_qty DESC ) as desc_rank
FROM goods ;


#【例4.47】查询goods表，分析每类商品中各商品的销售量排名（列名为ranking），列出类别ID、商品名称和销售量排名。
SELECT cid, gname, gsale_qty, RANK() OVER (PARTITION BY cid ORDER BY gsale_qty DESC ) as ranking
FROM goods ;


##################################################
#task3：多表查询

#【例4.48】查询会员能购买的所有可能的商品情况。列出用户名和商品名称。
SELECT uname, gname
FROM users CROSS JOIN goods ; 

#【例4.49】查询goods表，列出所有商品id、名称、类别id和类别名称。
SELECT gid, gname, category.cid, cname
FROM category JOIN goods
	  ON category.cid= goods.cid ;
		

#【例4.50】查询goods表，列出所有图书类商品的id、名称、类别id和类别名称。
SELECT gid, gname, g.cid, cname
FROM category c JOIN goods g
	  ON c.cid= g.cid 
WHERE cname = '图书' ;



#【例4.51】查询用户名（uname）为“段湘林”的购物车信息，列出购物车中的商品id, 商品名称、价格及购买数量。
SELECT g.gid, gname, gprice, cnum
FROM users s JOIN cart c ON s.uid = c.uid
			  JOIN goods g ON g.gid = c.gid
WHERE uname = '段湘林' ; 

#改写1
SELECT g.gid, gname, gprice, cnum
FROM users s JOIN cart c JOIN goods g
			 ON s.uid = c.uid AND g.gid = c.gid
WHERE uname = '段湘林' ; 

#改写2
SELECT g.gid, gname, gprice, cnum
FROM users JOIN cart USING(uid)
		    JOIN goods g USING(gid)
WHERE uname = '段湘林' ; 

#【例4.52】查询与用户“段湘林”在同一城市的用户名，列出用户、邮箱和城市名。
SELECT u1.uname, u1.uemail, u1.ucity
FROM users u1 JOIN users u2
		 ON u1.ucity = u2.ucity
WHERE u2.uname = '段湘林' AND u1.uname != '段湘林' ; 


#【例4.53】查询每个用户的订单信息，列出用户id、用户名和订单金额。
SELECT u.uid, uname, oamount 
FROM users u LEFT JOIN orders o
			ON u.uid = o.uid ; 


#【例4.54】查询每个用户的订单数，列出用户id，用户名和订单数（order_num）。
SELECT u.uid, uname, count(o.uid) as order_num
FROM orders o RIGHT JOIN users u
			ON o.uid = u.uid
GROUP BY u.uid ; 


#【例4.55】联合查询用户id值为1和2的用户信息，列出用户id、用户名和性别。
SELECT uid, uname, ugender
FROM users
WHERE uid = 1
UNION
SELECT uid, uname, ugender
FROM users
WHERE uid = 2 ; 

#【例4.56】联合查询类别id值为1和2的商品信息，列出商品id、商品名称和商品价格，并按价格从高到低排序。
SELECT cid, gname, gprice
FROM goods
WHERE cid = 1
UNION 
SELECT cid, gname, gprice
FROM goods
WHERE cid = 2
ORDER BY gprice DESC ; 

##################################################
#task4: 子查询

#【例4.57】查询goods表，列出所有“图书”类商品的id、名称、价格和销售量。

#第1步：先在category表中，查出类别名称cname为“图书”的cid（类别ID）。
SELECT cid
FROM category
WHERE cname = '图书' ;

#执行上述代码，可以查看到cd为1。
#第2步：根据第1步cid的值，在goods表中筛选对应类别id的商品信息。
SELECT gid, gname, gprice, gsale_qty
FROM goods
WHERE cid = 1 ;

#第3步：合并两个查询语句，将第2步中的数值“1”用第1步中的查询语句替换。
SELECT gid, gname, gprice, gsale_qty
FROM goods
WHERE cid = ( SELECT cid
						  FROM category
						  WHERE cname = '图书' ) ;


#【例4.58】查询用户名为“郭辉”的订单信息，列出订单编号、订单金额和下单时间。
SELECT ocode, oamount, ordertime
FROM orders
WHERE uid = ( SELECT uid
							FROM users
							WHERE uname = '郭辉' ) ;

							
#【例4.59】查询比"乐器"类商品销售总价高的商品类别，列出类别id和总销售额（sale_total）
SELECT cid, SUM(gprice*gsale_qty) as sale_total
FROM goods
GROUP BY cid
HAVING sale_total > ( SELECT SUM(gprice*gsale_qty)
										  FROM goods g JOIN category c
														on c.cid = g.gid
										  WHERE cname = '乐器' ) ;
											

#【例4.60】查询未购买过商品的会员，列出用户id、用户名、性别和出生年月。

SELECT uid, uname, ugender, ubirthday
FROM users
WHERE uid NOT IN (SELECT uid FROM orders) ;

#【例4.61】查询消费金额在3000元以上的用户，用户id、用户名、性别和出生年月
SELECT uid, uname, ugender, ubirthday
FROM users
WHERE uid IN (SELECT uid
							FROM orders
							GROUP BY uid
							HAVING SUM(oamount) >= 3000) ;

执行结果如图4-50所示。

#【例4.62】查询比“电脑及配件”类某一商品价格高的商品信息，包括商品id、名称和价格。

SELECT gid, gname, gprice
FROM goods
WHERE gprice > ANY ( SELECT gprice
											FROM goods
											WHERE ( cid = (SELECT cid
																		 FROM category				
																		 WHERE cname = '电脑及配件'))) ;

SELECT *	FROM goods
#【例4.63】查询比“电脑及配件”类商品价格都高的商品信息，包括商品编号、名称和价格。
SELECT gid, gname, gprice
FROM goods
WHERE gprice > ALL ( SELECT gprice
											FROM goods
											WHERE ( cid = (SELECT cid
																		 FROM category				
																		 WHERE cname = '电脑及配件'))) ;

#【例4.64】查询年龄在20以下的用户名、性别和年龄（age）。
SELECT * 
FROM ( SELECT uname, ugender, year(now())-year(ubirthday) as age
	     FROM users ) AS tb
WHERE age < 20 ;


#【例4.65】使用EXISTS关键字实现【例4.60】。查询未购买过商品的会员，列出用户id、用户名、性别和出生年月。
SELECT uid, uname, ugender, ubirthday
FROM users
WHERE NOT EXISTS (SELECT * 
              FROM orders
							WHERE uid = users.uid) ;
							
							
#【例4.66】查询比"乐器"类商品销售总价高的商品类别，列出类别名称和总销售额（sale_total）。
SELECT (SELECT cname FROM category WHERE cid = goods.cid) as cname,
			 SUM(gprice*gsale_qty) as sale_total
FROM goods
GROUP BY cid
HAVING sale_total > ( SELECT SUM(gprice*gsale_qty)
					   FROM goods g JOIN category c
					        on c.cid = g.gid
					   WHERE cname = '乐器' ) ;
						 
						 					 
#【例4.67】创建商品历史表goods_history，并将销售量等于0且上架时间超过60天的商品进行下架处理，并将这些商品添加到goods_history表中。
#创建商品历史表goods_history，其结构与商品表goods相同
CREATE TABLE goods_history LIKE goods;    
#将满足条件的商品插入到goodsHistory表中
INSERT INTO goods_history
SELECT *
FROM goods
WHERE gsale_qty = 0 AND DATEDIFF(NOW(), gaddtime) >= 60;


#【例4.68】为消费金额在3000元以上的用户，赠送50积分。
UPDATE users
SET ucredit = ucredit + 50
WHERE uid IN (SELECT uid
			FROM orders
			GROUP BY uid
			HAVING SUM(oamount) >= 3000) ;
			
#【例4.69】将已经下架的商品从商品表中删除，其中下架商品是指已经存放在历史表中的商品（goods_history表在【例4.67】中创建）。		
DELETE FROM goods
WHERE gcode IN (SELECT gcode
				        FROM goods_history);

