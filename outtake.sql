/*
 Navicat Premium Dump SQL

 Source Server         : localhost_3306
 Source Server Type    : MySQL
 Source Server Version : 80043 (8.0.43)
 Source Host           : localhost:3306
 Source Schema         : outtake

 Target Server Type    : MySQL
 Target Server Version : 80043 (8.0.43)
 File Encoding         : 65001

 Date: 07/01/2026 15:02:54
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for address_book
-- ----------------------------
DROP TABLE IF EXISTS `address_book`;
CREATE TABLE `address_book`  (
  `id` bigint NOT NULL COMMENT '主键',
  `user_id` bigint NOT NULL COMMENT '用户id',
  `consignee` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '收货人',
  `sex` tinyint NOT NULL COMMENT '性别 0 女 1 男',
  `phone` varchar(11) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '手机号',
  `province_code` varchar(12) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '省级区划编号',
  `province_name` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '省级名称',
  `city_code` varchar(12) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '市级区划编号',
  `city_name` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '市级名称',
  `district_code` varchar(12) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '区级区划编号',
  `district_name` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '区级名称',
  `detail` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '详细地址',
  `label` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '标签',
  `is_default` tinyint(1) NOT NULL DEFAULT 0 COMMENT '默认 0 否 1是',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `update_time` datetime NOT NULL COMMENT '更新时间',
  `create_user` bigint NOT NULL COMMENT '创建人',
  `update_user` bigint NOT NULL COMMENT '修改人',
  `is_deleted` int NOT NULL DEFAULT 0 COMMENT '是否删除',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '地址管理' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of address_book
-- ----------------------------
INSERT INTO `address_book` VALUES (1760121995848364033, 1760112961804087298, '张三', 1, '15168452365', NULL, NULL, NULL, NULL, NULL, NULL, '成都', '公司', 1, '2024-02-21 09:59:20', '2024-02-21 09:59:23', 1760112961804087298, 1760112961804087298, 0);
INSERT INTO `address_book` VALUES (1839551527104208897, 1839550282238976002, '王四', 1, '15134854521', NULL, NULL, NULL, NULL, NULL, NULL, '火星13号区域', '家', 1, '2024-09-27 14:23:56', '2024-09-27 14:23:58', 1839550282238976002, 1839550282238976002, 0);
INSERT INTO `address_book` VALUES (1984446031352999938, 1984445835961348098, '网三', 1, '13412345678', NULL, NULL, NULL, NULL, NULL, NULL, '广东省广州市白云区', '公司', 1, '2025-11-01 10:22:58', '2025-11-01 10:23:00', 1984445835961348098, 1984445835961348098, 0);
INSERT INTO `address_book` VALUES (1984465607381929986, 1, '张', 1, '18712345678', NULL, NULL, NULL, NULL, NULL, NULL, '测试', '家', 1, '2025-11-01 11:40:45', '2025-11-01 11:40:48', 1, 1, 0);
INSERT INTO `address_book` VALUES (1984496966737481730, 1984496799640604674, '张三', 1, '15612345678', NULL, NULL, NULL, NULL, NULL, NULL, '测试', '家', 1, '2025-11-01 13:45:22', '2025-11-01 13:45:41', 1984496799640604674, 1984496799640604674, 0);
INSERT INTO `address_book` VALUES (1984565157727735810, 1984496799640604674, '张思', 1, '13412345678', NULL, NULL, NULL, NULL, NULL, NULL, '百倍', '家', 0, '2025-11-01 18:16:20', '2025-11-01 18:16:20', 1984496799640604674, 1984496799640604674, 0);
INSERT INTO `address_book` VALUES (2008124354193108993, 1984448461230829569, 'gyq', 1, '13506253153', NULL, NULL, NULL, NULL, NULL, NULL, '123', '公司', 1, '2026-01-05 18:32:10', '2026-01-05 18:32:12', 1984448461230829569, 1984448461230829569, 0);
INSERT INTO `address_book` VALUES (2008128094287527937, 2008127998590287873, '123', 1, '13506253153', NULL, NULL, NULL, NULL, NULL, NULL, '淮阴师范', '家', 1, '2026-01-05 18:47:02', '2026-01-05 18:47:23', 2008127998590287873, 2008127998590287873, 0);

-- ----------------------------
-- Table structure for category
-- ----------------------------
DROP TABLE IF EXISTS `category`;
CREATE TABLE `category`  (
  `id` bigint NOT NULL COMMENT '主键',
  `type` int NULL DEFAULT NULL COMMENT '类型   1 菜品分类 2 套餐分类',
  `name` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '分类名称',
  `sort` int NOT NULL DEFAULT 0 COMMENT '顺序',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `update_time` datetime NOT NULL COMMENT '更新时间',
  `create_user` bigint NOT NULL COMMENT '创建人',
  `update_user` bigint NOT NULL COMMENT '修改人',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `idx_category_name`(`name` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '菜品及套餐分类' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of category
-- ----------------------------
INSERT INTO `category` VALUES (1760120783472209922, 1, '面条类', 1, '2026-01-05 09:54:31', '2024-02-21 09:54:31', 1, 1);
INSERT INTO `category` VALUES (1760120823519424514, 1, '中餐类', 2, '2026-01-05 09:54:40', '2024-02-21 09:54:40', 1, 1);
INSERT INTO `category` VALUES (1760120844868431873, 1, '西餐类', 3, '2024-02-21 09:54:46', '2024-02-21 09:54:46', 1, 1);
INSERT INTO `category` VALUES (1760120867135991810, 1, '快餐类', 4, '2024-02-21 09:54:51', '2024-02-21 09:54:51', 1, 1);
INSERT INTO `category` VALUES (1760121058400448514, 1, '饮品类', 5, '2024-02-21 09:55:36', '2024-02-21 09:55:36', 1, 1);
INSERT INTO `category` VALUES (1760121140092907521, 1, '副食类', 7, '2024-02-21 09:55:56', '2024-02-21 09:55:56', 1, 1);
INSERT INTO `category` VALUES (1984464790646083585, 2, '小吃', 1, '2025-11-01 11:37:30', '2025-11-01 11:37:30', 1, 1);
INSERT INTO `category` VALUES (1984564283211157506, 1, '凉菜', 2, '2025-11-01 18:12:51', '2025-11-01 18:12:51', 1, 1);

-- ----------------------------
-- Table structure for comment
-- ----------------------------
DROP TABLE IF EXISTS `comment`;
CREATE TABLE `comment`  (
  `id` bigint NOT NULL COMMENT '主键',
  `order_id` bigint NOT NULL COMMENT '订单ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `user_name` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '用户名',
  `star` int NULL DEFAULT 5 COMMENT '评分(1-5)',
  `content` varchar(500) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '评价内容',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '评价表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of comment
-- ----------------------------

-- ----------------------------
-- Table structure for dish
-- ----------------------------
DROP TABLE IF EXISTS `dish`;
CREATE TABLE `dish`  (
  `id` bigint NOT NULL COMMENT '主键',
  `name` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '菜品名称',
  `category_id` bigint NOT NULL COMMENT '菜品分类id',
  `price` decimal(10, 2) NULL DEFAULT NULL COMMENT '菜品价格',
  `code` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '商品码',
  `image` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '图片',
  `description` varchar(400) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '描述信息',
  `status` int NOT NULL DEFAULT 1 COMMENT '0 停售 1 起售',
  `sort` int NOT NULL DEFAULT 0 COMMENT '顺序',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `update_time` datetime NOT NULL COMMENT '更新时间',
  `create_user` bigint NOT NULL COMMENT '创建人',
  `update_user` bigint NOT NULL COMMENT '修改人',
  `is_deleted` int NOT NULL DEFAULT 0 COMMENT '是否删除',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `idx_dish_name`(`name` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '菜品管理' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of dish
-- ----------------------------
INSERT INTO `dish` VALUES (1760121716029566977, '牛肉面', 1760120783472209922, 1500.00, '', 'f43605be-002c-43f6-8f25-1872c4f7467e.jpg', '汤色清亮，味道鲜美，面条劲道。', 1, 0, '2024-02-21 09:58:13', '2024-02-21 09:58:13', 1, 1, 0);
INSERT INTO `dish` VALUES (1760124230326063106, '担担面', 1760120783472209922, 1500.00, '', 'bb81a59c-343d-4ff4-8030-fa6967cc7586.jpg', '面条细薄，卤汁酥香，咸鲜微辣，香气扑鼻。', 1, 0, '2024-02-21 10:08:13', '2024-02-21 10:08:13', 1, 1, 0);
INSERT INTO `dish` VALUES (1760125834848669698, '红油素面', 1760120783472209922, 1500.00, '', 'ff59a87a-1e15-42f2-9acf-641c9a8e9eab.jpg', '汤色红亮，味道香辣，口感爽滑。', 1, 0, '2024-02-21 10:14:35', '2024-02-21 10:14:35', 1, 1, 0);
INSERT INTO `dish` VALUES (1760126067989057538, '甜水面', 1760120783472209922, 1500.00, '', '33ef57fa-0aa7-46dc-9000-d65881e834ff.jpg', '因重用酱油，口味回甜而得名。面条粗壮，入口有嚼劲，还有花生碎和芝麻酱的香甜。', 1, 0, '2024-02-21 10:15:31', '2024-02-21 10:15:31', 1, 1, 0);
INSERT INTO `dish` VALUES (1760126271278583810, '鸡汤面', 1760120783472209922, 1500.00, '', '9287163b-44ff-4721-892e-99bd5174e2cc.jpg', '汤色奶白，味道鲜美，营养丰富。', 1, 0, '2024-02-21 10:16:19', '2024-02-21 10:16:19', 1, 1, 0);
INSERT INTO `dish` VALUES (1760127026693705729, '鱼香肉丝', 1760120823519424514, 2500.00, '', '74c39e00-71a4-4250-bf5a-99998a34d45b.jpg', '家常名菜，佐料复杂，吃起来一口辣椒一口姜丝一口花椒。', 1, 0, '2024-02-21 10:19:19', '2024-02-21 10:19:19', 1, 1, 0);
INSERT INTO `dish` VALUES (1760127193975132161, '酸辣粉', 1760120823519424514, 2500.00, '', '35275642-97ce-4bce-8bb1-25c40cf082d7.jpg', '样子不太好看，有点像一碗虫子泡在碗里。', 1, 0, '2024-02-21 10:19:59', '2024-02-21 10:19:59', 1, 1, 0);
INSERT INTO `dish` VALUES (1760127392529289217, '卤煮', 1760120823519424514, 2500.00, '', '8453b7d1-c709-41a8-8832-7a92d62bfd6c.jpg', '北京名小吃，和卤煮一样难看的还有北方的羊杂割。', 1, 0, '2024-02-21 10:20:47', '2024-02-21 10:20:47', 1, 1, 0);
INSERT INTO `dish` VALUES (1760127604563939330, '松花蛋', 1760120823519424514, 2500.00, '', '19193b89-062b-4194-aa12-2bf1907ad744.jpg', '外国人称其为 Thousand year egg（千年蛋），看着黑乎乎的好像土里埋藏了千年似的。', 1, 0, '2024-02-21 10:21:37', '2024-02-21 10:21:37', 1, 1, 0);
INSERT INTO `dish` VALUES (1760127752975192066, '熬小鱼', 1760120823519424514, 2500.00, '', '478b72b4-6f37-4a3b-8bae-943b1a22860b.jpg', '天津名菜，很多人喜爱，但对于第一次吃的人来说，这就是一碗鱼的尸体。\n', 1, 0, '2024-02-21 10:22:13', '2024-02-21 10:22:13', 1, 1, 0);
INSERT INTO `dish` VALUES (1760128692058886145, '法式杂蔬烤羊排', 1760120844868431873, 5000.00, '', '36979b88-8bae-4eee-b54b-8a507b562991.jpg', '法式羊排搭配蔬菜和调味料，经过腌制和烤制而成。', 1, 0, '2024-02-21 10:25:56', '2024-02-21 10:25:56', 1, 1, 0);
INSERT INTO `dish` VALUES (1760128868051881986, '煎黑椒牛肉烤肠', 1760120844868431873, 100.00, '', '8606a382-dc2a-4fe4-adcd-8a79aff8030d.jpg', '德式黑椒牛肉烤肠煎制而成，配菜有芦笋、红甜椒、牛油果等。', 1, 0, '2024-02-21 10:26:38', '2024-02-21 10:26:38', 1, 1, 0);
INSERT INTO `dish` VALUES (1760129091675394050, '土耳其风味煎鱼', 1760120844868431873, 5000.00, '', 'bdd0a208-bf63-43d5-835c-eca6ea21d5f3.jpg', '扒皮鱼切花刀，用土耳其烤肉料腌制煎熟', 1, 0, '2024-02-21 10:27:32', '2024-02-21 10:27:32', 1, 1, 0);
INSERT INTO `dish` VALUES (1760129343115530242, '蒜香黑椒烤虾', 1760120844868431873, 5000.00, '', 'e861f201-f563-4937-bf14-b7fa6664b4c8.jpg', '大虾处理后，用料酒、橄榄油、大蒜、黑胡椒碎、盐、蚝油、葱、姜等腌制，最后摆放到烤盘上烤熟而成。', 1, 0, '2024-02-21 10:28:32', '2024-02-21 10:28:32', 1, 1, 0);
INSERT INTO `dish` VALUES (1760129696821186561, '汉堡', 1760120867135991810, 2000.00, '', 'c4dd064f-2f5b-45c8-9ebd-012fe470aafd.jpg', '肉饼搭配蔬菜和酱料的经典快餐', 1, 0, '2024-02-21 10:29:56', '2024-02-21 10:29:56', 1, 1, 0);
INSERT INTO `dish` VALUES (1760129817881382914, '薯条', 1760120867135991810, 2000.00, '', '5d8d59bd-3228-4692-aaf0-bfc9773b1685.jpg', '金黄酥脆小吃。', 1, 0, '2024-02-21 10:30:25', '2024-02-21 10:30:25', 1, 1, 0);
INSERT INTO `dish` VALUES (1760129962131886081, '炸鸡', 1760120867135991810, 2500.00, '', '2e622b16-5198-4ac4-96ae-7cc4317e78f3.jpg', '外酥里嫩的美味鸡肉。', 1, 0, '2024-02-21 10:30:59', '2024-02-21 10:30:59', 1, 1, 0);
INSERT INTO `dish` VALUES (1760130067627020290, '热狗', 1760120867135991810, 2000.00, '', '06741958-0493-4734-9117-10031df22533.jpg', '香肠搭配面包的便捷快餐。', 1, 0, '2024-02-21 10:31:24', '2024-02-21 10:31:24', 1, 1, 0);
INSERT INTO `dish` VALUES (1760130527658283010, '珍珠奶茶', 1760121058400448514, 1500.00, '', '4cf6ba50-6706-4de3-8162-6dcbb4c9d047.jpg', '含有珍珠的经典奶茶。', 1, 0, '2024-02-21 10:33:14', '2024-02-21 10:33:14', 1, 1, 0);
INSERT INTO `dish` VALUES (1760130679903129601, '抹茶拿铁', 1760121058400448514, 2500.00, '', 'f4659720-d181-4c2c-ad46-ae3149f0d632.jpg', '抹茶与牛奶的混合饮品。', 1, 0, '2024-02-21 10:33:50', '2024-02-21 10:33:50', 1, 1, 0);
INSERT INTO `dish` VALUES (1760130982404722689, '红茶拿铁', 1760121058400448514, 2500.00, '', 'e3a47733-0df2-46b5-aac7-7861d9a830f1.jpg', '红茶与牛奶的经典组合。', 1, 0, '2024-02-21 10:35:03', '2024-02-21 10:35:03', 1, 1, 0);
INSERT INTO `dish` VALUES (1760131144971751425, '幽兰拿铁', 1760121058400448514, 2000.00, '', 'ee1e1dd1-2ac8-408d-8190-526253a764da.jpg', '茶味浓郁，奶味醇厚。', 1, 0, '2024-02-21 10:35:41', '2024-02-21 10:35:41', 1, 1, 0);
INSERT INTO `dish` VALUES (1984465005197316097, '凉菜', 1760120823519424514, 2990.00, '', '20c7afdc-cc8a-47d9-869b-4ccd2d9db347.jpg', '新品凉拌菜 好吃不贵', 1, 0, '2025-11-01 11:38:21', '2025-11-01 11:38:31', 1, 1, 0);
INSERT INTO `dish` VALUES (1984564493610029057, '凉拌黄瓜', 1984564283211157506, 1000.00, '', 'a72e0b95-e77a-43e5-a1ed-923309a65678.jpg', '凉拌黄瓜 好吃', 1, 0, '2025-11-01 18:13:41', '2026-01-05 19:11:58', 1, 2008127998590287873, 0);

-- ----------------------------
-- Table structure for dish_flavor
-- ----------------------------
DROP TABLE IF EXISTS `dish_flavor`;
CREATE TABLE `dish_flavor`  (
  `id` bigint NOT NULL COMMENT '主键',
  `dish_id` bigint NOT NULL COMMENT '菜品',
  `name` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '口味名称',
  `value` varchar(500) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '口味数据list',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `update_time` datetime NOT NULL COMMENT '更新时间',
  `create_user` bigint NOT NULL COMMENT '创建人',
  `update_user` bigint NOT NULL COMMENT '修改人',
  `is_deleted` int NOT NULL DEFAULT 0 COMMENT '是否删除',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '菜品口味关系表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of dish_flavor
-- ----------------------------
INSERT INTO `dish_flavor` VALUES (1397849417888346113, 1397849417854791681, '辣度', '[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]', '2021-05-27 09:37:27', '2021-05-27 09:37:27', 1, 1, 0);
INSERT INTO `dish_flavor` VALUES (1397849936421761025, 1397849936404983809, '忌口', '[\"不要葱\",\"不要蒜\",\"不要香菜\",\"不要辣\"]', '2021-05-27 09:39:30', '2021-05-27 09:39:30', 1, 1, 0);
INSERT INTO `dish_flavor` VALUES (1397849936438538241, 1397849936404983809, '辣度', '[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]', '2021-05-27 09:39:30', '2021-05-27 09:39:30', 1, 1, 0);
INSERT INTO `dish_flavor` VALUES (1397850630734262274, 1397850630700707841, '忌口', '[\"不要葱\",\"不要蒜\",\"不要香菜\",\"不要辣\"]', '2021-05-27 09:42:16', '2021-05-27 09:42:16', 1, 1, 0);
INSERT INTO `dish_flavor` VALUES (1397850630755233794, 1397850630700707841, '辣度', '[\"微辣\",\"中辣\",\"重辣\"]', '2021-05-27 09:42:16', '2021-05-27 09:42:16', 1, 1, 0);
INSERT INTO `dish_flavor` VALUES (1397853423486414850, 1397853423461249026, '辣度', '[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]', '2021-05-27 09:53:22', '2021-05-27 09:53:22', 1, 1, 0);
INSERT INTO `dish_flavor` VALUES (1397854133632413697, 1397854133603053569, '温度', '[\"热饮\",\"常温\",\"去冰\",\"少冰\",\"多冰\"]', '2021-05-27 09:56:11', '2021-05-27 09:56:11', 1, 1, 0);
INSERT INTO `dish_flavor` VALUES (1397855742303186946, 1397855742273826817, '辣度', '[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]', '2021-05-27 10:02:35', '2021-05-27 10:02:35', 1, 1, 0);
INSERT INTO `dish_flavor` VALUES (1397855906497605633, 1397855906468245506, '忌口', '[\"不要葱\",\"不要蒜\",\"不要香菜\",\"不要辣\"]', '2021-05-27 10:03:14', '2021-05-27 10:03:14', 1, 1, 0);
INSERT INTO `dish_flavor` VALUES (1397856190573621250, 1397856190540066818, '辣度', '[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]', '2021-05-27 10:04:21', '2021-05-27 10:04:21', 1, 1, 0);
INSERT INTO `dish_flavor` VALUES (1397859056709316609, 1397859056684150785, '辣度', '[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]', '2021-05-27 10:15:45', '2021-05-27 10:15:45', 1, 1, 0);
INSERT INTO `dish_flavor` VALUES (1397859277837217794, 1397859277812051969, '辣度', '[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]', '2021-05-27 10:16:37', '2021-05-27 10:16:37', 1, 1, 0);
INSERT INTO `dish_flavor` VALUES (1397859487502086146, 1397859487476920321, '辣度', '[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]', '2021-05-27 10:17:27', '2021-05-27 10:17:27', 1, 1, 0);
INSERT INTO `dish_flavor` VALUES (1397859757061615618, 1397859757036449794, '甜味', '[\"无糖\",\"少糖\",\"半躺\",\"多糖\",\"全糖\"]', '2021-05-27 10:18:32', '2021-05-27 10:18:32', 1, 1, 0);
INSERT INTO `dish_flavor` VALUES (1397861135754506242, 1397861135733534722, '甜味', '[\"无糖\",\"少糖\",\"半躺\",\"多糖\",\"全糖\"]', '2021-05-27 10:24:00', '2021-05-27 10:24:00', 1, 1, 0);
INSERT INTO `dish_flavor` VALUES (1397861370035744769, 1397861370010578945, '辣度', '[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]', '2021-05-27 10:24:56', '2021-05-27 10:24:56', 1, 1, 0);
INSERT INTO `dish_flavor` VALUES (1397861898467717121, 1397861898438356993, '忌口', '[\"不要葱\",\"不要蒜\",\"不要香菜\",\"不要辣\"]', '2021-05-27 10:27:02', '2021-05-27 10:27:02', 1, 1, 0);
INSERT INTO `dish_flavor` VALUES (1398089545865015297, 1398089545676271617, '温度', '[\"热饮\",\"常温\",\"去冰\",\"少冰\",\"多冰\"]', '2021-05-28 01:31:38', '2021-05-28 01:31:38', 1, 1, 0);
INSERT INTO `dish_flavor` VALUES (1398089782323097601, 1398089782285348866, '辣度', '[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]', '2021-05-28 01:32:34', '2021-05-28 01:32:34', 1, 1, 0);
INSERT INTO `dish_flavor` VALUES (1398090003262255106, 1398090003228700673, '忌口', '[\"不要葱\",\"不要蒜\",\"不要香菜\",\"不要辣\"]', '2021-05-28 01:33:27', '2021-05-28 01:33:27', 1, 1, 0);
INSERT INTO `dish_flavor` VALUES (1398090264554811394, 1398090264517062657, '忌口', '[\"不要葱\",\"不要蒜\",\"不要香菜\",\"不要辣\"]', '2021-05-28 01:34:29', '2021-05-28 01:34:29', 1, 1, 0);
INSERT INTO `dish_flavor` VALUES (1398090455399837698, 1398090455324340225, '辣度', '[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]', '2021-05-28 01:35:14', '2021-05-28 01:35:14', 1, 1, 0);
INSERT INTO `dish_flavor` VALUES (1398090685449023490, 1398090685419663362, '温度', '[\"热饮\",\"常温\",\"去冰\",\"少冰\",\"多冰\"]', '2021-05-28 01:36:09', '2021-05-28 01:36:09', 1, 1, 0);
INSERT INTO `dish_flavor` VALUES (1398090825358422017, 1398090825329061889, '忌口', '[\"不要葱\",\"不要蒜\",\"不要香菜\",\"不要辣\"]', '2021-05-28 01:36:43', '2021-05-28 01:36:43', 1, 1, 0);
INSERT INTO `dish_flavor` VALUES (1398091007051476993, 1398091007017922561, '辣度', '[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]', '2021-05-28 01:37:26', '2021-05-28 01:37:26', 1, 1, 0);
INSERT INTO `dish_flavor` VALUES (1398091296164851713, 1398091296131297281, '辣度', '[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]', '2021-05-28 01:38:35', '2021-05-28 01:38:35', 1, 1, 0);
INSERT INTO `dish_flavor` VALUES (1398091546531246081, 1398091546480914433, '忌口', '[\"不要葱\",\"不要蒜\",\"不要香菜\",\"不要辣\"]', '2021-05-28 01:39:35', '2021-05-28 01:39:35', 1, 1, 0);
INSERT INTO `dish_flavor` VALUES (1398091729809747969, 1398091729788776450, '辣度', '[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]', '2021-05-28 01:40:18', '2021-05-28 01:40:18', 1, 1, 0);
INSERT INTO `dish_flavor` VALUES (1398091889499484161, 1398091889449152513, '辣度', '[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]', '2021-05-28 01:40:56', '2021-05-28 01:40:56', 1, 1, 0);
INSERT INTO `dish_flavor` VALUES (1398092095179763713, 1398092095142014978, '辣度', '[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]', '2021-05-28 01:41:45', '2021-05-28 01:41:45', 1, 1, 0);
INSERT INTO `dish_flavor` VALUES (1398092283877306370, 1398092283847946241, '辣度', '[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]', '2021-05-28 01:42:30', '2021-05-28 01:42:30', 1, 1, 0);
INSERT INTO `dish_flavor` VALUES (1398094018939236354, 1398094018893099009, '辣度', '[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]', '2021-05-28 01:49:24', '2021-05-28 01:49:24', 1, 1, 0);
INSERT INTO `dish_flavor` VALUES (1398094391494094850, 1398094391456346113, '辣度', '[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]', '2021-05-28 01:50:53', '2021-05-28 01:50:53', 1, 1, 0);
INSERT INTO `dish_flavor` VALUES (1399574026165727233, 1399305325713600514, '辣度', '[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]', '2021-06-01 03:50:25', '2021-06-01 03:50:25', 1399309715396669441, 1399309715396669441, 0);
INSERT INTO `dish_flavor` VALUES (1760121716029566978, 1760121716029566977, '辣度', '[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]', '2024-02-21 09:58:13', '2024-02-21 09:58:13', 1, 1, 0);
INSERT INTO `dish_flavor` VALUES (1760124230342840322, 1760124230326063106, '辣度', '[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]', '2024-02-21 10:08:13', '2024-02-21 10:08:13', 1, 1, 0);
INSERT INTO `dish_flavor` VALUES (1760125834848669699, 1760125834848669698, '辣度', '[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]', '2024-02-21 10:14:35', '2024-02-21 10:14:35', 1, 1, 0);
INSERT INTO `dish_flavor` VALUES (1760126067989057539, 1760126067989057538, '忌口', '[\"不要葱\",\"不要蒜\",\"不要香菜\",\"不要辣\"]', '2024-02-21 10:15:31', '2024-02-21 10:15:31', 1, 1, 0);
INSERT INTO `dish_flavor` VALUES (1760126271278583811, 1760126271278583810, '忌口', '[\"不要葱\",\"不要蒜\",\"不要香菜\",\"不要辣\"]', '2024-02-21 10:16:19', '2024-02-21 10:16:19', 1, 1, 0);
INSERT INTO `dish_flavor` VALUES (1760127026760814594, 1760127026693705729, '辣度', '[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]', '2024-02-21 10:19:19', '2024-02-21 10:19:19', 1, 1, 0);
INSERT INTO `dish_flavor` VALUES (1760127193975132162, 1760127193975132161, '辣度', '[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]', '2024-02-21 10:19:59', '2024-02-21 10:19:59', 1, 1, 0);
INSERT INTO `dish_flavor` VALUES (1760127392529289218, 1760127392529289217, '辣度', '[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]', '2024-02-21 10:20:47', '2024-02-21 10:20:47', 1, 1, 0);
INSERT INTO `dish_flavor` VALUES (1760127604563939331, 1760127604563939330, '辣度', '[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]', '2024-02-21 10:21:37', '2024-02-21 10:21:37', 1, 1, 0);
INSERT INTO `dish_flavor` VALUES (1760127752975192067, 1760127752975192066, '辣度', '[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]', '2024-02-21 10:22:13', '2024-02-21 10:22:13', 1, 1, 0);
INSERT INTO `dish_flavor` VALUES (1760128692125995010, 1760128692058886145, '忌口', '[\"不要葱\",\"不要蒜\",\"不要香菜\",\"不要辣\"]', '2024-02-21 10:25:56', '2024-02-21 10:25:56', 1, 1, 0);
INSERT INTO `dish_flavor` VALUES (1760128868051881987, 1760128868051881986, '辣度', '[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]', '2024-02-21 10:26:38', '2024-02-21 10:26:38', 1, 1, 0);
INSERT INTO `dish_flavor` VALUES (1760128868051881988, 1760128868051881986, '忌口', '[\"不要葱\",\"不要蒜\",\"不要香菜\",\"不要辣\"]', '2024-02-21 10:26:38', '2024-02-21 10:26:38', 1, 1, 0);
INSERT INTO `dish_flavor` VALUES (1760129091675394051, 1760129091675394050, '忌口', '[\"不要葱\",\"不要蒜\",\"不要香菜\",\"不要辣\"]', '2024-02-21 10:27:32', '2024-02-21 10:27:32', 1, 1, 0);
INSERT INTO `dish_flavor` VALUES (1760129091675394052, 1760129091675394050, '辣度', '[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]', '2024-02-21 10:27:32', '2024-02-21 10:27:32', 1, 1, 0);
INSERT INTO `dish_flavor` VALUES (1760129343182639105, 1760129343115530242, '辣度', '[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]', '2024-02-21 10:28:32', '2024-02-21 10:28:32', 1, 1, 0);
INSERT INTO `dish_flavor` VALUES (1760129962131886082, 1760129962131886081, '辣度', '[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]', '2024-02-21 10:30:59', '2024-02-21 10:30:59', 1, 1, 0);
INSERT INTO `dish_flavor` VALUES (1760130679903129602, 1760130679903129601, '甜味', '[\"无糖\",\"少糖\",\"半糖\",\"多糖\",\"全糖\"]', '2024-02-21 10:33:50', '2024-02-21 10:33:50', 1, 1, 0);
INSERT INTO `dish_flavor` VALUES (1760130982404722690, 1760130982404722689, '甜味', '[\"无糖\",\"少糖\",\"半糖\",\"多糖\",\"全糖\"]', '2024-02-21 10:35:03', '2024-02-21 10:35:03', 1, 1, 0);
INSERT INTO `dish_flavor` VALUES (1760131144971751426, 1760131144971751425, '甜味', '[\"无糖\",\"少糖\",\"半糖\",\"多糖\",\"全糖\"]', '2024-02-21 10:35:41', '2024-02-21 10:35:41', 1, 1, 0);
INSERT INTO `dish_flavor` VALUES (1984465005260230657, 1984465005197316097, '辣度', '[\"微辣\",\"中辣\",\"重辣\"]', '2025-11-01 11:38:21', '2025-11-01 11:38:21', 1, 1, 0);
INSERT INTO `dish_flavor` VALUES (1984465005260230658, 1984465005197316097, '甜味', '[\"少糖\",\"半糖\",\"多糖\",\"全糖\"]', '2025-11-01 11:38:21', '2025-11-01 11:38:21', 1, 1, 0);
INSERT INTO `dish_flavor` VALUES (1984465005260230659, 1984465005197316097, '忌口', '[\"不要蒜\",\"不要香菜\",\"不要辣\"]', '2025-11-01 11:38:21', '2025-11-01 11:38:21', 1, 1, 0);
INSERT INTO `dish_flavor` VALUES (1984564493672943618, 1984564493610029057, '甜味', '[\"无糖\",\"少糖\",\"半糖\",\"多糖\",\"全糖\"]', '2026-01-05 19:11:58', '2026-01-05 19:11:58', 2008127998590287873, 2008127998590287873, 0);
INSERT INTO `dish_flavor` VALUES (1984564493672943619, 1984564493610029057, '温度', '[\"热饮\",\"常温\",\"去冰\",\"少冰\",\"多冰\"]', '2026-01-05 19:11:58', '2026-01-05 19:11:58', 2008127998590287873, 2008127998590287873, 0);
INSERT INTO `dish_flavor` VALUES (1984564493672943620, 1984564493610029057, '辣度', '[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]', '2026-01-05 19:11:58', '2026-01-05 19:11:58', 2008127998590287873, 2008127998590287873, 0);

-- ----------------------------
-- Table structure for employee
-- ----------------------------
DROP TABLE IF EXISTS `employee`;
CREATE TABLE `employee`  (
  `id` bigint NOT NULL COMMENT '主键',
  `name` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '姓名',
  `username` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '用户名',
  `password` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '密码',
  `phone` varchar(11) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '手机号',
  `sex` varchar(2) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '性别',
  `id_number` varchar(18) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '身份证号',
  `status` int NOT NULL DEFAULT 1 COMMENT '状态 0:禁用，1:正常',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `update_time` datetime NOT NULL COMMENT '更新时间',
  `create_user` bigint NOT NULL COMMENT '创建人',
  `update_user` bigint NOT NULL COMMENT '修改人',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `idx_username`(`username` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '员工信息' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of employee
-- ----------------------------
INSERT INTO `employee` VALUES (1, '后台管理员', 'admin', 'e10adc3949ba59abbe56e057f20f883e', '13812312312', '1', '110101199001010047', 1, '2021-05-06 17:20:07', '2021-05-10 02:24:09', 1, 1);
INSERT INTO `employee` VALUES (1759757964855812098, '张三', 'shitang', 'e10adc3949ba59abbe56e057f20f883e', '15183548070', '1', '512365845242512563', 1, '2024-02-20 09:52:48', '2024-02-20 09:52:48', 1, 1);
INSERT INTO `employee` VALUES (1984464710497128449, '员工1', 'yuangong001', 'e10adc3949ba59abbe56e057f20f883e', '17812345678', '1', '513721199706267339', 1, '2025-11-01 11:37:11', '2025-11-01 11:37:18', 1, 1);

-- ----------------------------
-- Table structure for order_detail
-- ----------------------------
DROP TABLE IF EXISTS `order_detail`;
CREATE TABLE `order_detail`  (
  `id` bigint NOT NULL COMMENT '主键',
  `name` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '名字',
  `image` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '图片',
  `order_id` bigint NOT NULL COMMENT '订单id',
  `dish_id` bigint NULL DEFAULT NULL COMMENT '菜品id',
  `setmeal_id` bigint NULL DEFAULT NULL COMMENT '套餐id',
  `dish_flavor` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '口味',
  `number` int NOT NULL DEFAULT 1 COMMENT '数量',
  `amount` decimal(10, 2) NOT NULL COMMENT '金额',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '订单明细表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of order_detail
-- ----------------------------
INSERT INTO `order_detail` VALUES (1760122058951667715, '牛肉面', 'f43605be-002c-43f6-8f25-1872c4f7467e.jpg', 1760122058951667714, 1760121716029566977, NULL, '微辣', 1, 15.00);
INSERT INTO `order_detail` VALUES (1760868711862181891, '鸡汤面', '9287163b-44ff-4721-892e-99bd5174e2cc.jpg', 1760868711862181890, 1760126271278583810, NULL, '不要蒜', 1, 15.00);
INSERT INTO `order_detail` VALUES (1984446100898754561, '鸡汤面', '9287163b-44ff-4721-892e-99bd5174e2cc.jpg', 1984446100835840002, 1760126271278583810, NULL, '不要蒜', 1, 15.00);
INSERT INTO `order_detail` VALUES (1984446100965863426, '甜水面', '33ef57fa-0aa7-46dc-9000-d65881e834ff.jpg', 1984446100835840002, 1760126067989057538, NULL, '不要蒜', 1, 15.00);
INSERT INTO `order_detail` VALUES (1984497079555870721, '湘菜套餐', '1a4d2ee6-9873-4729-9c87-d182aa8f4a72.jpg', 1984497079325184001, NULL, 1984465230574047234, NULL, 1, 19.90);
INSERT INTO `order_detail` VALUES (1984556395226869761, '湘菜套餐', '1a4d2ee6-9873-4729-9c87-d182aa8f4a72.jpg', 1984556395163955201, NULL, 1984465230574047234, NULL, 1, 19.90);
INSERT INTO `order_detail` VALUES (1984556395226869762, '鸡汤面', '9287163b-44ff-4721-892e-99bd5174e2cc.jpg', 1984556395163955201, 1760126271278583810, NULL, '不要香菜', 1, 15.00);
INSERT INTO `order_detail` VALUES (1984564852936052737, '鸡汤面', '9287163b-44ff-4721-892e-99bd5174e2cc.jpg', 1984564852806029313, 1760126271278583810, NULL, '不要香菜', 2, 15.00);
INSERT INTO `order_detail` VALUES (1984564852936052738, '甜水面', '33ef57fa-0aa7-46dc-9000-d65881e834ff.jpg', 1984564852806029313, 1760126067989057538, NULL, '不要辣', 2, 15.00);
INSERT INTO `order_detail` VALUES (2008124396979204097, '薯条', '5d8d59bd-3228-4692-aaf0-bfc9773b1685.jpg', 2008124396916289538, 1760129817881382914, NULL, NULL, 1, 20.00);
INSERT INTO `order_detail` VALUES (2008128202097917954, '小湘菜', 'a7d6437a-f482-4677-a785-7b5879237b99.jpg', 2008128202030809089, NULL, 1984564658886578177, NULL, 1, 30.00);
INSERT INTO `order_detail` VALUES (2008130662908657666, '凉拌黄瓜', 'a72e0b95-e77a-43e5-a1ed-923309a65678.jpg', 2008130662841548802, 1984564493610029057, NULL, '半糖,去冰,中辣', 1, 19.90);
INSERT INTO `order_detail` VALUES (2008541192097898498, '鸡汤面', '9287163b-44ff-4721-892e-99bd5174e2cc.jpg', 2008541192022401025, 1760126271278583810, NULL, '不要蒜', 1, 15.00);

-- ----------------------------
-- Table structure for orders
-- ----------------------------
DROP TABLE IF EXISTS `orders`;
CREATE TABLE `orders`  (
  `id` bigint NOT NULL COMMENT '主键',
  `number` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '订单号',
  `status` int NOT NULL DEFAULT 1 COMMENT '订单状态 1待付款，2待派送，3已派送，4已完成，5已取消',
  `user_id` bigint NOT NULL COMMENT '下单用户',
  `address_book_id` bigint NOT NULL COMMENT '地址id',
  `order_time` datetime NOT NULL COMMENT '下单时间',
  `checkout_time` datetime NOT NULL COMMENT '结账时间',
  `pay_method` int NOT NULL DEFAULT 1 COMMENT '支付方式 1微信,2支付宝',
  `amount` decimal(10, 2) NOT NULL COMMENT '实收金额',
  `remark` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '备注',
  `phone` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `address` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `user_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `consignee` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '订单表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of orders
-- ----------------------------
INSERT INTO `orders` VALUES (1760122058951667714, '1760122058951667714', 4, 1760112961804087298, 1760121995848364033, '2024-02-21 09:59:35', '2024-02-21 09:59:35', 1, 15.00, '送快点', '15168452365', '成都', NULL, '张三');
INSERT INTO `orders` VALUES (1984446100835840002, '1984446100835840002', 3, 1984445835961348098, 1984446031352999938, '2025-11-01 10:23:14', '2025-11-01 10:23:14', 1, 30.00, '不要辣', '13412345678', '广东省广州市白云区', NULL, '网三');
INSERT INTO `orders` VALUES (1984497079325184001, '1984497079325184001', 3, 1984496799640604674, 1984496966737481730, '2025-11-01 13:45:49', '2025-11-01 13:45:49', 1, 19.00, '', '15612345678', '测试', NULL, '张三');
INSERT INTO `orders` VALUES (1984556395163955201, '1984556395163955201', 4, 1984496799640604674, 1984496966737481730, '2025-11-01 17:41:31', '2025-11-01 17:41:31', 1, 34.00, '', '15612345678', '测试', NULL, '张三');
INSERT INTO `orders` VALUES (1984564852806029313, '1984564852806029313', 4, 1984496799640604674, 1984496966737481730, '2025-11-01 18:15:07', '2025-11-01 18:15:07', 1, 60.00, '少放辣椒谢谢', '15612345678', '测试', NULL, '张三');
INSERT INTO `orders` VALUES (2008124396916289538, '2008124396916289538', 4, 1984448461230829569, 2008124354193108993, '2026-01-05 18:32:20', '2026-01-05 18:32:20', 1, 20.00, '', '13506253153', '123', NULL, 'gyq');
INSERT INTO `orders` VALUES (2008128202030809089, '2008128202030809089', 4, 2008127998590287873, 2008128094287527937, '2026-01-05 18:47:27', '2026-01-05 18:47:27', 1, 30.00, '', '13506253153', '淮阴师范', NULL, '123');
INSERT INTO `orders` VALUES (2008130662841548802, '2008130662841548802', 3, 2008127998590287873, 2008128094287527937, '2026-01-05 18:57:14', '2026-01-05 18:57:14', 1, 19.00, '', '13506253153', '淮阴师范', NULL, '123');
INSERT INTO `orders` VALUES (2008541192022401025, '2008541192022401025', 4, 2008127998590287873, 2008128094287527937, '2026-01-06 22:08:32', '2026-01-06 22:08:32', 1, 15.00, '', '13506253153', '淮阴师范', NULL, '123');

-- ----------------------------
-- Table structure for setmeal
-- ----------------------------
DROP TABLE IF EXISTS `setmeal`;
CREATE TABLE `setmeal`  (
  `id` bigint NOT NULL COMMENT '主键',
  `category_id` bigint NOT NULL COMMENT '菜品分类id',
  `name` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '套餐名称',
  `price` decimal(10, 2) NOT NULL COMMENT '套餐价格',
  `status` int NULL DEFAULT NULL COMMENT '状态 0:停用 1:启用',
  `code` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '编码',
  `description` varchar(512) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '描述信息',
  `image` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '图片',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `update_time` datetime NOT NULL COMMENT '更新时间',
  `create_user` bigint NOT NULL COMMENT '创建人',
  `update_user` bigint NOT NULL COMMENT '修改人',
  `is_deleted` int NOT NULL DEFAULT 0 COMMENT '是否删除',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `idx_setmeal_name`(`name` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '套餐' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of setmeal
-- ----------------------------
INSERT INTO `setmeal` VALUES (1984465230574047234, 1984464790646083585, '湘菜套餐', 1990.00, 1, '', '套餐好吃不贵', '1a4d2ee6-9873-4729-9c87-d182aa8f4a72.jpg', '2025-11-01 11:39:15', '2025-11-01 11:39:22', 1, 1, 0);
INSERT INTO `setmeal` VALUES (1984564658886578177, 1984464790646083585, '小湘菜', 3000.00, 1, '', '套餐好吃 美味', 'a7d6437a-f482-4677-a785-7b5879237b99.jpg', '2025-11-01 18:14:21', '2025-11-01 18:14:21', 1, 1, 0);

-- ----------------------------
-- Table structure for setmeal_dish
-- ----------------------------
DROP TABLE IF EXISTS `setmeal_dish`;
CREATE TABLE `setmeal_dish`  (
  `id` bigint NOT NULL COMMENT '主键',
  `setmeal_id` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '套餐id ',
  `dish_id` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '菜品id',
  `name` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '菜品名称 （冗余字段）',
  `price` decimal(10, 2) NULL DEFAULT NULL COMMENT '菜品原价（冗余字段）',
  `copies` int NOT NULL COMMENT '份数',
  `sort` int NOT NULL DEFAULT 0 COMMENT '排序',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `update_time` datetime NOT NULL COMMENT '更新时间',
  `create_user` bigint NOT NULL COMMENT '创建人',
  `update_user` bigint NOT NULL COMMENT '修改人',
  `is_deleted` int NOT NULL DEFAULT 0 COMMENT '是否删除',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '套餐菜品关系' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of setmeal_dish
-- ----------------------------
INSERT INTO `setmeal_dish` VALUES (1984465230645350402, '1984465230574047234', '1760127752975192066', '熬小鱼', 2500.00, 1, 0, '2025-11-01 11:39:15', '2025-11-01 11:39:15', 1, 1, 0);
INSERT INTO `setmeal_dish` VALUES (1984465230645350403, '1984465230574047234', '1760127604563939330', '松花蛋', 2500.00, 1, 0, '2025-11-01 11:39:15', '2025-11-01 11:39:15', 1, 1, 0);
INSERT INTO `setmeal_dish` VALUES (1984564658949492738, '1984564658886578177', '1760126271278583810', '鸡汤面', 1500.00, 1, 0, '2025-11-01 18:14:21', '2025-11-01 18:14:21', 1, 1, 0);
INSERT INTO `setmeal_dish` VALUES (1984564658949492739, '1984564658886578177', '1760126067989057538', '甜水面', 1500.00, 1, 0, '2025-11-01 18:14:21', '2025-11-01 18:14:21', 1, 1, 0);

-- ----------------------------
-- Table structure for shopping_cart
-- ----------------------------
DROP TABLE IF EXISTS `shopping_cart`;
CREATE TABLE `shopping_cart`  (
  `id` bigint NOT NULL COMMENT '主键',
  `name` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '名称',
  `image` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '图片',
  `user_id` bigint NOT NULL COMMENT '主键',
  `dish_id` bigint NULL DEFAULT NULL COMMENT '菜品id',
  `setmeal_id` bigint NULL DEFAULT NULL COMMENT '套餐id',
  `dish_flavor` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '口味',
  `number` int NOT NULL DEFAULT 1 COMMENT '数量',
  `amount` decimal(10, 2) NOT NULL COMMENT '金额',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '购物车' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of shopping_cart
-- ----------------------------
INSERT INTO `shopping_cart` VALUES (1761957596784533506, '甜水面', '33ef57fa-0aa7-46dc-9000-d65881e834ff.jpg', 1760112961804087298, 1760126067989057538, NULL, '不要蒜', 1, 15.00, '2024-02-26 11:33:21');
INSERT INTO `shopping_cart` VALUES (1839551878880485378, '薯条', '5d8d59bd-3228-4692-aaf0-bfc9773b1685.jpg', 1839550282238976002, 1760129817881382914, NULL, NULL, 1, 20.00, '2024-09-27 14:25:20');
INSERT INTO `shopping_cart` VALUES (1984465383854886913, '湘菜套餐', '1a4d2ee6-9873-4729-9c87-d182aa8f4a72.jpg', 1, NULL, 1984465230574047234, NULL, 1, 19.90, '2025-11-01 11:39:52');
INSERT INTO `shopping_cart` VALUES (1984465455283884033, '熬小鱼', '478b72b4-6f37-4a3b-8bae-943b1a22860b.jpg', 1, 1760127752975192066, NULL, '中辣', 2, 25.00, '2025-11-01 11:40:09');
INSERT INTO `shopping_cart` VALUES (1984465487898791938, '炸鸡', '2e622b16-5198-4ac4-96ae-7cc4317e78f3.jpg', 1, 1760129962131886081, NULL, '中辣', 1, 25.00, '2025-11-01 11:40:17');
INSERT INTO `shopping_cart` VALUES (1984465511017795586, '红茶拿铁', 'e3a47733-0df2-46b5-aac7-7861d9a830f1.jpg', 1, 1760130982404722689, NULL, '全糖', 1, 25.00, '2025-11-01 11:40:22');

-- ----------------------------
-- Table structure for user
-- ----------------------------
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user`  (
  `id` bigint NOT NULL COMMENT '主键',
  `name` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '姓名',
  `phone` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '手机号',
  `sex` varchar(2) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '性别',
  `id_number` varchar(18) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '身份证号',
  `avatar` varchar(500) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '头像',
  `status` int NULL DEFAULT 0 COMMENT '状态 0:禁用，1:正常',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '用户信息' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of user
-- ----------------------------
INSERT INTO `user` VALUES (1760112961804087298, '测试名称2', '19980576314', NULL, NULL, NULL, 1);
INSERT INTO `user` VALUES (1839550282238976002, '测试名称1', '19980576315', NULL, NULL, NULL, 1);
INSERT INTO `user` VALUES (1984445835961348098, NULL, '13512345678', NULL, NULL, NULL, 1);
INSERT INTO `user` VALUES (1984448461230829569, NULL, '17812345678', NULL, NULL, NULL, 1);
INSERT INTO `user` VALUES (1984450405139664898, NULL, '15812345678', NULL, NULL, NULL, 1);
INSERT INTO `user` VALUES (1984452154504167425, NULL, '18912345678', NULL, NULL, NULL, 1);
INSERT INTO `user` VALUES (1984465355186819073, NULL, '15912345678', NULL, NULL, NULL, 1);
INSERT INTO `user` VALUES (1984496799640604674, NULL, '19012345678', NULL, NULL, NULL, 1);
INSERT INTO `user` VALUES (2008127936535560194, NULL, '	 17812345678', NULL, NULL, NULL, 1);
INSERT INTO `user` VALUES (2008127998590287873, NULL, '13506253153', NULL, NULL, NULL, 1);

SET FOREIGN_KEY_CHECKS = 1;
