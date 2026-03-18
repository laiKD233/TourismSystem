/*
 Navicat Premium Data Transfer

 Source Server         : localhost_3306
 Source Server Type    : MySQL
 Source Server Version : 80026
 Source Host           : localhost:3306
 Source Schema         : db_tourism

 Target Server Type    : MySQL
 Target Server Version : 80026
 File Encoding         : 65001

 Date: 12/06/2025 09:38:26
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for sys_attraction_order
-- ----------------------------
DROP TABLE IF EXISTS `sys_attraction_order`;
CREATE TABLE `sys_attraction_order`  (
  `id` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `attractions_id` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '景点id',
  `name` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '名称',
  `introduce` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '简介',
  `images` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '图片',
  `num` int NULL DEFAULT NULL COMMENT '人数',
  `time` datetime NULL DEFAULT NULL COMMENT '预约时间',
  `people` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '信息',
  `state` int NULL DEFAULT 0 COMMENT '状态',
  `user_id` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '用户id',
  `create_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '景点预约' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_attraction_order
-- ----------------------------
INSERT INTO `sys_attraction_order` VALUES ('1801138801459675137', '1777682811382247420', '喀纳斯', '喀纳斯风景区，位于新疆阿尔泰山中段，地处中国与哈萨克斯坦、俄罗斯、蒙古国接壤地带，景区面积10030平方公里。喀纳斯国家级风景区的核心精华系冰川强烈刨蚀，冰石表物阴塞山谷，形成终表垄而成湖泊。湖面海拔1375米。', 'http://localhost:8080/img/17182482910148dd708bdc56328da50049d62f273ec6c.jpg,http://localhost:8080/img/17182482938511cafc32a4942a298b0abb5d1fbf36a05.jpg,http://localhost:8080/img/17182482968236ef601f8e2d1b2fbd4af398e692bd8d6.jpg,http://localhost:8080/img/171824830060463ac3db55ac981e30b8cf5bcfbc78f7f.jpeg', 1, '2024-06-13 08:00:00', '{\"name\":\"张三\",\"tel\":\"3123456\",\"idCard\":\"3123456\"}', 5, '1697436716646531073', '超级管理员', '2024-06-13 14:25:28', '超级管理员', '2025-06-09 21:29:13');
INSERT INTO `sys_attraction_order` VALUES ('1895692182832549889', '1777682811382247420', '喀纳斯', '喀纳斯风景区，位于新疆阿尔泰山中段，地处中国与哈萨克斯坦、俄罗斯、蒙古国接壤地带，景区面积10030平方公里。喀纳斯国家级风景区的核心精华系冰川强烈刨蚀，冰石表物阴塞山谷，形成终表垄而成湖泊。湖面海拔1375米。', 'http://localhost:8080/img/172577840121211.jpg', 1, '2025-03-19 08:00:00', '[{\"name\":\"啥\",\"tel\":\"13275605307\",\"idCard\":\"342154652221423574\"}]', 0, 'd97f5bcc9b06e080d743554ef38b2b2d', 'user2', '2025-03-01 12:26:51', 'user2', '2025-03-01 12:26:51');
INSERT INTO `sys_attraction_order` VALUES ('1895692367612612609', '1777682811382247422', '鸣沙山', '鸣沙山以沙动成响而得名。东汉称沙角山，俗名神沙山，晋代始称鸣沙山，其山东西长40余公里，南北宽约20公里，主峰海拔1715米。峰峦危峭，山脊如刃，经缩复初；人乘沙流，有鼓角之声，轻若丝竹，重若雷鸣，此即\"沙岭晴鸣\"。', 'http://localhost:8080/img/1718248611854dc1ac987a85ab49900ef94b584261ecd.jpeg,http://localhost:8080/img/17182486146997a6e7831cdac11b328009c1b109be64d.jpg', 1, '2025-03-19 08:00:00', '{\"name\":\"john\",\"tel\":\"17273605301\",\"idCard\":\"3245612546547563456\"}', 5, 'd97f5bcc9b06e080d743554ef38b2b2d', 'user2', '2025-03-01 12:27:35', '超级管理员', '2025-06-11 23:16:09');
INSERT INTO `sys_attraction_order` VALUES ('1895692493240406017', '1777682811382247428', '黄山', '黄山，古称黟山，位于安徽省黄山市境内，地处安徽省南部、黄山市北部，地跨歙县、休宁县、黟县和黄山区、徽州区，东起黄狮岭，西至小岭脚，北始二龙桥，南达汤口镇，地跨东经118°01′至118°17′、北纬30°01′至30°18′，山境南北长约40千米', 'http://localhost:8080/img/171824889804268443cad7c3ee3803bcd52d86e5a7d83.jpg', 1, '2025-03-28 08:00:00', '[{\"name\":\"山山\",\"tel\":\"17273675301\",\"idCard\":\"3575645654862585\"}]', 0, 'd97f5bcc9b06e080d743554ef38b2b2d', 'user2', '2025-03-01 12:28:05', 'user2', '2025-03-01 12:28:05');
INSERT INTO `sys_attraction_order` VALUES ('1932802389941223426', '1777682811382247420', '喀纳斯', '喀纳斯风景区，位于新疆阿尔泰山中段，地处中国与哈萨克斯坦、俄罗斯、蒙古国接壤地带，景区面积10030平方公里。喀纳斯国家级风景区的核心精华系冰川强烈刨蚀，冰石表物阴塞山谷，形成终表垄而成湖泊。湖面海拔1375米。', 'http://localhost:8080/img/172577840121211.jpg', 1, '2025-06-11 08:00:00', '[{\"name\":\"山山\",\"tel\":\"15855324577\",\"idCard\":\"341321255447888\"}]', 0, 'd97f5bcc9b06e080d743554ef38b2b2d', 'user2', '2025-06-11 22:09:34', 'user2', '2025-06-11 22:09:34');
INSERT INTO `sys_attraction_order` VALUES ('1932802578470993922', '1777682811382247420', '喀纳斯', '喀纳斯风景区，位于新疆阿尔泰山中段，地处中国与哈萨克斯坦、俄罗斯、蒙古国接壤地带，景区面积10030平方公里。喀纳斯国家级风景区的核心精华系冰川强烈刨蚀，冰石表物阴塞山谷，形成终表垄而成湖泊。湖面海拔1375米。', 'http://localhost:8080/img/172577840121211.jpg', 2, '2025-06-09 08:00:00', '[{\"name\":\"哈哈\",\"tel\":\"156232144\",\"idCard\":\"2123456745824512\"},{\"name\":\"卡卡\",\"tel\":\"15853254214\",\"idCard\":\"1235484556566\"}]', 0, 'd97f5bcc9b06e080d743554ef38b2b2d', 'user2', '2025-06-11 22:10:19', 'user2', '2025-06-11 22:10:19');
INSERT INTO `sys_attraction_order` VALUES ('1932975015783313410', '1777682811382247428', '黄山', '黄山，古称黟山，位于安徽省黄山市境内，地处安徽省南部、黄山市北部，地跨歙县、休宁县、黟县和黄山区、徽州区，东起黄狮岭，西至小岭脚，北始二龙桥，南达汤口镇，地跨东经118°01′至118°17′、北纬30°01′至30°18′，山境南北长约40千米', 'http://localhost:8080/img/171824889804268443cad7c3ee3803bcd52d86e5a7d83.jpg', 1, '2025-06-14 08:00:00', '[{\"name\":\"灵鹿\",\"tel\":\"15866334577\",\"idCard\":\"645128641856\"}]', 0, 'd97f5bcc9b06e080d743554ef38b2b2d', 'user2', '2025-06-12 09:35:31', 'user2', '2025-06-12 09:35:31');

-- ----------------------------
-- Table structure for sys_attractions
-- ----------------------------
DROP TABLE IF EXISTS `sys_attractions`;
CREATE TABLE `sys_attractions`  (
  `id` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `name` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '名称',
  `price` float(10, 2) NULL DEFAULT NULL COMMENT '价格',
  `introduce` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '简介',
  `content` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '介绍',
  `num` int NULL DEFAULT NULL COMMENT '库存',
  `real_name` int NULL DEFAULT 0 COMMENT '实名',
  `images` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '图片',
  `open` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '预约须知',
  `time` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '入园时间',
  `state` int NULL DEFAULT 0 COMMENT '状态',
  `create_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '景点' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_attractions
-- ----------------------------
INSERT INTO `sys_attractions` VALUES ('1777682811382247420', '喀纳斯', 100.00, '喀纳斯风景区，位于新疆阿尔泰山中段，地处中国与哈萨克斯坦、俄罗斯、蒙古国接壤地带，景区面积10030平方公里。喀纳斯国家级风景区的核心精华系冰川强烈刨蚀，冰石表物阴塞山谷，形成终表垄而成湖泊。湖面海拔1375米。', '喀纳斯风景区，位于新疆阿尔泰山中段，地处中国与哈萨克斯坦、俄罗斯、蒙古国接壤地带，景区面积10030平方公里。喀纳斯国家级风景区的核心精华系冰川强烈刨蚀，冰石表物阴塞山谷，形成终表垄而成湖泊。湖面海拔1375米。', 92, 1, 'http://localhost:8080/img/172577840121211.jpg', '景区提倡文明出行,请游客朋友们自觉爱护景区花草树木,不攀爬折枝、不采挖植物、不破坏设施标牌,不随地吐痰、不乱扔垃圾。', '全天', 1, '超级管理员', '2024-04-09 20:59:45', 'user2', '2025-06-11 22:10:19');
INSERT INTO `sys_attractions` VALUES ('1777682811382247421', '九寨沟', 100.00, '九寨沟一般指九寨沟国家级自然保护区。 九寨沟国家级自然保护区，位于四川省西北部岷山山脉南段，地处岷山南段弓杆岭的东北侧，地理坐标为东经103°46′14″—104°5′3″、北纬32°54′13″—33°19′57″。', '九寨沟一般指九寨沟国家级自然保护区。 九寨沟国家级自然保护区，位于四川省西北部岷山山脉南段的阿坝藏族羌族自治州九寨沟县漳扎镇境内，地处岷山南段弓杆岭的东北侧，地理坐标为东经103°46′14″—104°5′3″、北纬32°54′13″—33°19′57″。', 99, 1, 'http://localhost:8080/img/1718248549609fcd4c968d893ad44ed8c59bbfb5e4bc7.jpg,http://localhost:8080/img/171824855271091313dec5bb6bb30bfb544ea3622569e.jpeg,http://localhost:8080/img/1718248555800e18cd13c7cb614f7348cd42d632b5557.jpeg,http://localhost:8080/img/1718248558988454bfdbb42edc8429e0b8d051c236059.jpeg', '景区提倡文明出行,请游客朋友们自觉爱护景区花草树木,不攀爬折枝、不采挖植物、不破坏设施标牌,不随地吐痰、不乱扔垃圾。', '全天', 1, '超级管理员', '2024-04-09 20:59:45', '超级管理员', '2025-06-11 00:10:56');
INSERT INTO `sys_attractions` VALUES ('1777682811382247422', '鸣沙山', 100.00, '鸣沙山以沙动成响而得名。东汉称沙角山，位于中部,俗名神沙山，晋代始称鸣沙山，其山东西长40余公里，南北宽约20公里，主峰海拔1715米。峰峦危峭，山脊如刃，经缩复初；人乘沙流，有鼓角之声，轻若丝竹，重若雷鸣，此即\"沙岭晴鸣\"。', '鸣沙山以沙动成响而得名。东汉称沙角山，俗名神沙山，晋代始称鸣沙山，其山东西长40余公里，南北宽约20公里，主峰海拔1715米。峰峦危峭，山脊如刃，经缩复初；人乘沙流，有鼓角之声，轻若丝竹，重若雷鸣，此即\"沙岭晴鸣\"。', 97, 1, 'http://localhost:8080/img/1718248611854dc1ac987a85ab49900ef94b584261ecd.jpeg,http://localhost:8080/img/17182486146997a6e7831cdac11b328009c1b109be64d.jpg', '景区提倡文明出行,请游客朋友们自觉爱护景区花草树木,不攀爬折枝、不采挖植物、不破坏设施标牌,不随地吐痰、不乱扔垃圾。', '全天', 1, '超级管理员', '2024-04-09 20:59:45', '超级管理员', '2025-06-11 00:12:42');
INSERT INTO `sys_attractions` VALUES ('1777682811382247423', '故宫', 100.00, '北京故宫（The Imperial Palace）是中国明清两代的皇家宫殿，旧称紫禁城，位于北京中轴线的中心。故宫以三大殿为中心，占地面积约72万平方米，建筑面积约15万平方米，有大小宫殿七十多座，相传故宫一共有9999.5间，实际据1973年专家现场测量故宫有房间8707间', '北京故宫（The Imperial Palace）是中国明清两代的皇家宫殿，旧称紫禁城，位于北京中轴线的中心。故宫以三大殿为中心，占地面积约72万平方米，建筑面积约15万平方米，有大小宫殿七十多座，相传故宫一共有9999.5间，实际据1973年专家现场测量故宫有房间8707间', 100, 1, 'http://localhost:8080/img/1718248658534dd88a8657aa9548d402020ad04df0b01.jpeg', '景区提倡文明出行,请游客朋友们自觉爱护景区花草树木,不攀爬折枝、不采挖植物、不破坏设施标牌,不随地吐痰、不乱扔垃圾。', '全天', 0, '超级管理员', '2024-04-09 20:59:45', '超级管理员', '2024-10-29 10:20:01');
INSERT INTO `sys_attractions` VALUES ('1777682811382247424', '莫高窟', 100.00, '莫高窟，坐落于河西走廊的西部尽头的敦煌。它的开凿从十六国时期至元代，前后延续约1000年，这在中国石窟中绝无仅有。它既是中国古代文明的一个璀璨的艺术宝库，也是古代丝绸之路上曾经发生过的不同文明之间对话和交流的重要见证。', '莫高窟，坐落于河西走廊的西部尽头的敦煌。它的开凿从十六国时期至元代，前后延续约1000年，这在中国石窟中绝无仅有。它既是中国古代文明的一个璀璨的艺术宝库，也是古代丝绸之路上曾经发生过的不同文明之间对话和交流的重要见证。', 99, 1, 'http://localhost:8080/img/1718248698906ce95bd25319f3f9d3d457dc569738744.jpeg,http://localhost:8080/img/1718248702004c7127ce2cd6dc4ccc326d71e43af3628.jpg', '景区提倡文明出行,请游客朋友们自觉爱护景区花草树木,不攀爬折枝、不采挖植物、不破坏设施标牌,不随地吐痰、不乱扔垃圾。', '全天', 0, '超级管理员', '2024-04-09 20:59:45', '超级管理员', '2024-10-29 10:20:13');
INSERT INTO `sys_attractions` VALUES ('1777682811382247425', '泰山', 100.00, '泰山，又名岱山、岱宗、岱岳、东岳、泰岳，为五岳之一，有\"五岳之首\"天下第一山\"之称。位于山东省中部', '泰山，又名岱山、岱宗、岱岳、东岳、泰岳，为五岳之一，有\"五岳之首\"天下第一山\"之称。位于山东省中部', 100, 1, 'http://localhost:8080/img/1718248742044d6fa250ad92b64df1b0eb9fc5342dca6.jpg', '景区提倡文明出行,请游客朋友们自觉爱护景区花草树木,不攀爬折枝、不采挖植物、不破坏设施标牌,不随地吐痰、不乱扔垃圾。', '全天', 1, '超级管理员', '2024-04-09 20:59:45', '超级管理员', '2024-06-13 11:19:04');
INSERT INTO `sys_attractions` VALUES ('1777682811382247426', '丽江古城', 100.00, '丽江古城位于云南省丽江市古城区，又名大研镇，坐落在丽江坝中部，始建于宋末元初（公元13世纪后期），地处云贵高原，面积为7.279平方公里。丽江古城内的街道依山傍水修建，以红色角砾岩铺就，有四方街、木府、五凤楼、黑龙潭、文昌宫、王丕震纪念馆、雪山书', '丽江古城位于云南省丽江市古城区，又名大研镇，坐落在丽江坝中部，始建于宋末元初（公元13世纪后期），地处云贵高原，面积为7.279平方公里。丽江古城内的街道依山傍水修建，以红色角砾岩铺就，有四方街、木府、五凤楼、黑龙潭、文昌宫、王丕震纪念馆、雪山书', 100, 1, 'http://localhost:8080/img/17182487880344965c09fb0d7498783f8ff2efc199ed3.jpeg,http://localhost:8080/img/1718248793714bfe75c0bdb2478e433495d35d2115b3f.jpg', '景区提倡文明出行,请游客朋友们自觉爱护景区花草树木,不攀爬折枝、不采挖植物、不破坏设施标牌,不随地吐痰、不乱扔垃圾。', '全天', 1, '超级管理员', '2024-04-09 20:59:45', '超级管理员', '2024-06-13 11:19:56');
INSERT INTO `sys_attractions` VALUES ('1777682811382247427', '乌镇', 100.00, '乌镇镇，原名乌墩，隶属于浙江省嘉兴市桐乡市，地处江浙沪\"金三角\"之地、杭嘉湖平原腹地。乌镇境内水系属太湖流', '乌镇镇，原名乌墩，隶属于浙江省嘉兴市桐乡市，地处江浙沪\"金三角\"之地、杭嘉湖平原腹地。乌镇境内水系属太湖流', 100, 1, 'http://localhost:8080/img/1718248840599e306cc1221042406507cbc68358f3311.png,http://localhost:8080/img/171824884345575e3269f1179eba12d5af9ac32a71e84.jpg', '景区提倡文明出行,请游客朋友们自觉爱护景区花草树木,不攀爬折枝、不采挖植物、不破坏设施标牌,不随地吐痰、不乱扔垃圾。', '全天', 1, '超级管理员', '2024-04-09 20:59:45', '超级管理员', '2024-06-13 11:20:46');
INSERT INTO `sys_attractions` VALUES ('1777682811382247428', '黄山', 100.00, '黄山，古称黟山，位于安徽省黄山市境内，地处安徽省南部、黄山市北部，地跨歙县、休宁县、黟县和黄山区、徽州区，东起黄狮岭，西至小岭脚，北始二龙桥，南达汤口镇，地跨东经118°01′至118°17′、北纬30°01′至30°18′，山境南北长约40千米', '黄山，古称黟山，位于安徽省黄山市境内，地处安徽省南部、黄山市北部，地跨歙县、休宁县、黟县和黄山区、徽州区，东起黄狮岭，西至小岭脚，北始二龙桥，南达汤口镇，地跨东经118°01′至118°17′、北纬30°01′至30°18′，山境南北长约40千米', 98, 1, 'http://localhost:8080/img/171824889804268443cad7c3ee3803bcd52d86e5a7d83.jpg', '景区提倡文明出行,请游客朋友们自觉爱护景区花草树木,不攀爬折枝、不采挖植物、不破坏设施标牌,不随地吐痰、不乱扔垃圾。', '全天', 1, '超级管理员', '2024-04-09 20:59:45', 'user2', '2025-06-12 09:35:31');
INSERT INTO `sys_attractions` VALUES ('1777682811382247429', '兵马俑', 100.00, '兵马俑，即秦始皇陵兵马俑，亦简称秦兵马俑或秦俑，是第一批全国重点文物保护单位、第一批中国世界遗产，位于今陕西省西安市临潼区秦始皇陵以东1.5千米处的兵马俑坑内', '兵马俑，即秦始皇陵兵马俑，亦简称秦兵马俑或秦俑，是第一批全国重点文物保护单位、第一批中国世界遗产，位于今陕西省西安市临潼区秦始皇陵以东1.5千米处的兵马俑坑内', 100, 1, 'http://localhost:8080/img/171824895983703c377af81566bc0d905e181af34a698.jpeg', '景区提倡文明出行,请游客朋友们自觉爱护景区花草树木,不攀爬折枝、不采挖植物、不破坏设施标牌,不随地吐痰、不乱扔垃圾。', '全天', 1, '超级管理员', '2024-04-09 20:59:45', '超级管理员', '2024-06-13 11:22:41');

-- ----------------------------
-- Table structure for sys_comments
-- ----------------------------
DROP TABLE IF EXISTS `sys_comments`;
CREATE TABLE `sys_comments`  (
  `id` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `content` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '内容',
  `attractions_id` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '景点id',
  `user_id` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '用户id',
  `avatar` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '头像',
  `create_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `score` int NULL DEFAULT 0 COMMENT '评分',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '景点评论' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_comments
-- ----------------------------
INSERT INTO `sys_comments` VALUES ('1932648162241548289', '22', '1777682811382247421', 'd97f5bcc9b06e080d743554ef38b2b2d', '/img/1747203482994.jpg', 'user2', '2025-06-11 11:56:43', 'user2', '2025-06-11 11:56:43', 4);
INSERT INTO `sys_comments` VALUES ('1932648509659942913', '风景优美', '1777682811382247427', '71c45d9c17c7142b3df09e147f502f22', '/img/1749614253392.jpg', 'haha', '2025-06-11 11:58:06', 'haha', '2025-06-11 11:58:06', 5);
INSERT INTO `sys_comments` VALUES ('1932652013854199809', '不错', '1777682811382247426', '71c45d9c17c7142b3df09e147f502f22', '/img/1749614253392.jpg', 'haha', '2025-06-11 12:12:02', 'haha', '2025-06-11 12:12:02', 4);
INSERT INTO `sys_comments` VALUES ('1932652191113875457', '好', '1777682811382247428', '71c45d9c17c7142b3df09e147f502f22', '/img/1749614253392.jpg', 'haha', '2025-06-11 12:12:44', 'haha', '2025-06-11 12:12:44', 5);
INSERT INTO `sys_comments` VALUES ('1932818352887599106', '好', '1777682811382247420', 'd97f5bcc9b06e080d743554ef38b2b2d', '/img/1749650019733.jpg', 'user2', '2025-06-11 23:13:00', 'user2', '2025-06-11 23:13:00', 5);

-- ----------------------------
-- Table structure for sys_dish
-- ----------------------------
DROP TABLE IF EXISTS `sys_dish`;
CREATE TABLE `sys_dish`  (
  `id` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `restaurant_id` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '餐厅ID',
  `name` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '菜品名称',
  `price` float(10, 2) NULL DEFAULT NULL COMMENT '价格',
  `dish_type` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '菜品类型',
  `description` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '描述介绍',
  `images` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '菜品图片',
  `is_special` int NULL DEFAULT 0 COMMENT '是否特色菜(0否 1是)',
  `create_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '菜品信息' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_dish
-- ----------------------------
INSERT INTO `sys_dish` VALUES ('a21c5fd8e29f5bf1974d63e88b5f45e', '821f3377c4a343bba9ec65d763fbabb2', '北京烤鸭', 198.00, '招牌菜', '挂炉烤制的整只烤鸭，皮酥肉嫩，搭配特制甜面酱、葱丝和黄瓜条', 'http://localhost:8080/img/17472388475911617332652296092.png', 0, 'admin', '2025-05-15 09:15:23', 'admin', '2025-05-15 00:08:15');
INSERT INTO `sys_dish` VALUES ('b32ea08c423642bb857c21197e747c02', '821f3377c4a343bba9ec65d763fbabb2', '宫保鸡丁', 58.00, '热菜', '选用嫩鸡脯肉切丁，配以花生米、干辣椒和葱姜蒜爆炒，口感麻辣鲜香，甜咸适中，是餐厅的经典菜品之一。', 'http://localhost:8080/img/1747238885339yuan_5b56cbf976015fc3fa60d293331e43e7.jpg', 1, 'admin', '2025-05-15 10:18:45', 'admin', '2025-05-15 00:09:11');
INSERT INTO `sys_dish` VALUES ('c43e7hf0g41h7dh3196f85g00d7h67g', '821f3377c4a343bba9ec65d763fbabb2', '北京炸酱面', 48.00, '主食', '传统老北京风味炸酱面，肉酱香浓，配以黄瓜丝、豆芽等时令蔬菜', 'http://localhost:8080/img/1747238930029t011b084b2c697c2bac.jpg', 1, 'admin', '2025-05-15 09:26:12', 'admin', '2025-05-15 00:08:50');
INSERT INTO `sys_dish` VALUES ('c43ea08c423642bb857c21197e747d03', '932f3377c4a343bba9ec65d763fbacf3', '麻婆豆腐', 48.00, '招牌菜', '采用上等嫩豆腐，配以牛肉末和郫县豆瓣酱烹制而成，口感麻辣鲜香，豆腐嫩滑，肉末鲜香，是川菜代表作之一。', 'http://localhost:8080/img/17472390637161.png', 1, 'admin', '2025-05-15 11:24:30', 'admin', '2025-05-15 00:11:05');
INSERT INTO `sys_dish` VALUES ('d54ea08c423642bb857c21197e747e04', '932f3377c4a343bba9ec65d763fbacf3', '水煮鱼', 88.00, '招牌菜', '选用新鲜草鱼片，配以豆芽、白菜等蔬菜，浇上热油和麻辣调料，鱼肉鲜嫩，麻辣可口，是餐厅最受欢迎的菜品之一。', 'http://localhost:8080/img/1747239087809af4f4dbdda7be557b5fccd4f27126ca0.jpg', 1, 'admin', '2025-05-15 11:28:15', 'admin', '2025-05-15 00:11:28');
INSERT INTO `sys_dish` VALUES ('e65ea08c423642bb857c21197e747f05', 'a45f3d77c4a343bba9ec65d763fbc992', '清蒸龙虾', 288.00, '海鲜', '选用活体波士顿龙虾，采用传统粤式清蒸工艺，保留龙虾鲜甜原味，肉质鲜嫩弹牙，配以特制蒜蓉酱油提味，是餐厅的高端招牌菜。', 'http://localhost:8080/img/1747239227830a5caca8b4a7bd9feab9a40e81e5cfa679dccf39e.jpg', 1, 'admin', '2025-05-15 12:38:20', 'admin', '2025-05-15 00:13:48');
INSERT INTO `sys_dish` VALUES ('f76ea08c423642bb857c21197e747g06', 'a45f3d77c4a343bba9ec65d763fbc992', '白灼虾', 128.00, '海鲜', '选用新鲜活虾，采用广东传统白灼工艺烹制，虾肉鲜甜爽脆，蘸以特制酱料，保留了海鲜的原汁原味。', 'http://localhost:8080/img/1747239233530af4f4dbdda7be557b5fccd4f27126ca0.jpg', 1, 'admin', '2025-05-15 12:42:50', 'admin', '2025-05-15 00:13:56');
INSERT INTO `sys_dish` VALUES ('f76h0ki3j74k0gk6429i18j33g0k90j', '932f3377c4a343bba9ec65d763fbacf3', '干煸四季豆', 48.00, '素菜', '选用新鲜四季豆，与干辣椒、花椒、猪肉末一起爆炒，干香脆嫩', 'http://localhost:8080/img/1747239153592a5caca8b4a7bd9feab9a40e81e5cfa679dccf39e.jpg', 1, 'admin', '2025-05-15 09:50:59', 'admin', '2025-05-15 00:12:34');
INSERT INTO `sys_dish` VALUES ('g87ea08c423642bb857c21197e747h07', 'b56f3e77c4a343bba9ec65d763fbdd93', '松鼠桂鱼', 128.00, '招牌菜', '选用新鲜桂鱼，将鱼肉切花刀成鱼骨架，外层裹粉炸制金黄，浇上特制甜酸酱汁，形似松鼠，口感酥脆，味道甜酸可口。', 'http://localhost:8080/img/1747239310920a5caca8b4a7bd9feab9a40e81e5cfa679dccf39e.jpg', 1, 'admin', '2025-05-15 13:48:25', 'admin', '2025-05-15 00:15:11');
INSERT INTO `sys_dish` VALUES ('i09ea08c423642bb857c21197e747j09', 'c67f4f77c4a343bba9ec65d763fbed94', '锅包肉', 68.00, '招牌菜', '选用上等里脊肉，裹粉炸制金黄后，浇上特制甜酸酱汁，口感酥脆，肉质嫩滑，甜酸可口，是东北菜的代表作之一。', 'http://localhost:8080/img/17472393774751.png', 1, 'admin', '2025-05-15 14:26:15', 'admin', '2025-05-15 00:16:19');
INSERT INTO `sys_dish` VALUES ('j10ea08c423642bb857c21197e747k10', 'c67f4f77c4a343bba9ec65d763fbed94', '小鸡炖蘑菇', 88.00, '热锅', '选用农家散养小鸡和新鲜蘑菇，采用传统东北炖煮工艺，炖煮2小时以上，鸡肉鲜嫩，蘑菇鲜香，汤汁浓郁。', 'http://localhost:8080/img/1747239384490v2-558b34fa1b889692c28424d3d5163411_1200x500.jpg', 1, 'admin', '2025-05-15 14:30:45', 'admin', '2025-05-15 00:16:27');
INSERT INTO `sys_dish` VALUES ('j10l4om7n18o4ko0863m52n77k4o34n', 'b56f3e77c4a343bba9ec65d763fbdd93', '叫花鸡', 138.00, '招牌菜', '传统江南名菜，将鸡裹荷叶泥巴烤制，香气扑鼻，肉质鲜嫩多汁', 'http://localhost:8080/img/1747239315693af4f4dbdda7be557b5fccd4f27126ca0.jpg', 1, 'admin', '2025-05-15 10:35:12', 'admin', '2025-05-15 00:15:17');
INSERT INTO `sys_dish` VALUES ('k11ea08c423642bb857c21197e747l11', 'd78f5e77c4a343bba9ec65d763fbfa95', '牛肉拉面', 28.00, '面食', '采用传统手工拉面技艺，面条筋道爽滑，牛肉汤底清澈见底，牛肉新鲜鲜嫩。可选择不同辣度和配料，满足不同顾客需求。', 'http://localhost:8080/img/17472394460381.png', 1, 'admin', '2025-05-15 15:36:50', 'admin', '2025-05-15 00:17:27');
INSERT INTO `sys_dish` VALUES ('l12ea08c423642bb857c21197e747m12', 'e89f6e77c4a343bba9ec65d763fbfb96', '剁椒鱼头', 98.00, '招牌菜', '选用新鲜胖头鱼的鱼头，配以湖南特产剁椒蒸制而成，鱼肉鲜嫩，剁椒鲜香麻辣，是湘菜的代表作之一。', 'http://localhost:8080/img/17472394820501.png', 1, 'admin', '2025-05-15 16:48:20', 'admin', '2025-05-15 00:18:03');
INSERT INTO `sys_dish` VALUES ('m13ea08c423642bb857c21197e747n13', 'f90f7f77c4a343bba9ec65d763fbfc97', '大盘鸡', 108.00, '招牌菜', '选用农家散养鸡块，配以土豆、青椒等食材，加入新疆特色香料炖煮而成，肉质鲜嫩，味道麻辣鲜香，可搭配宽面食用。', 'http://localhost:8080/img/17472395558032.png', 1, 'admin', '2025-05-15 17:59:30', 'admin', '2025-05-15 00:19:16');
INSERT INTO `sys_dish` VALUES ('n14ea08c423642bb857c21197e747o14', 'g01f8f77c4a343bba9ec65d763fbfd98', '红烧肉', 78.00, '招牌菜', '选用五花肉，采用传统沪式红烧工艺，肉质肥而不腻，软糯入味，色泽红亮，是上海本帮菜的代表作之一。', 'http://localhost:8080/img/17472395388992a0f0dcdc9cb9d9a74bc87e4d005a44b.jpg', 1, 'admin', '2025-05-15 18:15:40', 'admin', '2025-05-15 00:18:59');

-- ----------------------------
-- Table structure for sys_favor
-- ----------------------------
DROP TABLE IF EXISTS `sys_favor`;
CREATE TABLE `sys_favor`  (
  `id` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `line_id` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '路线id',
  `name` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '名称',
  `introduce` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '介绍',
  `images` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '图片',
  `user_id` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '用户id',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '收藏' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_favor
-- ----------------------------
INSERT INTO `sys_favor` VALUES ('1801138004348977154', '1801096132717002755', '【2024新疆全新攻略】3分钟耐心看完，一定让你新疆之旅少走弯路！', '出游时间：每年的6-8月份是最合适不过了；新疆旅游线路选择（请往下看）；关于新疆旅游费用。关键看怎么玩：以10天为例：如果自己不做攻略任性玩大约8千-1万/人；做好攻略再去大约7千-8千/人；如果找小宇 接待只需要3千多元到四千元左右', 'http://localhost:8080/img/1718249460177a80f0bf5c74865d064c9682727497922.jpg', '1697436716646531073');
INSERT INTO `sys_favor` VALUES ('1932001009735331842', '09i2l7j5j4m62k07i6lm90jg3l54l520', '【青岛崂山4日游】山海城市休闲度假', '欣赏青岛红瓦绿树碧海蓝天的城市风光，登崂山感受\"海上名山第一\"的壮丽，品尝地道青岛啤酒和海鲜。', 'http://localhost:8080/img/17472369849782.png,http://localhost:8080/img/1747236988938e61f0dae1e21713ea3.img.jpg_710x360_488aef03.jpg', '1697436716646531073');
INSERT INTO `sys_favor` VALUES ('1932815986528391170', '09i2l7j5j4m62k07i6lm90jg3l54l520', '【青岛崂山4日游】山海城市休闲度假', '欣赏青岛红瓦绿树碧海蓝天的城市风光，登崂山感受\"海上名山第一\"的壮丽，品尝地道青岛啤酒和海鲜。', 'http://localhost:8080/img/17472369849782.png,http://localhost:8080/img/1747236988938e61f0dae1e21713ea3.img.jpg_710x360_488aef03.jpg', 'd97f5bcc9b06e080d743554ef38b2b2d');

-- ----------------------------
-- Table structure for sys_forum
-- ----------------------------
DROP TABLE IF EXISTS `sys_forum`;
CREATE TABLE `sys_forum`  (
  `id` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `title` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '标题',
  `content` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '内容',
  `create_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '资讯' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_forum
-- ----------------------------
INSERT INTO `sys_forum` VALUES ('1777689383319744513', '松峰山一日游攻略', '<p>一、景点概况</p><p>松峰山，古称金源乳峰，位于哈尔滨市东南85公里的阿城区，是张广才岭生物群余脉的一部分。这座山海拔627米，不仅是东北地区八大名山之一，还被誉为龙江第一秀，足见其景色之秀美。</p><p>二、景区交通攻略</p><p>从哈尔滨市出发，可以选择自驾或者乘坐公共交通工具前往。自驾的朋友们可以选择沿哈牡高速公路前行，然后转入阿横公路，再转入峰铁公路，最后到达目的地。公共交通则可以选择先乘坐地铁或公交到达阿城区，然后再转乘当地的旅游巴士直达景区。</p><p>三、游玩行程</p><p>建议游客们早上7点左右出发，大约9点左右到达景区。首先可以参观山上的古建筑群，如玉皇阁、万佛楼等，感受古人的智慧和艺术。然后可以沿着山路行进，欣赏沿途的风景，体验爬山的乐趣。到达山顶后，可以俯瞰四周的美景，让人心旷神怡。下山后，可以在山脚下的餐厅享用当地的美食。</p><p>四、美食推荐</p><p>在松峰山游玩的过程中，游客们可以尝试当地的美食。推荐品尝阿城区的传统菜肴，如红烧肉、炖排骨等，还有当地的特色小吃如煎饼果子、豆腐脑等。</p><p>五、开放时间</p><p>景区的开放时间通常为每天早上7点到下午5点。需要注意的是，景区可能会根据季节和天气情况调整开放时间，所以游客们最好提前查询相关信息。</p><p>六、注意事项</p><p>在游玩过程中，游客们需要注意安全，特别是在爬山的过程中要小心谨慎。同时也要注意保护环境，不乱扔垃圾。在景区内不要随意采摘和破坏植物。如果需要帮助，可以联系景区工作人员。</p>', '超级管理员', '2024-04-09 21:25:52', '超级管理员', '2024-04-09 21:25:52');
INSERT INTO `sys_forum` VALUES ('1801138261086519297', '东南亚国家旅游业加快复苏（国际视点）', '<p class=\"ql-align-justify\">	今年以来，东南亚国家旅游业加快复苏。据东盟旅游协会最新报告，2024年第一季度，前往该地区的国际游客人数大幅增长，泰国、马来西亚和新加坡等热门旅游目的地的酒店入住率和航班客流量显著增加，旅游业预计成为该地区全年经济增长的重要推动力。当前，东南亚国家正加快完善旅游基础设施，提升旅游服务质量，提高地区旅游业竞争力，打造多样化的旅游目的地。</p><p class=\"ql-align-justify\">	<strong>旅游业复苏带动多行业增长</strong></p><p class=\"ql-align-justify\">	优美的自然风光、古老的寺庙遗迹、多彩的民族文化……东南亚地区独具特色的旅游资源，吸引着世界各地的旅行者。</p><p class=\"ql-align-justify\">	泰国总理府发言人猜·瓦差隆日前介绍，今年前5个月泰国共接待外国游客1476万人次，比去年同期增长38%，带来超过7000亿泰铢（1元人民币约合5.11泰铢）的收入。</p><p class=\"ql-align-justify\">	截至今年5月中旬，泰国已接待外国游客超过1300万人次，同比增长40%，旅游业收入超过6300亿泰铢。仅4月份宋干节活动期间，泰国就吸引近30万游客，收入超2.9亿泰铢。泰国国家旅游局局长塔佩妮告诉记者，泰国旅游业增长势头强劲，带动住宿、餐饮、交通、购物等多个行业增长，成为拉动泰国经济发展的重要动力。预计今年第二季度泰国将吸引约827万人次的外国旅客，带来约3700亿泰铢的收入。</p><p class=\"ql-align-justify\">	今年第一季度，多个东南亚国家旅游业迎来快速增长。其中，越南接待外国游客超过460万人次，同比增长72%。马来西亚吸引外国游客580万人次，同比增长32.5%；印度尼西亚接待外国游客超过300万人次，创下近4年来最高水平；柬埔寨接待近160万人次外国游客，同比增长超20%；老挝接待外国游客超过110万人次，同比增长36%。</p><p class=\"ql-align-justify\">	亚洲开发银行发布的《2024年亚洲发展展望（4月版）》指出，在旅游业复苏、内需强劲等因素带动下，亚太地区发展中经济体继续保持韧性增长。国际货币基金组织预测，得益于旅游业的良好发展，2024年柬埔寨经济增长率将超过6%。越南预计全年将接待外国游客1700万—1800万人次、国内游客1.1亿人次，旅游业总收入约840万亿越南盾（1元人民币约合3513越南盾）。</p><p class=\"ql-align-justify\">	马来西亚旅游、艺术及文化部部长张庆信表示，东南亚国家旅游业强劲复苏将为地区国家带来更多就业机会。东盟秘书长高金洪表示，东盟致力于促进本地区旅游业发展，旅游业对于推动地区经济增长发挥着重要作用。</p><p class=\"ql-align-justify\">	<strong>打造行业可持续发展新亮点</strong></p><p class=\"ql-align-justify\">	今年以来，东南亚国家出台多项举措，促进旅游业持续增长，提高旅游业整体竞争力。新加坡旅游局正在制定\"旅游业2040\"长期战略，发展健康养生旅游是重点项目之一。新加坡永续发展与环境部部长傅海燕表示，新加坡计划在该国南部的滨海堤坝附近，建造一个崭新的、以健康养生为主题的景点，利用周边丰富的旅游资源为游客提供全新体验。该项目预计在2030年底前落成。</p><p class=\"ql-align-justify\">	柬埔寨旅行社协会主席蔡秀玲表示，柬埔寨正在采取多项措施提升旅游业整体质量和吸引力，发展原生态旅游是重点方向之一。她说，白马、贡布、戈公和西哈努克4个沿海省份拥有多样的自然美景和生态旅游资源，是柬埔寨旅游业的核心亮点。当地政府将在传统的海滩度假基础上，推出森林探险、山地徒步和运河游览等一系列旅游项目，让游客沉浸式体验柬埔寨丰富多彩的自然景观和文化遗产。</p><p class=\"ql-align-justify\">	泰国国家旅游局近日启动了一项名为\"365天，畅游二线城市\"的试点项目，旨在深入挖掘曼谷以外城市的旅游资源，如进一步开发北碧府、大城府等地资源，打造更多热门旅游目的地。泰国政府希望通过该项目，帮助本国旅游业实现多元发展，缓解曼谷旅游过度集中的压力，并将旅游经济效益辐射至更多地区。</p><p class=\"ql-align-justify\">	2024年是老挝国家旅游年，老挝政府制定了一系列短期和中长期发展战略，以提升旅游业发展水平。老挝旅游部门正大力推动老挝语、英语和中文等多语种宣传计划，制作旅游信息手册分发给游客，并在社交媒体平台上广泛宣介旅游景点。此外，老挝政府全年将举办近80项重要人文交流促进活动，例如在华潘省等多个省开展民族食品制作、\"一区一品\"商品展示及市场博览会等活动，在琅南塔等省举办划船比赛、马拉松赛和自行车赛等多项赛事。老挝新闻文化和旅游部表示，将继续开发更多旅游产品，完善旅游业配套服务，以吸引更多国际游客。</p><p class=\"ql-align-justify\">	越南旅游总局加大了在全球的推介力度，并与农业、工业、贸易等其他部门对接，以开发更多旅游产品、拉动游客消费。</p><p class=\"ql-align-justify\">	<strong>中国游客助力地区旅游业发展</strong></p><p class=\"ql-align-justify\">	中国游客市场是东南亚国家吸引外国游客的重点之一。中方自2023年12月1日起对马来西亚实施单方面免签入境政策，马方也宣布同日起对中国公民实施免签证便利措施。今年以来，中国又同新加坡、泰国签署互免签证协定。</p><p class=\"ql-align-justify\">	自3月1日中泰互免签证协定生效以来，中国游客访泰热度持续攀升。泰方数据显示，今年一季度泰国累计接待中国游客超过175万人次，在各国游客中位居第一。泰国国家旅游局日前与银联国际签署国际旅游战略合作意向书，商定在品牌宣传、营销推广、数据共享等领域深化合作。塔佩妮表示，中国市场潜力巨大，是泰国重要的国际旅游客源地。\"泰国政府高度重视中国游客在泰旅行体验。我们与银联国际的合作，将为中国游客提供更多便利，增强他们赴泰旅游的信心，推进泰中两国人文交流不断发展。\"塔佩妮说。</p><p class=\"ql-align-justify\">	马来西亚旅游促进局总监马诺哈兰表示，马中双方免签政策施行第一个月就看到明显效果。当月，来自中国的游客数量达16.8万人次，比2023年11月增加35.1%。马来西亚移民局日前宣布，将进一步优化中国游客入境程序，包括免除出示经济能力证明和在马期间住宿证明等文件。马来西亚中国公共关系协会副会长颜天禄表示，吸引更多中国游客到访，将促进马来西亚旅游业持续增长，同时带动酒店、餐饮、交通和零售等相关行业发展。</p><p class=\"ql-align-justify\">	2024年是中柬人文交流年。蔡秀玲表示，中国游客一直是柬埔寨旅游市场的主力军。柬埔寨正推出多项新举措，包括增加直飞航线、简化签证手续以及联合开展市场推广活动等，提升中国游客在柬埔寨的旅行体验。\"柬中人文交流年\"不仅可以增强旅游合作，也有助于进一步增进两国人民的友好情感。\"蔡秀玲说。（记者白元琪）</p><p><br></p>', '超级管理员', '2024-06-13 14:23:20', '超级管理员', '2024-06-13 14:23:20');
INSERT INTO `sys_forum` VALUES ('1801138327436214274', '端午假期兰州市接待游客290.266万人次 旅游总花费214688.491万元', '<p>	兰州市文旅局最近发布消息，全市在端午假期期间接待游客人次达到了290.266万人次，同比增长了28.14%。旅游总花费也达到了214688.491万元，同比增长了35.62%。同时，兰州市32家星级饭店的入住率达到了37.45%。根据兰州市文旅局的统计数据，这个假期期间全市旅游市场呈现出了持续增长的趋势。旅游人次的增长主要得益于端午节假日长、天气适宜以及各大旅游景点的促销活动等因素。未来将继续加强旅游市场的监管和规划，提升旅游服务质量和水平，推动全市旅游市场的持续健康发展。</p><p>	据报道，作为今年夏季旅游高峰的开端，兰州市的端午假期文旅消费市场在去年高位运行的基础上保持了增长态势。值得注意的是，本地游和周边游的需求显著增长，导致租车自驾在端午节期间持续火热，相关订单数量大幅增加。此外，吃粽子、挂香包等各种传统民俗活动也备受青睐，尤其是在\"新中式\"旅游方面，逐渐成为了新的潮流。兰州市的文旅市场在端午假期出现了明显的变化，人们更加注重旅游体验和个性化需求，对传统民俗活动和新型旅游方式的需求也逐渐增加。租车自驾和\"新中式\"旅游方式的兴起，更是成为了今年端午假期的一大亮点。在兰州市的文化和旅游市场，本地游和周边游的市场份额不断增加，特别是针对年轻人的\"新中式\"旅游方式越来越受到欢迎。</p><p>	另外，随着暑假旅游高峰即将到来，跨境旅游市场正在迎来加速复苏。</p>', '超级管理员', '2024-06-13 14:23:35', '超级管理员', '2024-06-13 14:23:35');
INSERT INTO `sys_forum` VALUES ('1801138410303078402', '乡村旅游数字提升行动启动', '<p>乡村旅游数字提升行动是文化和旅游部促进数字经济与旅游业深度融合发展的一项重要举措，旨在将新兴技术与在地资源相结合，推动产业转型升级、培育壮大新型消费，同时吸引更多有志于乡村全面振兴的平台机构、社会力量和达人创客投身乡村旅游发展，促进文旅深度融合、推动城乡共同富裕。</p><p>2023年以来，乡村旅游数字提升行动通过开展立体展示、专题推广、培训扶持等系列活动，惠及全国31个省份1138个县域超2万个乡村旅游经营主体，直接带来乡村游客近2000万人次，探索出\"乡村旅游+数字经济\"发展路径，成为各地推动乡村旅游提质升级、放大乡村旅游带动效益的重要抓手，为消费增长和创新发展注入动能。</p><p>2024年乡村旅游数字提升行动进一步拓展行动范围、集合优质资源，指导更多互联网平台助力乡村文旅拥抱数字时代。乡村旅游数字提升行动将持续吸纳更多平台、企业参与行动，支持各地结合实际情况和发展需求，因地制宜、量力而行，实施一批辐射面广、带动性强的乡村旅游数字提升项目，培育乡村旅游新业态、新场景、新体验，促进数字技术与实体经济深度融合，激发乡村旅游内生动力和县域旅游发展潜力。</p>', '超级管理员', '2024-06-13 14:23:55', '超级管理员', '2024-06-13 14:23:55');
INSERT INTO `sys_forum` VALUES ('1801138479702032385', '五一出行数据 悠家民宿告诉你旅游现在有多火', '<p>五一假期已然过去</p><p>文化和旅游部6日发布的数据显示</p><p>全国国内旅游出游人次达到惊人的2.95亿</p><p>较去年同期增长7.6%，</p><p>与2019年同期相比，更是增长了28.2%!</p><p>国内游客出游总花费高达1668.9亿元，</p><p>同比增长12.7%，较2019年同期增长13.5%</p><p>文旅活动丰富多彩，满足游客多元需求</p><p>这个五一，从城市到乡村，从传统文化到现代艺术，各级文化和旅游部门精心策划了各类特色旅游产品和文化活动。</p><p>全国各级公共图书馆、文化馆(站)免费开放，为公众提供了丰富的公共文化产品。</p><p>村晚、广场舞、群众歌咏等群众文化活动，让游客在旅途中也能感受到浓厚的文化氛围。</p><p>文旅消费持续升温，惠民措施频出</p>', '超级管理员', '2024-06-13 14:24:12', '超级管理员', '2024-06-13 14:24:12');
INSERT INTO `sys_forum` VALUES ('1801138561998471169', '中国现代化设施、文化体验等吸引越来越多新西兰游客', '<p class=\"ql-align-justify\">	<strong>中新网6月12日电</strong>&nbsp;随着全球旅游业的复苏，\"跨境深度体验游\"日益流行，新西兰旅游从业者正想办法打造符合中国游客口味的旅游产品。而中国多样化的文化体验及便利的支付等措施，也让新西兰游客对赴中国旅游越来越感兴趣。</p><p class=\"ql-align-justify\">	据新西兰\"乡音\"网报道，新西兰旅游局亚洲区总经理华夫贝克(Gregg Wafelbakker)称，如今中国游客的偏好已经转变，他们对\"沉浸式体验、独特目的地\"的需求日益增长。他预计中国游客的旅游需求会持续增长。</p><p class=\"ql-align-justify\">	新西兰旅游供应商黄思辉(Huang Sihui，音译)也证实了这种转变。他称，受中国游客欢迎的新西兰目的地包括霍比屯(《指环王》《霍比特人》电影拍摄地)，以及皇后镇骑马、库克山冰川徒步旅行、达尼丁城堡之旅，甚至狩猎探险等活动。</p><p class=\"ql-align-justify\">	随着中国游客越来越依赖社交媒体进行旅行规划，个人用户生成的内容和\"网红\"推荐发挥着至关重要的作用。新西兰旅游局正积极与一些社交媒体平台合作，推出\"避暑游\"\"慢游\"等活动来吸引游客。</p><p class=\"ql-align-justify\">	在新西兰吸引中国游客的同时，不少新西兰人对中国的深度游也越来越感兴趣，中新两国间航班的增加便利了他们的行程。李女士(Lisa Li)就职于新西兰的一家旅行社，她最近带领一个旅游团前来中国旅行。</p><p class=\"ql-align-justify\">	李女士称，现代化的设施、多样化的文化体验和合理的机票价格等因素是吸引新西兰游客的主要因素。值得注意的是，中国数字支付平台的简化和便利给她的团队带来了更多惊喜，解决了新西兰游客无现金旅行的潜在担忧。</p><p><br></p>', '超级管理员', '2024-06-13 14:24:31', '超级管理员', '2024-06-13 14:24:31');
INSERT INTO `sys_forum` VALUES ('1801138629505794049', '黔东南2024年\"端午\"假日文化旅游市场平稳有序', '<p>2024年\"端午\"假日期间，按照省委省政府及州委州政府工作安排，全州上下盯紧旅游市场安全，切实做好文旅市场监管、安全生产、值班值守、运行监测等各项服务保障工作。假日期间，全州文旅活动亮点纷呈，旅游产品优惠丰富，文化旅游市场平稳有序。</p><p>用心加强宣传\"引客\"。节前全网推出《【6月旅游月历】初夏已至，来黔东南开启对美好生活的向往》《 \"粽\"情黔东南 端午好好玩！》《精品旅游线路 | 这个夏天来贵州开启\"四宝\"之旅，一次旅行，多元体验》等内容，及时发布黔东南州\"端午\"假日重大活动信息及精品线路、旅游攻略。节假日期间，央视《晚间新闻》播出新闻《家国端午 文脉流长·粽叶飘香》，报道了台江县的五彩姊妹粽习俗；央视新闻频道《新闻直播间》报道《贵州榕江 ：\"村超\"四强争夺赛 以球会友过端午》《端午·贵州镇远：龙舟有个性，拼搏赢好运》；央视《道德观察》（日播版）播出《端午好时节——粽米香 同欢乐》，关注施秉县双井镇龙塘村苗家端午包粽子比赛活动。同时，村BA、村超、姑妈篮球赛、村歌大赛、侗族大歌唱响施秉云台山等多项活动广受中央和省各级媒体和平台关注。</p><p>精心研究谋划\"留客\"。精心组织人员摸清文体旅活动底数，对活动时间、活动地点、活动规模、活动内容、活动预案、举办单位等核心内容掌握清楚。划龙舟活动，做到定人、定时、定点，全面掌握下水划龙舟数量、活动时间、下水码头等信息。同时，结合固定的节庆活动和临时节庆活动实际，提前谋划、提前做预案和提前向全网发布活动时间和内容，给予省内外旅行社足够的线路安排、宣传和组团时间，推出黔东南特色精品旅游线路，吸引各地游客前来沉浸式体验消费。</p><p>全心筹备活动\"欢客\"。\"端午\"期间，镇远县举办了2024年民体杯龙舟、独竹漂比赛暨国家历史文化名城镇远第四十届赛龙舟文化节活动，游客不仅能观看到精彩的比赛，还可以观看文艺表演，让广大游客能享受到丰富多彩的文化大餐</p>', '超级管理员', '2024-06-13 14:24:47', '超级管理员', '2024-06-13 14:24:47');
INSERT INTO `sys_forum` VALUES ('1801138708337737730', '整治鼓浪屿\"宰客链\"，守护厦门旅游\"金字招牌\"', '<p>鼓浪屿是世界文化遗产，是人们耳熟能详的风景名胜。然而，近期不断有游客反映，鼓浪屿旅游套路多、花费高、体验差。据总台记者蹲点暗访，当地形成了一条隐蔽交错、根深蒂固的\"灰色产业链\"。从出租车司机忽悠游客到旅行社买高价船票，到商家以次充好、销售假冒伪劣产品，游客稍不留神，就会在套路中越陷越深。</p><p><br></p><p>6月8日，央视新闻曝光鼓浪屿旅游市场相关问题后，厦门市表示诚恳接受媒体监督，认真对照排查，立即采取行动，坚决整治整改。相关部门依法从严处置有关违法行为。当天中午，厦门市成立鼓浪屿旅游市场秩序专项整治联合工作组，对鼓浪屿五家涉事单位及两家涉事旅行社门市部责令停业整顿，对涉事导游暂扣导游证，并注销相关违法违规驾驶员岗位服务证。</p><p>\"不到鼓浪屿，就等于没到厦门\"，鼓浪屿是很多游客来到厦门的首选景区，每逢假期更是游客如潮，今年五一假期就累计接待游客21.8万人次。庞大的市场规模、良莠不齐的服务供给，给当地实施监管带来一些难题。不过，越是游客数量众多，就越要严格监管红线、创新监管手段，回应群众对文旅高质量发展的期待。</p><p>整治旅游乱象，维护良好的旅游市场秩序，强化联查联管联治，形成高效协同的监管模式是首要保障。对于不法旅游从业者形成\"灰色产业链\"的问题，厦门市场监管、文旅、交通等部门理应加大配合力度，打破部门壁垒、完善信息互通，打好监管\"组合拳\"。比如，扎实做好12345热线办理工作，让游客感受到\"一键举报\"的高效和实效。只有多措并举做好事前监管、事中监控、事后处罚，才能发挥治理乱象的\"釜底抽薪\"之效。</p>', '超级管理员', '2024-06-13 14:25:06', '超级管理员', '2024-06-13 14:25:06');

-- ----------------------------
-- Table structure for sys_hotel
-- ----------------------------
DROP TABLE IF EXISTS `sys_hotel`;
CREATE TABLE `sys_hotel`  (
  `id` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `attractions_id` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '景区id',
  `attractions` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '景区',
  `name` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '名称',
  `address` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '地址',
  `introduce` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '介绍',
  `images` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '图片',
  `state` int NULL DEFAULT 0 COMMENT '状态',
  `create_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '酒店' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_hotel
-- ----------------------------
INSERT INTO `sys_hotel` VALUES ('1777686297926807550', '1777682811382247426', '丽江古城', '金悦源酒店(丽江古城大水车店)', '大研古镇 | 距丽江古城步行910米', '酒店位于世界文化遗产——大研古城玉河走廊兰花街，毗邻大水车、红太阳广场，东接龙潭公园，地理位置得天独厚。\n酒店巧妙融合了纳西文化特色和现代时尚元素。酒店在保留纳西民居精髓的同时，也被赋予了新的时代气息。酒店拥有多种房型客房供您选择，可满足顾客朋友不同的入住需求。\n酒店地处古城区玉河走廊兰花街大水车旁，并配备专线前往香格里拉、拉市海茶马古道、玉龙雪山、虎跳峡、束河古镇、黑龙潭等著名景点。酒店环境优雅，低调中不失奢华之美，这里是为懂生活的您精心打造的宜人雅居。', 'http://localhost:8080/img/17182502292711mc4i12000d23y98959AE_W_1080_808_R5_D.jpg,http://localhost:8080/img/17182502321471mc6v12000d23xa7y9857_W_1080_808_R5_D.jpg', 1, '超级管理员', '2024-04-09 21:13:36', '超级管理员', '2024-06-13 11:43:54');
INSERT INTO `sys_hotel` VALUES ('1777686297926807551', '1777682811382247426', '丽江古城', '榕逸美宿客栈(丽江古城店)', '大研古镇 | 距丽江古城步行1.2公里', '客栈轻奢简约风格，给人一种非常轻松愉快的感觉，给住进来的你们营造了一个明亮宁静的环境和氛围！房间的面积都比较大，全智能客房、恒洁智能马桶、恒洁花洒、舒达床垫、坚果投影、中央空调等，有大大的落地窗可观景、喝茶、看书、拍照了，房间有大床，双床家庭房及 loft 等景观房间供大家选择；大厅有超大的茶桌，提供免费的普洱茶供你品尝，客栈的每一个角落都可以成为摄影布景，喜欢拍照的你们赶紧行动起来吧！', 'http://localhost:8080/img/17182591920491mc1o12000cyfronxCF0E_W_1080_808_R5_D.jpg', 1, '超级管理员', '2024-04-09 21:13:36', '超级管理员', '2024-06-13 14:13:14');
INSERT INTO `sys_hotel` VALUES ('1777686297926807552', '1777682811382247426', '丽江古城', '致家民宿(丽江古城店)', '丽江市区 | 距丽江古城步行1.2公里', '本店位于丽江古城网红夜市忠义市场，5596旁边，步行几分钟到古城，民宿对面就是丽江水果批发市场。房间24小时热水，独立网络，本店期待您的到来，祝您旅途愉快！', 'http://localhost:8080/img/17182592430771mc0n12000e6e0zrj4068_W_1080_808_R5_D.jpg', 1, '超级管理员', '2024-04-09 21:13:36', '超级管理员', '2024-06-13 14:14:05');
INSERT INTO `sys_hotel` VALUES ('1777686297926807553', '1777682811382247426', '丽江古城', '谷子里度假庭院', '大研古镇 | 距丽江古城步行590米', '客栈设施设备先进完善，功能齐全，客房24小时热水、全部房间无线网络覆盖、全部房间电热毯、电吹风、电水壶、洗衣服务、行李寄存；老板都是退伍军人，热情好客，欢迎来自五湖四海的朋友光临，并愿意为旅客提供量身订做的旅行建议，这里适合情侣的甜蜜度假、好朋友的结伴出游、亦或者一个人的单独出行、院子绿意临窗，宁静而雅致，闲暇时坐在小院子里泡一壶普洱茶，跟来自五湖四海的朋友聊天品茶；享受丽江的柔软阳光，慵懒地看书喝茶享受生活！', 'http://localhost:8080/img/17182592826421mc0n12000e6e0zrj4068_W_1080_808_R5_D.jpg', 1, '超级管理员', '2024-04-09 21:13:36', '超级管理员', '2024-06-13 14:14:44');
INSERT INTO `sys_hotel` VALUES ('1777686297926807554', '1777682811382247426', '丽江古城', '唯我所有.静谧花园Quiet Garden客栈(丽江古城店)', '大研古镇 | 距丽江古城步行920米', '客栈坐落于大研古镇的丽江，会让您在丽江拥有别样的体验，开展一段难忘的旅行。从酒店到丽江三义机场，到丽江火车站均很便捷。包括四方街和丽江古城都在酒店周边，对于入住旅客想在该地区畅游会很方便。优美的环境，再搭配上细致周到的服务，酒店的休闲区定能满足您的品质需求。漫步在民宿的庭院，感受生活的宁静与美好,在这里,你可以静听风雨.也可以观赏星辰,你可以忘却烦恼,停下脚步,给心灵放个假,享受生活。', 'http://localhost:8080/img/17182593557670203412000d0c80enB572_W_1080_808_R5_D.jpg', 1, '超级管理员', '2024-04-09 21:13:36', '超级管理员', '2024-06-13 14:15:57');
INSERT INTO `sys_hotel` VALUES ('1777686297926807555', '1777682811382247426', '丽江古城', '丽江宝祥居·空中花园观景酒店', '大研古镇 | 距丽江古城步行910米', '宝祥居是八河区域较高的建筑之一，天台早可远眺玉龙雪山，晚可观古城夜景；同时客栈天台设有餐厅，提供早餐，也自助烧烤等。客栈工作人员热情好客，为您提供专业的旅游咨询和票务预定服务，让您在丽江的旅途玩得放心。', 'http://localhost:8080/img/17182593932580AD47120008x509hr7D11_W_1080_808_R5_D.jpg', 1, '超级管理员', '2024-04-09 21:13:36', '超级管理员', '2024-06-13 14:16:35');
INSERT INTO `sys_hotel` VALUES ('1777686297926807556', '1777682811382247426', '丽江古城', ' 后樂LIFE·设计观景酒店', '大研古镇 | 距丽江古城步行910米', '丽江后乐设计师精品民宿位于大研古镇，距离古镇市一中入口步行约几分钟路程。\n民宿配有水循环地暖、中央空调、乳胶床垫、鹅绒被、多类型睡枕、TOTO卫浴、英国洗护品，儿童用品，防晒用品，另提供欢迎水果、茶点、炖品、免费早餐等。\n民宿还可提供至少30多人以上的会议场地、设施和配套用品。', 'http://localhost:8080/img/17182594465741mc4u12000b5nu95c2DE0_W_1080_808_R5_D.jpg', 1, '超级管理员', '2024-04-09 21:13:36', '超级管理员', '2024-06-13 14:17:29');
INSERT INTO `sys_hotel` VALUES ('1777686297926807557', '1777682811382247426', '丽江古城', '树洞里·star设计师民宿(丽江古城大水车店)', '大研古镇 | 距丽江古城步行910米', '院内四季花香，环境优美。装修轻奢，既具纳西庭院风格更具现代时尚风格，和谐自然。你可以在鲜花包围的院内品茶；柔软的摇椅上荡秋千；舒适的睡椅上享受柔软的阳光。\n每个房间均配备冷暖空调、42英寸超薄液晶电视，24小时高温热水，原装品牌洗发水及沐浴露，电吹风，无线网络等设备。\n自助洗衣机，自助烘干机。', 'http://localhost:8080/img/17182595003760203c12000b43gl75E013_W_1080_808_R5_D.jpg', 1, '超级管理员', '2024-04-09 21:13:36', '超级管理员', '2024-06-13 14:18:22');
INSERT INTO `sys_hotel` VALUES ('1777686297926807558', '1777682811382247426', '丽江古城', '雅客居.静谧花园Quiet Garden客栈(丽江古城店)', '大研古镇 | 距丽江古城步行910米', '客栈是一家丽江古城中心位置的新中式中高端客栈，距离四方街几分钟，渣渣米线，网红酒吧街，木府五分钟，一进三院,两个花园，有厨房，餐厅，茶室，两个花园休闲公区，配有几套户外赏景桌椅，房间设施配置齐全，典雅大气，顾家乳胶床垫，慕思乳胶枕头，全系九牧智能洁具，全屋欧瑞博智能唤醒，高端布草，实木榻榻米沙发可拉开变床，整体典雅大气上档次，地理位置优越，值得入住。', 'http://localhost:8080/img/17182595419651mc6k12000ccot7dd01BD_W_1080_808_R5_D.jpg', 1, '超级管理员', '2024-04-09 21:13:36', '超级管理员', '2024-06-13 14:19:04');
INSERT INTO `sys_hotel` VALUES ('1777686297926807559', '1777682811382247426', '丽江古城', '花神·云墅设计师酒店(丽江古城大水车店)', '大研古镇 | 距丽江古城步行910米', '美宿比邻丽江古城大水车，位于国家5A级风景区丽江古城北门。背靠象山面朝古城，独栋别墅通透无遮挡房型设计让您可以尽情领略纳西人文风光意境。客栈由国内一流设计师倾心打造。古城北门外闹中取静的巷子内，步行五分钟就可以到古城，周边餐饮超市云集，出行便利，交通发达。一对一管家24小时为您服务！', 'http://localhost:8080/img/17182595888420205f1200098w85ceE354_W_1080_808_R5_D.jpg', 1, '超级管理员', '2024-04-09 21:13:36', '超级管理员', '2024-06-13 14:19:50');

-- ----------------------------
-- Table structure for sys_hotel_item
-- ----------------------------
DROP TABLE IF EXISTS `sys_hotel_item`;
CREATE TABLE `sys_hotel_item`  (
  `id` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `hotel_id` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '酒店id',
  `name` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '名称',
  `price` float(10, 2) NULL DEFAULT NULL COMMENT '价格',
  `num` int NULL DEFAULT NULL COMMENT '数量',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '房型' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_hotel_item
-- ----------------------------
INSERT INTO `sys_hotel_item` VALUES ('1777686363106291713', '1777686297926807550', '标准间', 100.00, 6);
INSERT INTO `sys_hotel_item` VALUES ('1777686400964079617', '1777686297926807550', '大床房', 200.00, 7);
INSERT INTO `sys_hotel_item` VALUES ('1777686449932578817', '1777686297926807550', '家庭房', 300.00, 7);
INSERT INTO `sys_hotel_item` VALUES ('1895693150773055489', '1777686297926807551', '大床房', 298.00, 18);
INSERT INTO `sys_hotel_item` VALUES ('1895693266892361729', '1777686297926807551', '单人间', 68.00, 4);
INSERT INTO `sys_hotel_item` VALUES ('1895693362358915074', '1777686297926807552', '大床房', 158.00, 2);
INSERT INTO `sys_hotel_item` VALUES ('1895693437864775682', '1777686297926807552', '单人间', 50.00, 5);
INSERT INTO `sys_hotel_item` VALUES ('1895693572233498626', '1777686297926807553', '大床房', 550.00, 49);
INSERT INTO `sys_hotel_item` VALUES ('1895693646602702850', '1777686297926807553', '豪华双人间', 1280.00, 19);
INSERT INTO `sys_hotel_item` VALUES ('1895693765041459202', '1777686297926807555', '标准房', 80.00, 50);
INSERT INTO `sys_hotel_item` VALUES ('1895693845043613698', '1777686297926807555', '豪华单人间', 2800.00, 3);

-- ----------------------------
-- Table structure for sys_hotel_order
-- ----------------------------
DROP TABLE IF EXISTS `sys_hotel_order`;
CREATE TABLE `sys_hotel_order`  (
  `id` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `hotel_id` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '酒店id',
  `name` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '名称',
  `introduce` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '简介',
  `images` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '图片',
  `num` int NULL DEFAULT NULL COMMENT '人数',
  `time` datetime NULL DEFAULT NULL COMMENT '预约时间',
  `people` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '信息',
  `state` int NULL DEFAULT 0 COMMENT '状态',
  `user_id` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '用户id',
  `item_id` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '房型id',
  `item_name` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '房型',
  `price` float(10, 2) NULL DEFAULT NULL COMMENT '价格',
  `create_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '酒店预约' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_hotel_order
-- ----------------------------
INSERT INTO `sys_hotel_order` VALUES ('1801138914433253378', '1777686297926807550', '金悦源酒店(丽江古城大水车店)', '酒店位于世界文化遗产——大研古城玉河走廊兰花街，毗邻大水车、红太阳广场，东接龙潭公园，地理位置得天独厚。\n酒店巧妙融合了纳西文化特色和现代时尚元素。酒店在保留纳西民居精髓的同时，也被赋予了新的时代气息。酒店拥有多种房型客房供您选择，可满足顾客朋友不同的入住需求。\n酒店地处古城区玉河走廊兰花街大水车旁，并配备专线前往香格里拉、拉市海茶马古道、玉龙雪山、虎跳峡、束河古镇、黑龙潭等著名景点。酒店环境优雅，低调中不失奢华之美，这里是为懂生活的您精心打造的宜人雅居。', 'http://localhost:8080/img/17182502292711mc4i12000d23y98959AE_W_1080_808_R5_D.jpg,http://localhost:8080/img/17182502321471mc6v12000d23xa7y9857_W_1080_808_R5_D.jpg', 1, '2024-06-13 08:00:00', '{\"name\":\"张三\",\"tel\":\"4161651\",\"idCard\":\"3123456\"}', 5, '1697436716646531073', '1777686363106291713', '标准间', 100.00, '超级管理员', '2024-06-13 14:25:55', '超级管理员', '2025-06-09 21:49:08');
INSERT INTO `sys_hotel_order` VALUES ('1895693946621267969', '1777686297926807550', '金悦源酒店(丽江古城大水车店)', '酒店位于世界文化遗产——大研古城玉河走廊兰花街，毗邻大水车、红太阳广场，东接龙潭公园，地理位置得天独厚。\n酒店巧妙融合了纳西文化特色和现代时尚元素。酒店在保留纳西民居精髓的同时，也被赋予了新的时代气息。酒店拥有多种房型客房供您选择，可满足顾客朋友不同的入住需求。\n酒店地处古城区玉河走廊兰花街大水车旁，并配备专线前往香格里拉、拉市海茶马古道、玉龙雪山、虎跳峡、束河古镇、黑龙潭等著名景点。酒店环境优雅，低调中不失奢华之美，这里是为懂生活的您精心打造的宜人雅居。', 'http://localhost:8080/img/17182502292711mc4i12000d23y98959AE_W_1080_808_R5_D.jpg,http://localhost:8080/img/17182502321471mc6v12000d23xa7y9857_W_1080_808_R5_D.jpg', 3, '2025-03-14 08:00:00', '{\"name\":\"啥\",\"tel\":\"13275605307\",\"idCard\":\"35467564512234575645\"}', 1, 'd97f5bcc9b06e080d743554ef38b2b2d', '1777686363106291713', '标准间', 100.00, 'user2', '2025-03-01 12:33:52', '超级管理员', '2025-03-01 12:35:07');
INSERT INTO `sys_hotel_order` VALUES ('1895694140968538113', '1777686297926807553', '谷子里度假庭院', '客栈设施设备先进完善，功能齐全，客房24小时热水、全部房间无线网络覆盖、全部房间电热毯、电吹风、电水壶、洗衣服务、行李寄存；老板都是退伍军人，热情好客，欢迎来自五湖四海的朋友光临，并愿意为旅客提供量身订做的旅行建议，这里适合情侣的甜蜜度假、好朋友的结伴出游、亦或者一个人的单独出行、院子绿意临窗，宁静而雅致，闲暇时坐在小院子里泡一壶普洱茶，跟来自五湖四海的朋友聊天品茶；享受丽江的柔软阳光，慵懒地看书喝茶享受生活！', 'http://localhost:8080/img/17182592826421mc0n12000e6e0zrj4068_W_1080_808_R5_D.jpg', 1, '2025-03-13 08:00:00', '[{\"name\":\"啥\",\"tel\":\"13275645307\",\"idCard\":\"35466745151564561\",\"phone\":\"12345678441\"}]', 1, 'd97f5bcc9b06e080d743554ef38b2b2d', '1895693646602702850', '豪华双人间', 1280.00, 'user2', '2025-03-01 12:34:38', '超级管理员', '2025-06-09 22:36:52');
INSERT INTO `sys_hotel_order` VALUES ('1932481524439482370', '1777686297926807551', '榕逸美宿客栈(丽江古城店)', '客栈轻奢简约风格，给人一种非常轻松愉快的感觉，给住进来的你们营造了一个明亮宁静的环境和氛围！房间的面积都比较大，全智能客房、恒洁智能马桶、恒洁花洒、舒达床垫、坚果投影、中央空调等，有大大的落地窗可观景、喝茶、看书、拍照了，房间有大床，双床家庭房及 loft 等景观房间供大家选择；大厅有超大的茶桌，提供免费的普洱茶供你品尝，客栈的每一个角落都可以成为摄影布景，喜欢拍照的你们赶紧行动起来吧！', 'http://localhost:8080/img/17182591920491mc1o12000cyfronxCF0E_W_1080_808_R5_D.jpg', 1, '2025-06-11 08:00:00', '{\"name\":\"珊珊\",\"tel\":\"15866547411\",\"idCard\":\"342231546578123\"}', 0, 'd97f5bcc9b06e080d743554ef38b2b2d', '1895693150773055489', '大床房', 298.00, 'user2', '2025-06-11 00:54:34', 'user2', '2025-06-11 00:54:34');
INSERT INTO `sys_hotel_order` VALUES ('1932974911215120385', '1777686297926807551', '榕逸美宿客栈(丽江古城店)', '客栈轻奢简约风格，给人一种非常轻松愉快的感觉，给住进来的你们营造了一个明亮宁静的环境和氛围！房间的面积都比较大，全智能客房、恒洁智能马桶、恒洁花洒、舒达床垫、坚果投影、中央空调等，有大大的落地窗可观景、喝茶、看书、拍照了，房间有大床，双床家庭房及 loft 等景观房间供大家选择；大厅有超大的茶桌，提供免费的普洱茶供你品尝，客栈的每一个角落都可以成为摄影布景，喜欢拍照的你们赶紧行动起来吧！', 'http://localhost:8080/img/17182591920491mc1o12000cyfronxCF0E_W_1080_808_R5_D.jpg', 1, '2025-06-12 08:00:00', '{\"name\":\"咔咔\",\"tel\":\"15855327466\",\"idCard\":\"8481541256456\"}', 0, 'd97f5bcc9b06e080d743554ef38b2b2d', '1895693150773055489', '大床房', 298.00, 'user2', '2025-06-12 09:35:06', 'user2', '2025-06-12 09:35:06');
INSERT INTO `sys_hotel_order` VALUES ('1932975185723928578', '1777686297926807553', '谷子里度假庭院', '客栈设施设备先进完善，功能齐全，客房24小时热水、全部房间无线网络覆盖、全部房间电热毯、电吹风、电水壶、洗衣服务、行李寄存；老板都是退伍军人，热情好客，欢迎来自五湖四海的朋友光临，并愿意为旅客提供量身订做的旅行建议，这里适合情侣的甜蜜度假、好朋友的结伴出游、亦或者一个人的单独出行、院子绿意临窗，宁静而雅致，闲暇时坐在小院子里泡一壶普洱茶，跟来自五湖四海的朋友聊天品茶；享受丽江的柔软阳光，慵懒地看书喝茶享受生活！', 'http://localhost:8080/img/17182592826421mc0n12000e6e0zrj4068_W_1080_808_R5_D.jpg', 1, '2025-06-13 08:00:00', '{\"name\":\"萌猫\",\"tel\":\"1874565421\",\"idCard\":\"41653416531563\"}', 0, 'd97f5bcc9b06e080d743554ef38b2b2d', '1895693572233498626', '大床房', 550.00, 'user2', '2025-06-12 09:36:12', 'user2', '2025-06-12 09:36:12');

-- ----------------------------
-- Table structure for sys_line
-- ----------------------------
DROP TABLE IF EXISTS `sys_line`;
CREATE TABLE `sys_line`  (
  `id` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `temperature` int NULL DEFAULT NULL COMMENT '温度',
  `geography` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '地理情况',
  `price` float(10, 2) NULL DEFAULT NULL COMMENT '价格',
  `duration` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '出行时间',
  `attractions` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '包含景点',
  `schedule` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '行程安排',
  `name` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '名称',
  `content` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '内容',
  `introduce` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '介绍',
  `images` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '图片',
  `state` int NULL DEFAULT 1 COMMENT '状态：0-禁用，1-启用',
  `create_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '旅游线路' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_line
-- ----------------------------
INSERT INTO `sys_line` VALUES ('09i2l7j5j4m62k07i6lm90jg3l54l520', 32, '海滨', 3280.00, '4天3晚', '青岛、崂山、栈桥', '第1天：青岛接机-五四广场-奥帆中心\n第2天：青岛-崂山一日游\n第3天：青岛-栈桥-八大关-啤酒博物馆\n第4天：青岛送机', '【青岛崂山4日游】山海城市休闲度假', '<p>青岛崂山4日游是一条将自然风光与城市文化完美结合的精品线路，带您领略\"东方瑞士\"青岛的独特魅力和道教名山崂山的壮丽景色。全程入住海景酒店，品尝地道海鲜美食，感受休闲度假的惬意。</p><p>行程包含崂山、五四广场、栈桥、八大关等经典景点，既有自然风光的清新，也有城市风情的多彩。全程专业导游陪同，让您深入了解青岛的历史和文化。</p>', '欣赏青岛红瓦绿树碧海蓝天的城市风光，登崂山感受\"海上名山第一\"的壮丽，品尝地道青岛啤酒和海鲜。', 'http://localhost:8080/img/17472369849782.png,http://localhost:8080/img/1747236988938e61f0dae1e21713ea3.img.jpg_710x360_488aef03.jpg', 1, 'admin', '2025-05-15 17:56:23', '超级管理员', '2025-05-14 23:36:33');
INSERT INTO `sys_line` VALUES ('10j3m8k6k5n73l18j7mn01kh4m65m631', 10, '乡村', 1980.00, '3天2晚', '婺源、景德镇', '第1天：婺源接站-李坑-汪口\n第2天：婺源-江岭-篁岭\n第3天：婺源-景德镇-送站', '【江西乡村3日游】古村落与陶瓷文化', '<p>江西乡村3日游是一条将古村落与陶瓷文化完美结合的精品线路，带您领略徽派建筑的古朴和景德镇陶瓷的精美。全程入住特色民宿，品尝地道江西美食，感受原汁原味的乡村生活。</p><p>行程包含婺源李坑、汪口、江岭、篁岭和景德镇陶瓷历史博物馆等经典景点，既有古村落的宁静，也有陶瓷文化的精美。全程专业导游陪同，让您深入了解徽派文化和陶瓷历史。</p>', '游览徽派古村落，欣赏婺源油菜花（季节性），参观景德镇陶瓷历史博物馆，体验制陶工艺。', 'http://localhost:8080/img/17472366918591.jpg,http://localhost:8080/img/17472366981092.jpg', 1, 'admin', '2025-05-15 18:23:45', '超级管理员', '2025-05-14 23:31:40');
INSERT INTO `sys_line` VALUES ('32b5e0d8c7f95d30b9ef23c96f87e853', 30, '海岛', 6880.00, '6天5晚', '三亚、蜈支洲岛、亚龙湾', '第1天：海口接机-三亚\n第2天：三亚-蜈支洲岛\n第3天：蜈支洲岛-亚龙湾\n第4天：亚龙湾自由活动\n第5天：亚龙湾-南山寺-天涯海角\n第6天：三亚送机', '【三亚蜈支洲岛6日游】热带海岛度假', '<p>三亚蜈支洲岛6日游是一条豪华的海岛度假线路，带您体验\"东方夏威夷\"的无限魅力。全程入住豪华海景酒店，享受专业管家服务，尽情体验碧海蓝天的热带风情。</p><p>行程包含蜈支洲岛、亚龙湾、南山寺、天涯海角等经典景点，既有激情刺激的水上活动，也有悠闲舒适的沙滩时光。全程安排舒适用车，让您的海岛之旅轻松愉快。</p>', '享受\"东方夏威夷\"的碧海蓝天，体验丰富的水上活动和休闲度假时光，入住豪华海景酒店，品尝地道海鲜美食。', 'http://localhost:8080/img/174723808732315421f84-1936-4b77-b892-2136acba7461.jpeg_480x360_f9b18d3c.jpg,http://localhost:8080/img/17472380901462f9b29981c3c9f85a3.img.jpg_710x360_7a09c94c.jpg', 1, 'admin', '2025-05-15 10:23:45', '超级管理员', '2025-05-14 23:54:51');
INSERT INTO `sys_line` VALUES ('43c6f1d9d8g06e41c0fg34da7f98f964', 15, '古城', 2980.00, '4天3晚', '丽江古城、玉龙雪山、拉市海', '第1天：丽江接机-丽江古城\n第2天：丽江-玉龙雪山\n第3天：丽江-拉市海\n第4天：丽江送机', '【丽江玉龙雪山4日游】古城雪山风情游', '<p>丽江玉龙雪山4日游是一条经典的云南风情旅游线路，带您领略世界文化遗产丽江古城的悠久历史和玉龙雪山的壮丽景色。全程入住特色客栈，感受纳西族文化的独特魅力。</p><p>行程包含丽江古城、玉龙雪山、拉市海等经典景点，既有自然风光的震撼，也有人文历史的熏陶。全程专业导游陪同，让您深入了解当地文化和历史。</p>', '游览世界文化遗产丽江古城，欣赏玉龙雪山壮丽风光，体验纳西族特色文化，骑马漫游拉市海湿地。', 'http://localhost:8080/img/1747238033814CoUBGV4fybKAXOg4AAYKhml1Sm482.jpg,http://localhost:8080/img/17472380365721.jpg', 0, 'admin', '2025-05-15 11:34:56', '超级管理员', '2025-06-11 22:35:20');
INSERT INTO `sys_line` VALUES ('54d7g2e0e9h17f52d1gh45eb8g09g075', 5, '湖泊', 4280.00, '7天6晚', '布达拉宫、纳木错、羊卓雍错', '第1天：拉萨接机-酒店休息适应高原\n第2天：拉萨-布达拉宫-大昭寺\n第3天：拉萨-纳木错\n第4天：纳木错环湖游览\n第5天：纳木错-拉萨\n第6天：拉萨-羊卓雍错\n第7天：拉萨送机', '【西藏圣湖7日游】探秘高原明珠', '<p>西藏圣湖7日游是一条深度体验藏族文化和高原自然风光的精品线路，带您游览世界上海拔最高的纳木错和被誉为\"天上圣湖\"的羊卓雍错。全程入住舒适酒店，配备氧气设备，确保您的高原之旅安全舒适。</p><p>行程包含布达拉宫、大昭寺、纳木错、羊卓雍错等经典景点，既有人文历史的厚重，也有自然风光的壮丽。全程专业藏族导游陪同，深入了解藏族文化和宗教信仰。</p>', '探访世界海拔最高的纳木错和天上圣湖羊卓雍错，朝拜布达拉宫和大昭寺，感受藏族文化的神秘与壮美。', 'http://localhost:8080/img/17472379465891.png,http://localhost:8080/img/1747237949349v2-ae5027d1394371c66b6e3bd0a4a14e92_r.jpg', 1, 'admin', '2025-05-15 12:45:12', '超级管理员', '2025-05-14 23:52:31');
INSERT INTO `sys_line` VALUES ('76f9i4g2g1j39h74f3ij67gd0i21i297', 22, '山水', 3680.00, '5天4晚', '张家界国家森林公园、天门山、凤凰古城', '第1天：张家界接机-武陵源\n第2天：张家界国家森林公园游览\n第3天：天门山一日游\n第4天：张家界-凤凰古城\n第5天：凤凰古城-张家界送机', '【张家界凤凰5日游】山水与人文完美结合', '<p>张家界凤凰5日游是一条将自然山水与人文古城完美结合的经典旅游线路，带您领略\"阿凡达\"取景地的震撼奇景和湘西文化的独特魅力。全程入住舒适酒店，提供专业导游服务，让您的旅程轻松愉快。</p><p>行程包含张家界国家森林公园、天门山、凤凰古城等经典景点，既有自然景观的壮丽，也有人文历史的厚重。全程安排舒适用车，让您的旅行便捷安心。</p>', '领略\"阿凡达\"取景地张家界的峰林奇观，体验天门山玻璃栈道的刺激，感受凤凰古城的湘西风情。', 'http://localhost:8080/img/1747237507837v2-ae5027d1394371c66b6e3bd0a4a14e92_r.jpg,http://localhost:8080/img/17472375108861.jpg', 1, 'admin', '2025-05-15 14:23:45', '超级管理员', '2025-05-14 23:45:15');
INSERT INTO `sys_line` VALUES ('87g0j5h3h2k40i85g4jk78he1j32j308', 28, '沙漠', 4980.00, '6天5晚', '莫高窟、鸣沙山、月牙泉、雅丹地貌', '第1天：敦煌接机-酒店入住\n第2天：敦煌-莫高窟-沙洲夜市\n第3天：敦煌-鸣沙山-月牙泉\n第4天：敦煌-阳关-玉门关\n第5天：敦煌-雅丹地貌\n第6天：敦煌送机', '【敦煌丝路6日游】探索西域文明', '<p>敦煌丝路6日游是一条深度体验丝绸之路文化和戈壁沙漠风光的精品线路，带您领略莫高窟的艺术瑰宝和西北大漠的壮丽景色。全程入住特色酒店，品尝地道西北美食，感受浓厚的丝路文化氛围。</p><p>行程包含莫高窟、鸣沙山、月牙泉、雅丹地貌等经典景点，既有人文历史的厚重，也有自然景观的震撼。全程专业导游陪同，深入了解丝绸之路的历史和文化。</p>', '探索莫高窟的佛教艺术瑰宝，欣赏鸣沙山月牙泉的沙漠奇观，感受雅丹地貌的大自然鬼斧神工。', 'http://localhost:8080/img/1747237377581v2-ae5027d1394371c66b6e3bd0a4a14e92_r.jpg,http://localhost:8080/img/17472373807181.png', 1, 'admin', '2025-05-15 15:34:56', '超级管理员', '2025-05-14 23:43:01');
INSERT INTO `sys_line` VALUES ('98h1k6i4i3l51j96h5kl89if2k43k419', 18, '自然', 5680.00, '8天7晚', '呼伦贝尔草原、额尔古纳湿地、满洲里', '第1天：海拉尔接机-酒店入住\n第2天：海拉尔-呼伦贝尔草原\n第3天：草原深度体验\n第4天：草原-额尔古纳湿地\n第5天：额尔古纳-室韦\n第6天：室韦-莫尔道嘎\n第7天：莫尔道嘎-满洲里\n第8天：满洲里送机', '【呼伦贝尔8日游】草原湿地探秘之旅', '<p>呼伦贝尔8日游是一条深度体验北方草原和湿地风光的精品线路，带您领略\"中国最美草原\"的壮丽景色和边境风情。全程入住特色蒙古包和舒适酒店，品尝地道蒙古族美食，感受原汁原味的草原生活。</p><p>行程包含呼伦贝尔草原、额尔古纳湿地、根河湿地、室韦等经典景点，既有辽阔草原的壮美，也有湿地森林的静谧。全程专业导游陪同，让您深入了解蒙古族文化和边境风情。</p>', '骑马漫游中国最美草原，探访中俄边境小镇，欣赏呼伦贝尔壮丽自然风光，体验正宗蒙古族生活方式。', 'http://localhost:8080/img/17472371271391.png,http://localhost:8080/img/1747237129963v2-0c352bd7b2a24a02f19409d6b64dfdaa_1440w.jpg', 0, 'admin', '2025-05-15 16:45:12', '超级管理员', '2025-06-11 22:35:19');

-- ----------------------------
-- Table structure for sys_line_order
-- ----------------------------
DROP TABLE IF EXISTS `sys_line_order`;
CREATE TABLE `sys_line_order`  (
  `id` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `line_id` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '线路id',
  `name` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '线路名称',
  `introduce` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '线路简介',
  `images` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '图片',
  `price` float(10, 2) NULL DEFAULT NULL COMMENT '价格',
  `num` int NULL DEFAULT NULL COMMENT '人数',
  `total_price` float(10, 2) NULL DEFAULT NULL COMMENT '总价',
  `travel_time` datetime NULL DEFAULT NULL COMMENT '出行时间',
  `people` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '出行人信息',
  `state` int NULL DEFAULT 0 COMMENT '状态：0-待支付，1-已支付待出行，2-已出行，3-已取消，4-已完成',
  `user_id` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '用户id',
  `create_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '旅游线路订单' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_line_order
-- ----------------------------
INSERT INTO `sys_line_order` VALUES ('1922689686526537730', '10j3m8k6k5n73l18j7mn01kh4m65m631', '【江西乡村3日游】古村落与陶瓷文化', '游览徽派古村落，欣赏婺源油菜花（季节性），参观景德镇陶瓷历史博物馆，体验制陶工艺。', 'http://localhost:8080/img/17472366918591.jpg,http://localhost:8080/img/17472366981092.jpg', 1980.00, 1, 1980.00, '2025-05-16 08:00:00', '[{\"name\":\"山山\",\"tel\":\"1523245741\",\"idCard\":\"35456745124574654123\"}]', 3, 'd97f5bcc9b06e080d743554ef38b2b2d', 'user2', '2025-05-15 00:25:18', 'user2', '2025-05-15 00:27:45');
INSERT INTO `sys_line_order` VALUES ('1922689871109468161', '87g0j5h3h2k40i85g4jk78he1j32j308', '【敦煌丝路6日游】探索西域文明', '探索莫高窟的佛教艺术瑰宝，欣赏鸣沙山月牙泉的沙漠奇观，感受雅丹地貌的大自然鬼斧神工。', 'http://localhost:8080/img/1747237377581v2-ae5027d1394371c66b6e3bd0a4a14e92_r.jpg,http://localhost:8080/img/17472373807181.png', 4980.00, 2, 9960.00, '2025-05-16 08:00:00', '[{\"name\":\"花蛤\",\"tel\":\"15742154784\",\"idCard\":\"3545678912425\"},{\"name\":\"看看\",\"tel\":\"18475645741\",\"idCard\":\"56485441894\"}]', 1, 'd97f5bcc9b06e080d743554ef38b2b2d', 'user2', '2025-05-15 00:26:02', 'user2', '2025-05-15 00:27:33');
INSERT INTO `sys_line_order` VALUES ('1922690013216681986', '43c6f1d9d8g06e41c0fg34da7f98f964', '【丽江玉龙雪山4日游】古城雪山风情游', '游览世界文化遗产丽江古城，欣赏玉龙雪山壮丽风光，体验纳西族特色文化，骑马漫游拉市海湿地。', 'http://localhost:8080/img/1747238033814CoUBGV4fybKAXOg4AAYKhml1Sm482.jpg,http://localhost:8080/img/17472380365721.jpg', 2980.00, 1, 2980.00, '2025-05-15 08:26:17', '[{\"name\":\"哈哈\",\"tel\":\"1674541555\",\"idCard\":\"464891654896\"}]', 1, 'd97f5bcc9b06e080d743554ef38b2b2d', 'user2', '2025-05-15 00:26:36', 'user2', '2025-06-11 23:14:32');
INSERT INTO `sys_line_order` VALUES ('1922690226123747330', '43c6f1d9d8g06e41c0fg34da7f98f964', '【丽江玉龙雪山4日游】古城雪山风情游', '游览世界文化遗产丽江古城，欣赏玉龙雪山壮丽风光，体验纳西族特色文化，骑马漫游拉市海湿地。', 'http://localhost:8080/img/1747238033814CoUBGV4fybKAXOg4AAYKhml1Sm482.jpg,http://localhost:8080/img/17472380365721.jpg', 2980.00, 3, 8940.00, '2025-05-16 08:00:00', '[{\"name\":\"人人\",\"tel\":\"16458489615\",\"idCard\":\"1685641856415631456\"},{\"name\":\"噢噢\",\"tel\":\"16465485677\",\"idCard\":\"35541654131556\"},{\"name\":\"肉肉\",\"tel\":\"15864889285\",\"idCard\":\"486415156845\"}]', 2, 'd97f5bcc9b06e080d743554ef38b2b2d', 'user2', '2025-05-15 00:27:26', '超级管理员', '2025-05-15 00:40:46');
INSERT INTO `sys_line_order` VALUES ('1922692014197485570', '87g0j5h3h2k40i85g4jk78he1j32j308', '【敦煌丝路6日游】探索西域文明', '探索莫高窟的佛教艺术瑰宝，欣赏鸣沙山月牙泉的沙漠奇观，感受雅丹地貌的大自然鬼斧神工。', 'http://localhost:8080/img/1747237377581v2-ae5027d1394371c66b6e3bd0a4a14e92_r.jpg,http://localhost:8080/img/17472373807181.png', 4980.00, 1, 4980.00, '2025-05-15 08:34:30', '[{\"name\":\"平平\",\"tel\":\"1568455558\",\"idCard\":\"4527865874578\"}]', 4, 'd97f5bcc9b06e080d743554ef38b2b2d', 'user2', '2025-05-15 00:34:33', '超级管理员', '2025-05-15 00:38:58');
INSERT INTO `sys_line_order` VALUES ('1932820257181306882', '09i2l7j5j4m62k07i6lm90jg3l54l520', '【青岛崂山4日游】山海城市休闲度假', '欣赏青岛红瓦绿树碧海蓝天的城市风光，登崂山感受\"海上名山第一\"的壮丽，品尝地道青岛啤酒和海鲜。', 'http://localhost:8080/img/17472369849782.png,http://localhost:8080/img/1747236988938e61f0dae1e21713ea3.img.jpg_710x360_488aef03.jpg', 3280.00, 1, 3280.00, '2025-06-12 08:00:00', '[{\"name\":\"就读\",\"tel\":\"15855324522\",\"idCard\":\"25456475415555\"}]', 0, 'd97f5bcc9b06e080d743554ef38b2b2d', 'user2', '2025-06-11 23:20:34', 'user2', '2025-06-11 23:20:34');

-- ----------------------------
-- Table structure for sys_restaurant
-- ----------------------------
DROP TABLE IF EXISTS `sys_restaurant`;
CREATE TABLE `sys_restaurant`  (
  `id` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `name` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '餐厅名称',
  `region` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '所在地区',
  `address` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '详细地址',
  `phone` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '联系电话',
  `cuisine_type` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '菜系类型',
  `price_level` int NULL DEFAULT 0 COMMENT '价格等级(1-5)',
  `business_hours` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '营业时间',
  `introduce` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '餐厅介绍',
  `images` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '餐厅图片',
  `state` int NULL DEFAULT 0 COMMENT '状态(0禁用 1启用)',
  `create_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '餐厅信息' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_restaurant
-- ----------------------------
INSERT INTO `sys_restaurant` VALUES ('821f3377c4a343bba9ec65d763fbabb2', '老北京烤鸭店', '北京', '北京市东城区王府井大街88号', '010-12345678', '京菜', 4, '10:00-22:00', '老北京烤鸭店是一家拥有百年历史的传统烤鸭老店，秉承祖传秘方，选用优质鸭种，采用传统挂炉烤制工艺，皮酥肉嫩，色泽金黄，香气四溢。店内环境古色古香，充满老北京特色。', 'http://localhost:8080/img/1747238211807dr4td623162311.jpg', 1, 'admin', '2025-05-15 10:12:28', 'admin', '2025-05-14 23:56:53');
INSERT INTO `sys_restaurant` VALUES ('932f3377c4a343bba9ec65d763fbacf3', '川香阁', '四川', '成都市锦江区春熙路99号', '028-87654321', '川菜', 3, '11:00-23:00', '川香阁是成都著名的川菜餐厅，以麻辣鲜香著称，菜品丰富多样，包括麻婆豆腐、水煮鱼、回锅肉等经典川菜。餐厅环境整洁优雅，服务热情周到，是品尝正宗川菜的理想之地。', 'http://localhost:8080/img/1747238263387jiu-zhai-gou03.jpg', 1, 'admin', '2025-05-15 11:22:18', 'admin', '2025-05-14 23:57:45');
INSERT INTO `sys_restaurant` VALUES ('a45f3d77c4a343bba9ec65d763fbc992', '海鲜盛宴', '广东', '广州市越秀区北京路123号', '020-98765432', '粤菜', 5, '10:30-22:30', '海鲜盛宴是广州顶级粤菜餐厅，专注于新鲜海鲜烹饪，拥有各类进口和本地海鲜，采用传统粤式烹饪手法，保留食材原汁原味。餐厅装修豪华，环境舒适，是商务宴请和家庭聚餐的绝佳选择。', 'http://localhost:8080/img/1747238532781dr4td623162311.jpg', 1, 'admin', '2025-05-15 12:34:45', 'admin', '2025-05-15 00:02:14');
INSERT INTO `sys_restaurant` VALUES ('b56f3e77c4a343bba9ec65d763fbdd93', '江南小馆', '江苏', '苏州市姑苏区平江路45号', '0512-87654321', '苏帮菜', 3, '10:00-21:00', '江南小馆位于古色古香的平江路上，是一家具有典型江南特色的餐厅。主打本帮菜系，松鼠桂鱼、叫花鸡、八宝饭等应有尽有。小馆环境雅致，临水而建，古朴典雅，体现江南水乡特色。', 'http://localhost:8080/img/17472385680631.png', 1, 'admin', '2025-05-15 13:45:32', 'admin', '2025-05-15 00:02:49');
INSERT INTO `sys_restaurant` VALUES ('c67f4f77c4a343bba9ec65d763fbed94', '东北农家院', '黑龙江', '哈尔滨市松北区松北大道66号', '0451-12345678', '东北菜', 2, '11:00-22:00', '东北农家院是一家正宗的东北菜餐厅，以大锅炖菜和烧烤为特色。锅包肉、猪肉炖粉条、小鸡炖蘑菇等东北特色菜品应有尽有。餐厅装修为东北农家院风格，环境温馨，是体验东北文化的好去处。', 'http://localhost:8080/img/17472386226201.png', 1, 'admin', '2025-05-15 14:23:11', 'admin', '2025-05-15 00:03:44');
INSERT INTO `sys_restaurant` VALUES ('d78f5e77c4a343bba9ec65d763fbfa95', '兰州拉面馆', '甘肃', '兰州市城关区张掖路120号', '0931-87654321', '西北菜', 1, '06:00-22:00', '兰州拉面馆是一家正宗的兰州牛肉拉面店，坚持传统手工拉面技艺，面条筋道爽滑，汤底清澈见底，牛肉新鲜鲜嫩。店内环境简朴，价格实惠，是品尝地道兰州拉面的首选之地。', 'http://localhost:8080/img/1747238679370jiu-zhai-gou03.jpg', 1, 'admin', '2025-05-15 15:34:23', 'admin', '2025-05-15 00:04:40');
INSERT INTO `sys_restaurant` VALUES ('e89f6e77c4a343bba9ec65d763fbfb96', '湘菜馆', '湖南', '长沙市芙蓉区五一大道88号', '0731-12345678', '湘菜', 3, '11:00-23:00', '湘菜馆是长沙著名的湘菜餐厅，以麻辣鲜香著称，特色菜品包括剁椒鱼头、口味虾、臭豆腐等地道湖南菜。餐厅环境整洁明亮，服务热情周到，是品尝正宗湘菜的好去处。', 'http://localhost:8080/img/17472387239531.png', 1, 'admin', '2025-05-15 16:45:34', 'admin', '2025-05-15 00:05:25');
INSERT INTO `sys_restaurant` VALUES ('f90f7f77c4a343bba9ec65d763fbfc97', '新疆大盘鸡', '新疆', '乌鲁木齐市天山区人民路56号', '0991-87654321', '新疆菜', 2, '10:00-23:00', '新疆大盘鸡是一家正宗的新疆餐厅，特色菜品包括大盘鸡、手抓羊肉、烤羊肉串、馕等。餐厅装修具有浓郁的新疆风情，音乐和装饰充满异域风情，是体验新疆文化和美食的好去处。', 'http://localhost:8080/img/17472387698599d05be5adb52ba1bb667e1925afab30e.jpg', 1, 'admin', '2025-05-15 17:56:45', 'admin', '2025-05-15 00:06:11');
INSERT INTO `sys_restaurant` VALUES ('g01f8f77c4a343bba9ec65d763fbfd98', '上海老饭店', '上海', '上海市黄浦区南京东路150号', '021-12345678', '沪菜', 4, '10:30-22:30', '上海老饭店是一家具有悠久历史的老字号餐厅，始创于1875年，主营本帮菜系，招牌菜品包括红烧肉、清蒸螃蟹、生煎包等。餐厅装修复古典雅，保留了老上海的风韵，是品尝正宗上海菜的首选之地。', 'http://localhost:8080/img/1747238791134IMGe4aaeaaa081162653760774.jpg', 1, 'admin', '2025-05-15 18:12:33', 'admin', '2025-05-15 00:06:32');

-- ----------------------------
-- Table structure for sys_restaurant_comment
-- ----------------------------
DROP TABLE IF EXISTS `sys_restaurant_comment`;
CREATE TABLE `sys_restaurant_comment`  (
  `id` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `restaurant_id` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '餐厅ID',
  `user_id` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '用户ID',
  `content` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '评论内容',
  `score` int NULL DEFAULT 0 COMMENT '评分(1-5星)',
  `avatar` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '用户头像',
  `create_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '餐厅评论' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_restaurant_comment
-- ----------------------------
INSERT INTO `sys_restaurant_comment` VALUES ('14d5ce0329c84b43b26528289bf91539', '0f79f36c02e241ca88022a403dd0cc5a', 'd97f5bcc9b06e080d743554ef38b2b2d', '1111111', 5, '/img/1747203482994.jpg', '', '2025-05-14 14:42:29', '', '2025-05-14 14:42:29');
INSERT INTO `sys_restaurant_comment` VALUES ('25e6df1430d95c54c37639390cg02640', '821f3377c4a343bba9ec65d763fbabb2', 'd97f5bcc9b06e080d743554ef38b2b2d', '老北京烤鸭名不虚传！皮酥肉嫩，特制甜面酱搭配得恰到好处。店内环境古色古香，服务周到。点了招牌烤鸭、宫保鸡丁，样样美味。价格略贵但值得，下次还会再来！', 5, '/img/1747203482994.jpg', 'user2', '2025-05-15 10:30:15', 'user2', '2025-05-15 10:30:15');
INSERT INTO `sys_restaurant_comment` VALUES ('36f7eg2531e06d65d48740401dh13751', '932f3377c4a343bba9ec65d763fbacf3', '1697436716646531073', '正宗川菜，麻辣鲜香，让人回味无穷！麻婆豆腐的豆腐嫩而不烂，麻辣适中；水煮鱼的鱼肉鲜嫩多汁，配菜新鲜。服务热情，上菜速度快。环境整洁，价格合理，很满意的一次用餐体验！', 4, '/img/1730167963900.jpg', '超级管理员', '2025-05-15 11:45:23', '超级管理员', '2025-05-15 11:45:23');
INSERT INTO `sys_restaurant_comment` VALUES ('47g8fh3632f17e76e59851512ei24862', 'a45f3d77c4a343bba9ec65d763fbc992', 'd97f5bcc9b06e080d743554ef38b2b2d', '海鲜非常新鲜，尤其是清蒸龙虾，肉质紧实鲜甜，蒜蓉提味恰到好处。白灼虾也很赞，虾肉爽脆，蘸料丰富。环境豪华，服务一流，适合商务宴请。价格偏高但与品质相符，总体很满意！', 5, '/img/1747203482994.jpg', 'user2', '2025-05-15 12:56:34', 'user2', '2025-05-15 12:56:34');
INSERT INTO `sys_restaurant_comment` VALUES ('58h9gi4733g28f87f60962623fj35973', 'b56f3e77c4a343bba9ec65d763fbdd93', '1697436716646531073', '江南风味十足，环境雅致，临水而建，用餐体验很棒。松鼠桂鱼外酥里嫩，造型精美；叫花鸡香气扑鼻，肉质鲜嫩。服务周到，价格适中。唯一不足是人气旺，需提前预约。总体来说是品尝江南菜的好去处！', 4, '/img/1730167963900.jpg', '超级管理员', '2025-05-15 14:12:45', '超级管理员', '2025-05-15 14:12:45');

-- ----------------------------
-- Table structure for sys_rotations
-- ----------------------------
DROP TABLE IF EXISTS `sys_rotations`;
CREATE TABLE `sys_rotations`  (
  `id` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `image` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '图片',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '轮播图' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_rotations
-- ----------------------------
INSERT INTO `sys_rotations` VALUES ('1822262986038951937', '/img/172577856916148.jpg');
INSERT INTO `sys_rotations` VALUES ('1822264267759534082', '/img/172577857901000.jpg');

-- ----------------------------
-- Table structure for user
-- ----------------------------
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user`  (
  `id` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '用户id',
  `user_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '用户名',
  `login_account` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '登陆账号',
  `user_type` int NULL DEFAULT NULL COMMENT '用户类型（0：系统 1：用户 2：律师）',
  `email` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '用户邮箱',
  `tel` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '手机号码',
  `sex` int NULL DEFAULT 0 COMMENT '性别（0：男 1：女）',
  `avatar` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '头像',
  `password` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '密码',
  `salt` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '盐值',
  `status` int NULL DEFAULT 0 COMMENT '帐号状态（0正常 1停用）',
  `login_date` datetime NULL DEFAULT NULL COMMENT '最后登录时间',
  `pwd_update_date` datetime NULL DEFAULT NULL COMMENT '密码最后更新时间',
  `create_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '用户' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of user
-- ----------------------------
INSERT INTO `user` VALUES ('1697436716646531073', '超级管理员', 'admin', 0, '1234@qq.com', '18677777778', 0, '/img/1749527305423.jpg', 'da62f5c8b8f341fea4bdb777b6af63ce', 'e67b3f5f178f15cc76a5dc1867a16653', 0, '2024-03-26 15:17:29', '2024-08-11 09:26:43', '超级管理员', '2024-03-26 15:17:34', '超级管理员', '2025-06-10 11:48:25', NULL);
INSERT INTO `user` VALUES ('71c45d9c17c7142b3df09e147f502f22', 'haha', 'haha', 1, '2015@qq.com', '15855327411', 0, '/img/1749614253392.jpg', '933f95ad3d7e4d23b7de8ec46aea279b', '3788b43fab3464d4107712d1ebe80868', 0, NULL, '2025-06-11 11:45:04', NULL, '2025-06-11 11:45:04', 'haha', '2025-06-11 11:57:45', NULL);
INSERT INTO `user` VALUES ('93b7a2405bb5fc1e7a8d13845da673f6', 'gfdg', 'user123', 1, '2015948259@qq.com', '13275605301', 0, '/img/1749612485482.jpg', '9e086bb81078418c869e390f37133cee', 'd3ecb498ca10e4fc49e88471db4e9b3c', 0, NULL, '2024-09-08 16:44:00', NULL, '2024-09-08 16:44:00', '超级管理员', '2025-06-11 11:28:05', NULL);
INSERT INTO `user` VALUES ('d97f5bcc9b06e080d743554ef38b2b2d', 'user2', 'user2', 1, '1@qq.com', '15855327455', 0, '/img/1749650019733.jpg', '4c90a82143c545ad976a87d5b27078ad', '2202ed25c79d5c982ac9f263a9a5c22a', 0, NULL, '2024-08-11 10:32:04', NULL, '2024-08-11 10:32:04', 'user2', '2025-06-11 21:53:40', NULL);

SET FOREIGN_KEY_CHECKS = 1;
