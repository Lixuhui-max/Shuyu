/*
 Navicat Premium Dump SQL

 Source Server         : shuyou_db
 Source Server Type    : MySQL
 Source Server Version : 80040 (8.0.40)
 Source Host           : localhost:3306
 Source Schema         : project

 Target Server Type    : MySQL
 Target Server Version : 80040 (8.0.40)
 File Encoding         : 65001

 Date: 04/05/2026 19:32:25
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for activity
-- ----------------------------
DROP TABLE IF EXISTS `activity`;
CREATE TABLE `activity`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `cover_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `created_at` datetime(6) NOT NULL,
  `description` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `end_date` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `location` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `max_participants` int NULL DEFAULT NULL,
  `organizer_id` bigint NOT NULL,
  `organizer_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `participant_count` int NOT NULL,
  `start_date` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `status` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `title` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `activity_type` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `approval_status` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `UK_76m5oa9mk3fc03eiro4xcr4q5`(`code` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of activity
-- ----------------------------
INSERT INTO `activity` VALUES (3, 'activity-1775542215219', '', '2026-04-07 06:10:15.223331', '1111', '2026-04-15T17:41', '线下', NULL, 4, 'admin', 1, '2026-04-15T02:42', 'ended', '测试1', '2026-04-15 10:45:17.563370', NULL, 'approved');
INSERT INTO `activity` VALUES (4, 'activity-1776250171853', '', '2026-04-15 10:49:31.853148', '2', '2026-04-17T18:49', '线上', NULL, 8, 'admin', 0, '2026-04-15T18:49', 'upcoming', '测试2', '2026-04-15 11:04:46.266832', 'offline', 'pending');
INSERT INTO `activity` VALUES (5, 'activity-1776250188414', '', '2026-04-15 10:49:48.414235', '1', '2026-04-26T18:49', '线下', NULL, 8, 'admin', 0, '2026-04-15T18:49', 'upcoming', '测试3', '2026-04-19 13:31:52.180441', 'offline', 'pending');

-- ----------------------------
-- Table structure for activity_participant
-- ----------------------------
DROP TABLE IF EXISTS `activity_participant`;
CREATE TABLE `activity_participant`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `activity_id` bigint NULL DEFAULT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `joined_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `activity_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_activity_participant`(`activity_code` ASC, `user_id` ASC) USING BTREE,
  UNIQUE INDEX `uk_activity_participant_activity_user`(`activity_id` ASC, `user_id` ASC) USING BTREE,
  INDEX `idx_activity_participant_user`(`user_id` ASC) USING BTREE,
  CONSTRAINT `fk_activity_participant_user` FOREIGN KEY (`user_id`) REFERENCES `user_account` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of activity_participant
-- ----------------------------
INSERT INTO `activity_participant` VALUES (3, NULL, 4, '2026-04-15 11:02:23.554', 'activity-1775542215219');

-- ----------------------------
-- Table structure for activity_schedule
-- ----------------------------
DROP TABLE IF EXISTS `activity_schedule`;
CREATE TABLE `activity_schedule`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `activity_id` bigint UNSIGNED NOT NULL,
  `start_time` datetime(3) NOT NULL,
  `title` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `description` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `sort_order` int NOT NULL DEFAULT 0,
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_activity_schedule_activity_sort`(`activity_id` ASC, `sort_order` ASC) USING BTREE,
  CONSTRAINT `fk_activity_schedule_activity` FOREIGN KEY (`activity_id`) REFERENCES `reading_activity` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of activity_schedule
-- ----------------------------

-- ----------------------------
-- Table structure for book
-- ----------------------------
DROP TABLE IF EXISTS `book`;
CREATE TABLE `book`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `author` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `cover_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `publisher` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `publish_date` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `pages` int NULL DEFAULT NULL,
  `isbn` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `tag` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `rating_avg` decimal(3, 2) NOT NULL DEFAULT 0.00,
  `review_count` int NOT NULL DEFAULT 0,
  `is_featured` tinyint NOT NULL DEFAULT 0,
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3),
  `featured` bit(1) NOT NULL,
  `rating` double NOT NULL,
  `reviews` int NOT NULL,
  `code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `UK_gltpld6vrf110ldf8pwwphj7a`(`code` ASC) USING BTREE,
  UNIQUE INDEX `uk_book_isbn`(`isbn` ASC) USING BTREE,
  INDEX `idx_book_title`(`title` ASC) USING BTREE,
  INDEX `idx_book_author`(`author` ASC) USING BTREE,
  INDEX `idx_book_tag`(`tag` ASC) USING BTREE,
  INDEX `idx_book_featured`(`is_featured` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 67 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of book
-- ----------------------------
INSERT INTO `book` VALUES (20, '百年孤独', '加西亚·马尔克斯', '/photos/book-cover-1776661476034.png', '魔幻现实主义代表作，讲述布恩迪亚家族七代人的历史循环。', '南海出版公司', '2011-06', 360, '9787544253994', '文学小说', 0.00, 0, 0, '2026-04-06 12:03:31.537', '2026-04-20 05:04:36.048', b'1', 4.8, 1320, 'lit-004');
INSERT INTO `book` VALUES (22, '史记', '司马迁', '/photos/book-cover-1776661481286.jpg', '中国纪传体通史经典，奠定后世史书体例。', '中华书局', '2006-01', 3248, '9787101003048', '历史传记', 0.00, 0, 0, '2026-04-06 12:03:31.546', '2026-04-20 05:04:41.292', b'1', 5, 4, 'his-001');
INSERT INTO `book` VALUES (23, '万历十五年', '黄仁宇', '/photos/book-cover-1776661486037.jpg', '从晚明关键年份切入，分析制度与历史走向。', '中华书局', '2006-08', 280, '9787101054491', '历史传记', 0.00, 0, 0, '2026-04-06 12:03:31.552', '2026-04-20 05:04:46.042', b'0', 5, 2, 'his-002');
INSERT INTO `book` VALUES (24, '人类群星闪耀时', '斯蒂芬·茨威格', '/photos/book-cover-1776661492726.jpg', '以文学化笔法再现影响世界进程的历史瞬间。', '上海译文出版社', '2004-10', 356, '9787544702324', '历史传记', 0.00, 0, 0, '2026-04-06 12:03:31.557', '2026-04-20 05:04:52.731', b'0', 4.7, 870, 'his-003');
INSERT INTO `book` VALUES (25, '苏东坡传', '林语堂', '/photos/book-cover-1776661499404.png', '讲述苏东坡的人生起伏与人格魅力。', '湖南文艺出版社', '2014-01', 416, '9787540475604', '历史传记', 0.00, 0, 0, '2026-04-06 12:03:31.563', '2026-04-20 05:04:59.410', b'0', 4.7, 760, 'his-004');
INSERT INTO `book` VALUES (26, '拿破仑传', '艾米尔·路德维希', '/photos/book-cover-1776661504887.jpg', '欧洲传记经典，从政治与人格双线刻画拿破仑。', '华文出版社', '2012-01', 498, '9787511722676', '历史传记', 0.00, 0, 0, '2026-04-06 12:03:31.567', '2026-04-20 05:05:04.893', b'0', 4.6, 530, 'his-005');
INSERT INTO `book` VALUES (27, '代码大全', '史蒂夫·迈克康奈尔', '/photos/book-cover-1776661510831.jpg', '软件构建实践经典，覆盖编码规范与工程细节。', '电子工业出版社', '2011-05', 914, '9780735619678', '计算机编程', 0.00, 0, 0, '2026-04-06 12:03:31.572', '2026-04-20 05:05:10.836', b'1', 4.9, 1450, 'cs-001');
INSERT INTO `book` VALUES (28, '代码整洁之道', '罗伯特·C·马丁', '/photos/book-cover-1776661516934.jpg', '以可维护性为目标，系统阐述整洁代码原则。', '人民邮电出版社', '2010-01', 328, '9780132350884', '计算机编程', 0.00, 0, 0, '2026-04-06 12:03:31.577', '2026-04-20 05:05:16.940', b'0', 4.8, 1320, 'cs-002');
INSERT INTO `book` VALUES (29, '深入理解计算机系统', '兰德尔·E·布莱恩特', 'https://picsum.photos/seed/9780134092669/200/300', '从程序到硬件层面解释计算机系统工作机制。', '机械工业出版社', '2016-11', 730, '9780134092669', '计算机编程', 0.00, 0, 0, '2026-04-06 12:03:31.582', '2026-04-15 04:34:08.139', b'0', 4.9, 1180, 'cs-003');
INSERT INTO `book` VALUES (30, '算法导论', '托马斯·H·科尔曼', 'https://picsum.photos/seed/9780262033848/200/300', '算法与数据结构权威教材，覆盖设计与复杂度分析。', '机械工业出版社', '2013-01', 780, '9780262033848', '计算机编程', 0.00, 0, 0, '2026-04-06 12:03:31.587', '2026-04-15 04:34:08.161', b'0', 4.8, 980, 'cs-004');
INSERT INTO `book` VALUES (31, 'JavaScript高级程序设计', '尼古拉斯·C·扎卡斯', 'https://picsum.photos/seed/9781119366447/200/300', '前端开发经典，系统梳理 JavaScript 核心机制与实践。', '人民邮电出版社', '2020-03', 720, '9781119366447', '计算机编程', 0.00, 0, 0, '2026-04-06 12:03:31.593', '2026-04-15 05:34:51.372', b'0', 4.7, 860, 'cs-005');
INSERT INTO `book` VALUES (32, '思考，快与慢', '丹尼尔·卡尼曼', 'https://picsum.photos/seed/9780374533557/200/300', '行为经济学与认知心理学代表作，解释两套思维系统。', '中信出版社', '2012-07', 424, '9780374533557', '心理学', 0.00, 0, 0, '2026-04-06 12:03:31.600', '2026-04-15 09:51:56.951', b'1', 4.8, 1540, 'psy-001');
INSERT INTO `book` VALUES (33, '被讨厌的勇气', '岸见一郎', 'https://picsum.photos/seed/9781501197277/200/300', '以阿德勒心理学解释课题分离与自我成长。', '机械工业出版社', '2015-03', 197, '9781501197277', '心理学', 0.00, 0, 0, '2026-04-06 12:03:31.605', '2026-04-15 04:34:08.239', b'0', 4.7, 1380, 'psy-002');
INSERT INTO `book` VALUES (34, '自控力', '凯利·麦格尼格尔', 'https://picsum.photos/seed/9781583335086/200/300', '结合神经科学与行为策略，提供可执行的自控训练方法。', '文化发展出版社', '2012-08', 263, '9781583335086', '心理学', 0.00, 0, 0, '2026-04-06 12:03:31.610', '2026-04-15 09:51:56.971', b'0', 4.7, 970, 'psy-003');
INSERT INTO `book` VALUES (35, '影响力', '罗伯特·B·西奥迪尼', 'https://picsum.photos/seed/9780062937650/200/300', '社会心理学经典，解析说服与决策中的关键机制。', '中国人民大学出版社', '2010-09', 320, '9780062937650', '心理学', 0.00, 0, 0, '2026-04-06 12:03:31.614', '2026-04-15 09:51:56.983', b'0', 4.8, 1260, 'psy-004');
INSERT INTO `book` VALUES (36, '这才是心理学', '基思·斯坦诺维奇', 'https://picsum.photos/seed/9780205914128/200/300', '澄清心理学研究方法与常见认知误区。', '人民邮电出版社', '2015-01', 352, '9780205914128', '心理学', 0.00, 0, 0, '2026-04-06 12:03:31.620', '2026-04-15 04:34:08.312', b'0', 4.6, 690, 'psy-005');
INSERT INTO `book` VALUES (37, '国富论', '亚当·斯密', 'https://picsum.photos/seed/9780553585971/200/300', '古典经济学奠基之作，讨论分工、市场与财富增长。', '商务印书馆', '2009-06', 560, '9780553585971', '经济学', 0.00, 0, 0, '2026-04-06 12:03:31.625', '2026-04-15 04:34:08.329', b'1', 4.8, 920, 'eco-001');
INSERT INTO `book` VALUES (38, '资本论', '卡尔·马克思', 'https://picsum.photos/seed/9780140445688/200/300', '政治经济学经典，分析资本主义生产方式运行逻辑。', '人民出版社', '2004-01', 1000, '9780140445688', '经济学', 0.00, 0, 0, '2026-04-06 12:03:31.630', '2026-04-15 04:34:08.348', b'0', 4.7, 860, 'eco-002');
INSERT INTO `book` VALUES (39, '经济学原理', 'N. 格里高利·曼昆', 'https://picsum.photos/seed/9780357133484/200/300', '入门经济学教材，覆盖微观与宏观核心框架。', '北京大学出版社', '2020-01', 760, '9780357133484', '经济学', 0.00, 0, 0, '2026-04-06 12:03:31.635', '2026-04-15 04:34:08.368', b'0', 4.8, 1150, 'eco-003');
INSERT INTO `book` VALUES (40, '魔鬼经济学', '史蒂芬·列维特', 'https://picsum.photos/seed/9780060731335/200/300', '用经济学思维解释看似无关的社会现象。', '中信出版社', '2007-08', 280, '9780060731335', '经济学', 0.00, 0, 0, '2026-04-06 12:03:31.640', '2026-04-15 04:34:08.386', b'0', 4.6, 740, 'eco-004');
INSERT INTO `book` VALUES (41, '贫穷的本质', '阿比吉特·班纳吉', 'https://picsum.photos/seed/9781610390934/200/300', '基于发展经济学实证研究，探讨贫困与政策设计。', '中信出版社', '2013-01', 320, '9781610390934', '经济学', 0.00, 0, 0, '2026-04-06 12:03:31.645', '2026-04-15 04:34:08.404', b'0', 4.7, 680, 'eco-005');
INSERT INTO `book` VALUES (42, '猜猜我有多爱你', '山姆·麦克布雷尼', 'https://picsum.photos/seed/9781406358780/200/300', '经典亲子绘本，以温暖对话表达爱与陪伴。', '明天出版社', '2005-01', 32, '9781406358780', '少儿绘本', 0.00, 0, 0, '2026-04-06 12:03:31.651', '2026-04-15 04:34:08.420', b'1', 4.9, 1580, 'kid-001');
INSERT INTO `book` VALUES (43, '好饿的毛毛虫', '艾瑞·卡尔', 'https://picsum.photos/seed/9780399226908/200/300', '以拼贴画讲述毛毛虫成长过程，启发早期认知。', '明天出版社', '2008-01', 26, '9780399226908', '少儿绘本', 0.00, 0, 0, '2026-04-06 12:03:31.655', '2026-04-15 04:34:08.437', b'0', 4.9, 1490, 'kid-002');
INSERT INTO `book` VALUES (44, '大卫，不可以', '大卫·香农', 'https://picsum.photos/seed/9780590930024/200/300', '通过日常场景引导儿童建立行为边界。', '河北教育出版社', '2007-01', 32, '9780590930024', '少儿绘本', 0.00, 0, 0, '2026-04-06 12:03:31.660', '2026-04-15 04:34:08.458', b'0', 4.8, 930, 'kid-003');
INSERT INTO `book` VALUES (45, '团圆', '余丽琼', 'https://picsum.photos/seed/9780761455196/200/300', '以中国春节为背景，描绘亲情与离合。', '明天出版社', '2008-09', 40, '9780761455196', '少儿绘本', 0.00, 0, 0, '2026-04-06 12:03:31.665', '2026-04-15 04:34:08.500', b'0', 4.8, 760, 'kid-004');
INSERT INTO `book` VALUES (46, '活了100万次的猫', '佐野洋子', 'https://picsum.photos/seed/9784061272743/200/300', '通过寓言式故事表达生命与爱的意义。', '接力出版社', '2004-01', 32, '9784061272743', '少儿绘本', 0.00, 0, 0, '2026-04-06 12:03:31.668', '2026-04-15 04:34:08.531', b'0', 4.8, 820, 'kid-005');
INSERT INTO `book` VALUES (47, '时间简史', '史蒂芬·霍金', 'https://picsum.photos/seed/9780553380163/200/300', '面向大众介绍宇宙学与现代物理关键概念。', '湖南科学技术出版社', '2010-04', 248, '9780553380163', '科普科幻', 0.00, 0, 0, '2026-04-06 12:03:31.674', '2026-04-15 04:34:08.551', b'1', 4.7, 1430, 'sci-001');
INSERT INTO `book` VALUES (48, '枪炮、病菌与钢铁', '贾雷德·戴蒙德', 'https://picsum.photos/seed/9780393354324/200/300', '跨学科解释人类社会发展差异的成因。', '上海译文出版社', '2006-04', 532, '9780393354324', '科普科幻', 0.00, 0, 0, '2026-04-06 12:03:31.679', '2026-04-15 04:34:08.574', b'0', 4.8, 860, 'sci-002');
INSERT INTO `book` VALUES (49, '三体', '刘慈欣', 'https://picsum.photos/seed/9780765377067/200/300', '中国科幻代表作，探讨文明、科技与宇宙伦理。', '重庆出版社', '2008-01', 302, '9780765377067', '科普科幻', 0.00, 0, 0, '2026-04-06 12:03:31.683', '2026-04-15 04:34:08.595', b'0', 4.9, 2380, 'sci-003');
INSERT INTO `book` VALUES (50, '沙丘', '弗兰克·赫伯特', 'https://picsum.photos/seed/9780441172719/200/300', '史诗级科幻小说，融合政治、生态与宗教议题。', '江苏凤凰文艺出版社', '2017-05', 688, '9780441172719', '科普科幻', 0.00, 0, 0, '2026-04-06 12:03:31.689', '2026-04-15 04:34:08.618', b'0', 4.8, 980, 'sci-004');
INSERT INTO `book` VALUES (51, '基地', '艾萨克·阿西莫夫', 'https://picsum.photos/seed/9780553293357/200/300', '银河帝国系列开篇，提出“心理史学”宏大设定。', '江苏文艺出版社', '2005-09', 280, '9780553293357', '科普科幻', 0.00, 0, 0, '2026-04-06 12:03:31.694', '2026-04-15 04:34:08.637', b'0', 4.8, 890, 'sci-005');
INSERT INTO `book` VALUES (52, '卓有成效的管理者', '彼得·德鲁克', 'https://picsum.photos/seed/9780060833459/200/300', '管理学经典，强调知识工作者的时间与成果管理。', '机械工业出版社', '2009-09', 208, '9780060833459', '管理学', 0.00, 0, 0, '2026-04-06 12:03:31.700', '2026-04-15 04:34:08.654', b'1', 4.8, 1280, 'mgt-001');
INSERT INTO `book` VALUES (53, '从优秀到卓越', '吉姆·柯林斯', 'https://picsum.photos/seed/9780066620992/200/300', '通过企业案例研究总结组织持续卓越的关键因素。', '中信出版社', '2006-01', 320, '9780066620992', '管理学', 0.00, 0, 0, '2026-04-06 12:03:31.705', '2026-04-15 04:34:08.676', b'0', 4.7, 860, 'mgt-002');
INSERT INTO `book` VALUES (54, '金字塔原理', '芭芭拉·明托', 'https://picsum.photos/seed/9780273710516/200/300', '结构化表达经典方法，提升汇报与写作说服力。', '民主与建设出版社', '2013-09', 400, '9780273710516', '管理学', 0.00, 0, 0, '2026-04-06 12:03:31.711', '2026-04-15 04:34:08.695', b'0', 4.7, 910, 'mgt-003');
INSERT INTO `book` VALUES (55, '高效能人士的七个习惯', '史蒂芬·柯维', 'https://picsum.photos/seed/9780743269513/200/300', '个人与团队管理畅销书，强调原则导向的习惯养成。', '中国青年出版社', '2010-10', 354, '9780743269513', '管理学', 0.00, 0, 0, '2026-04-06 12:03:31.715', '2026-04-15 04:34:08.714', b'0', 4.8, 1340, 'mgt-004');
INSERT INTO `book` VALUES (56, '领导梯队', '拉姆·查兰', 'https://picsum.photos/seed/9780787960759/200/300', '围绕组织层级提出领导力发展模型与实践路径。', '机械工业出版社', '2011-01', 288, '9780787960759', '管理学', 0.00, 0, 0, '2026-04-06 12:03:31.721', '2026-04-15 04:34:08.731', b'0', 4.6, 620, 'mgt-005');
INSERT INTO `book` VALUES (61, '红楼梦', '曹雪芹', '/photos/book-cover-1776661536689.png', '中国古典长篇小说巅峰之作，描绘贾府兴衰与人物命运。', '人民文学出版社', '1996-12', 1600, '9787020002207', '文学小说', 0.00, 0, 0, '2026-04-14 17:36:45.507', '2026-04-20 05:05:36.695', b'1', 4.9, 1280, 'lit-001');
INSERT INTO `book` VALUES (63, '活着', '余华', '/photos/book-cover-1776661542160.png', '通过福贵一生的遭际，呈现普通人在时代洪流中的生存韧性。', '作家出版社', '2012-08', 191, '9787506365437', '文学小说', 0.00, 0, 0, '2026-04-15 03:45:42.617', '2026-04-20 05:05:42.166', b'0', 4.8, 1100, 'lit-002');
INSERT INTO `book` VALUES (65, '围城', '钱钟书', '/photos/book-cover-1776661549587.jpg', '以幽默讽刺笔法书写知识分子的婚恋与社会处境。', '人民文学出版社', '1991-02', 359, '9787020090006', '文学小说', 0.00, 0, 0, '2026-04-15 10:12:16.250', '2026-04-20 05:05:49.591', b'0', 4.7, 720, 'lit-003');
INSERT INTO `book` VALUES (66, '追风筝的人', '卡勒德·胡赛尼', 'https://picsum.photos/seed/9781594631931/200/300', '围绕友谊、背叛与救赎展开的成长叙事。', '上海人民出版社', '2006-05', 362, '9781594631931', '文学小说', 0.00, 0, 0, '2026-04-15 10:21:35.645', '2026-04-15 10:21:35.645', b'0', 4.7, 980, 'lit-005');

-- ----------------------------
-- Table structure for book_collection
-- ----------------------------
DROP TABLE IF EXISTS `book_collection`;
CREATE TABLE `book_collection`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` bigint UNSIGNED NOT NULL,
  `book_id` bigint UNSIGNED NOT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_book_collection_user_book`(`user_id` ASC, `book_id` ASC) USING BTREE,
  INDEX `idx_book_collection_book_id`(`book_id` ASC) USING BTREE,
  CONSTRAINT `fk_book_collection_book` FOREIGN KEY (`book_id`) REFERENCES `book` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_book_collection_user` FOREIGN KEY (`user_id`) REFERENCES `user_account` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of book_collection
-- ----------------------------

-- ----------------------------
-- Table structure for book_list
-- ----------------------------
DROP TABLE IF EXISTS `book_list`;
CREATE TABLE `book_list`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `title` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `description` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `cover_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `creator_id` bigint UNSIGNED NOT NULL,
  `is_public` tinyint NOT NULL DEFAULT 1,
  `follower_count` int NOT NULL DEFAULT 0,
  `rating_avg` decimal(3, 2) NOT NULL DEFAULT 0.00,
  `is_deleted` tinyint NOT NULL DEFAULT 0,
  `deleted_at` datetime(3) NULL DEFAULT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3),
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_book_list_creator_id`(`creator_id` ASC) USING BTREE,
  INDEX `idx_book_list_public`(`is_public` ASC) USING BTREE,
  CONSTRAINT `fk_book_list_creator` FOREIGN KEY (`creator_id`) REFERENCES `user_account` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of book_list
-- ----------------------------

-- ----------------------------
-- Table structure for book_list_collaborator
-- ----------------------------
DROP TABLE IF EXISTS `book_list_collaborator`;
CREATE TABLE `book_list_collaborator`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `book_list_id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `permission` enum('view','edit') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'view',
  `status` enum('invited','accepted','rejected') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'invited',
  `invited_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `responded_at` datetime(3) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_book_list_collab_list_user`(`book_list_id` ASC, `user_id` ASC) USING BTREE,
  INDEX `fk_book_list_collab_user`(`user_id` ASC) USING BTREE,
  CONSTRAINT `fk_book_list_collab_list` FOREIGN KEY (`book_list_id`) REFERENCES `book_list` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_book_list_collab_user` FOREIGN KEY (`user_id`) REFERENCES `user_account` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of book_list_collaborator
-- ----------------------------

-- ----------------------------
-- Table structure for book_list_follow
-- ----------------------------
DROP TABLE IF EXISTS `book_list_follow`;
CREATE TABLE `book_list_follow`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `book_list_id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_book_list_follow_list_user`(`book_list_id` ASC, `user_id` ASC) USING BTREE,
  INDEX `idx_book_list_follow_user`(`user_id` ASC) USING BTREE,
  CONSTRAINT `fk_book_list_follow_list` FOREIGN KEY (`book_list_id`) REFERENCES `book_list` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_book_list_follow_user` FOREIGN KEY (`user_id`) REFERENCES `user_account` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of book_list_follow
-- ----------------------------

-- ----------------------------
-- Table structure for book_list_item
-- ----------------------------
DROP TABLE IF EXISTS `book_list_item`;
CREATE TABLE `book_list_item`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `book_list_id` bigint UNSIGNED NOT NULL,
  `book_id` bigint UNSIGNED NOT NULL,
  `sort_order` int NOT NULL DEFAULT 0,
  `note` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_book_list_item_list_book`(`book_list_id` ASC, `book_id` ASC) USING BTREE,
  INDEX `idx_book_list_item_sort`(`book_list_id` ASC, `sort_order` ASC) USING BTREE,
  INDEX `fk_book_list_item_book`(`book_id` ASC) USING BTREE,
  CONSTRAINT `fk_book_list_item_book` FOREIGN KEY (`book_id`) REFERENCES `book` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_book_list_item_list` FOREIGN KEY (`book_list_id`) REFERENCES `book_list` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of book_list_item
-- ----------------------------

-- ----------------------------
-- Table structure for book_review
-- ----------------------------
DROP TABLE IF EXISTS `book_review`;
CREATE TABLE `book_review`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `book_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint NOT NULL,
  `user_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `rating` double NOT NULL,
  `content` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_book_review_book`(`book_code` ASC) USING BTREE,
  INDEX `idx_book_review_user`(`user_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 18 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of book_review
-- ----------------------------
INSERT INTO `book_review` VALUES (1, 'cs-002', 2, '123', 5, '111', '2026-04-15 04:34:55', '2026-04-15 06:15:15');
INSERT INTO `book_review` VALUES (2, 'his-001', 3, '蔡徐坤', 5, '1111', '2026-04-15 04:46:59', '2026-04-15 04:46:59');
INSERT INTO `book_review` VALUES (3, 'lit-004', 2, '123', 5, '阿三大苏打', '2026-04-15 04:52:13', '2026-04-15 06:14:33');
INSERT INTO `book_review` VALUES (4, 'psy-001', 3, '蔡徐坤', 5, '11111', '2026-04-15 05:10:20', '2026-04-15 05:10:20');
INSERT INTO `book_review` VALUES (5, 'cs-002', 3, '蔡徐坤', 5, '11111', '2026-04-15 05:10:33', '2026-04-15 05:10:33');
INSERT INTO `book_review` VALUES (6, 'cs-005', 3, '蔡徐坤', 5, '11111', '2026-04-15 05:10:42', '2026-04-15 05:10:43');
INSERT INTO `book_review` VALUES (7, 'his-001', 2, '123', 5, '真的非常感谢', '2026-04-15 05:37:41', '2026-04-15 05:37:41');
INSERT INTO `book_review` VALUES (8, 'cs-001', 2, '123', 5, '1111', '2026-04-15 06:15:49', '2026-04-15 06:15:49');
INSERT INTO `book_review` VALUES (9, 'lit-003', 3, '蔡徐坤', 5, '111', '2026-04-15 07:01:11', '2026-04-15 07:01:11');
INSERT INTO `book_review` VALUES (10, 'his-002', 2, '123', 5, 'hao', '2026-04-15 09:33:56', '2026-04-15 09:33:56');
INSERT INTO `book_review` VALUES (11, 'psy-003', 2, '123', 5, '22', '2026-04-15 09:34:13', '2026-04-15 09:34:13');
INSERT INTO `book_review` VALUES (12, 'psy-001', 2, '123', 5, 'hao', '2026-04-15 09:34:33', '2026-04-15 09:34:33');
INSERT INTO `book_review` VALUES (13, 'psy-004', 2, '123', 5, NULL, '2026-04-15 09:34:52', '2026-04-15 09:34:52');
INSERT INTO `book_review` VALUES (14, 'lit-003', 7, '1234', 5, '111', '2026-04-15 09:55:18', '2026-04-15 09:55:18');
INSERT INTO `book_review` VALUES (15, 'his-001', 9, '张三', 5, '我爱历史', '2026-04-15 10:41:32', '2026-04-15 10:41:32');
INSERT INTO `book_review` VALUES (16, 'his-001', 7, '1234', 5, NULL, '2026-04-19 13:49:22', '2026-04-19 13:49:22');
INSERT INTO `book_review` VALUES (17, 'his-002', 7, '1234', 5, NULL, '2026-04-19 13:49:29', '2026-04-19 13:49:29');

-- ----------------------------
-- Table structure for booklist
-- ----------------------------
DROP TABLE IF EXISTS `booklist`;
CREATE TABLE `booklist`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `book_codes` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `book_count` int NOT NULL,
  `code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `cover_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `created_at` datetime(6) NOT NULL,
  `creator_id` bigint NOT NULL,
  `creator_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `description` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `follower_count` int NOT NULL,
  `is_public` bit(1) NOT NULL,
  `rating` double NOT NULL,
  `title` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `like_count` int NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `UK_bvvk7aa6oiqv164arlnmldmhs`(`code` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of booklist
-- ----------------------------
INSERT INTO `booklist` VALUES (5, 'his-002,his-003', 2, 'booklist-1776232856000', '/photos/default-cover.jpg', '2026-04-15 06:00:56.007716', 2, '123', '111211', 0, b'0', 0, '11', '2026-04-15 10:14:14.143178', 0);
INSERT INTO `booklist` VALUES (6, 'lit-003,lit-004,lit-005', 3, 'booklist-1776245747990', '/photos/default-cover.jpg', '2026-04-15 09:35:47.993409', 2, '123', '111', 1, b'1', 0, '11111111', '2026-04-19 13:47:52.075587', 1);
INSERT INTO `booklist` VALUES (7, 'his-004,cs-004,cs-005,cs-003', 4, 'booklist-1776267072582', '/photos/default-cover.jpg', '2026-04-15 15:31:12.588307', 7, '1234', '希望可以帮助你', 1, b'1', 0, '张三的宝藏书单', '2026-04-15 15:35:08.117286', 1);
INSERT INTO `booklist` VALUES (8, 'his-001,his-003,his-004,his-002,his-005,cs-001,cs-004', 7, 'booklist-1776267202952', '/photos/default-cover.jpg', '2026-04-15 15:33:22.953929', 7, '1234', '', 0, b'0', 0, '张三的秘密书单', '2026-04-15 15:33:24.574468', 0);
INSERT INTO `booklist` VALUES (9, 'lit-004,his-001,his-002,his-003,his-004,his-005,cs-001,cs-002', 8, 'booklist-1776661609476', '/photos/default-cover.jpg', '2026-04-20 05:06:49.487410', 7, '1234', '好书', 0, b'1', 0, '书单测试1', '2026-04-20 05:06:57.521610', 1);

-- ----------------------------
-- Table structure for booklist_book
-- ----------------------------
DROP TABLE IF EXISTS `booklist_book`;
CREATE TABLE `booklist_book`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `booklist_id` bigint NOT NULL,
  `book_id` bigint NOT NULL,
  `note` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `added_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_booklist_book`(`booklist_id` ASC, `book_id` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of booklist_book
-- ----------------------------

-- ----------------------------
-- Table structure for booklist_comment
-- ----------------------------
DROP TABLE IF EXISTS `booklist_comment`;
CREATE TABLE `booklist_comment`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `booklist_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `content` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `user_id` bigint NOT NULL,
  `username` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of booklist_comment
-- ----------------------------
INSERT INTO `booklist_comment` VALUES (4, 'booklist-1776232856000', '11', '2026-04-15 06:01:09.602295', 2, '123');
INSERT INTO `booklist_comment` VALUES (5, 'booklist-1776245747990', '很好的书单', '2026-04-15 15:35:38.262762', 7, '1234');
INSERT INTO `booklist_comment` VALUES (6, 'booklist-1776245747990', '评论666666666', '2026-04-15 15:36:17.570792', 7, '1234');
INSERT INTO `booklist_comment` VALUES (7, 'booklist-1776245747990', '11', '2026-04-19 13:47:58.815074', 7, '1234');
INSERT INTO `booklist_comment` VALUES (8, 'booklist-1776661609476', '评论123', '2026-04-20 05:08:38.137248', 7, '1234');

-- ----------------------------
-- Table structure for booklist_follow
-- ----------------------------
DROP TABLE IF EXISTS `booklist_follow`;
CREATE TABLE `booklist_follow`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `booklist_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `user_id` bigint NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_booklist_follow`(`booklist_code` ASC, `user_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of booklist_follow
-- ----------------------------
INSERT INTO `booklist_follow` VALUES (2, 'booklist-1776245747990', 7);
INSERT INTO `booklist_follow` VALUES (1, 'booklist-1776267072582', 7);

-- ----------------------------
-- Table structure for booklist_like
-- ----------------------------
DROP TABLE IF EXISTS `booklist_like`;
CREATE TABLE `booklist_like`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `booklist_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `user_id` bigint NOT NULL,
  `user_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_booklist_like`(`booklist_code` ASC, `user_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of booklist_like
-- ----------------------------
INSERT INTO `booklist_like` VALUES (1, 'booklist-1776267072582', 7, '1234');
INSERT INTO `booklist_like` VALUES (3, 'booklist-1776245747990', 7, '1234');
INSERT INTO `booklist_like` VALUES (4, 'booklist-1776661609476', 7, '1234');

-- ----------------------------
-- Table structure for captcha_session
-- ----------------------------
DROP TABLE IF EXISTS `captcha_session`;
CREATE TABLE `captcha_session`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `captcha_key` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `captcha_code` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `expired_at` datetime(3) NOT NULL,
  `used` tinyint NOT NULL DEFAULT 0,
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_captcha_session_key`(`captcha_key` ASC) USING BTREE,
  INDEX `idx_captcha_session_expired_at`(`expired_at` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of captcha_session
-- ----------------------------

-- ----------------------------
-- Table structure for conversation
-- ----------------------------
DROP TABLE IF EXISTS `conversation`;
CREATE TABLE `conversation`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `conversation_type` enum('direct') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'direct',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3),
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of conversation
-- ----------------------------

-- ----------------------------
-- Table structure for conversation_member
-- ----------------------------
DROP TABLE IF EXISTS `conversation_member`;
CREATE TABLE `conversation_member`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `conversation_id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `joined_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `last_read_message_id` bigint UNSIGNED NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_conversation_member_conv_user`(`conversation_id` ASC, `user_id` ASC) USING BTREE,
  INDEX `idx_conversation_member_user`(`user_id` ASC) USING BTREE,
  INDEX `fk_conversation_member_last_read_message`(`last_read_message_id` ASC) USING BTREE,
  CONSTRAINT `fk_conversation_member_conv` FOREIGN KEY (`conversation_id`) REFERENCES `conversation` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_conversation_member_last_read_message` FOREIGN KEY (`last_read_message_id`) REFERENCES `message` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_conversation_member_user` FOREIGN KEY (`user_id`) REFERENCES `user_account` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of conversation_member
-- ----------------------------

-- ----------------------------
-- Table structure for message
-- ----------------------------
DROP TABLE IF EXISTS `message`;
CREATE TABLE `message`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `conversation_id` bigint UNSIGNED NOT NULL,
  `sender_id` bigint UNSIGNED NOT NULL,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `message_type` enum('text','image') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'text',
  `sent_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `is_deleted` tinyint NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_message_conversation_sent`(`conversation_id` ASC, `sent_at` ASC) USING BTREE,
  INDEX `idx_message_sender`(`sender_id` ASC) USING BTREE,
  CONSTRAINT `fk_message_conversation` FOREIGN KEY (`conversation_id`) REFERENCES `conversation` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_message_sender` FOREIGN KEY (`sender_id`) REFERENCES `user_account` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of message
-- ----------------------------

-- ----------------------------
-- Table structure for private_message
-- ----------------------------
DROP TABLE IF EXISTS `private_message`;
CREATE TABLE `private_message`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `content` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `is_read` bit(1) NOT NULL,
  `receiver_id` bigint NOT NULL,
  `receiver_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `sender_id` bigint NOT NULL,
  `sender_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_pm_sender`(`sender_id` ASC) USING BTREE,
  INDEX `idx_pm_receiver`(`receiver_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 14 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of private_message
-- ----------------------------
INSERT INTO `private_message` VALUES (1, '??,????????', '2026-04-14 17:42:52.126090', b'0', 3, 'test', 4, 'admin');
INSERT INTO `private_message` VALUES (2, '111', '2026-04-15 04:35:05.201492', b'0', 4, 'admin', 2, '123');
INSERT INTO `private_message` VALUES (3, '111', '2026-04-15 04:47:27.312409', b'0', 4, 'admin', 3, '蔡徐坤');
INSERT INTO `private_message` VALUES (4, '1111', '2026-04-15 04:47:37.383467', b'0', 2, '123', 3, '蔡徐坤');
INSERT INTO `private_message` VALUES (5, '你好在吗', '2026-04-15 04:47:44.708720', b'0', 2, '123', 3, '蔡徐坤');
INSERT INTO `private_message` VALUES (6, '1111', '2026-04-15 04:48:03.380834', b'0', 3, '蔡徐坤', 2, '123');
INSERT INTO `private_message` VALUES (7, '1', '2026-04-15 09:44:46.581399', b'0', 3, '蔡徐坤', 4, 'admin');
INSERT INTO `private_message` VALUES (8, '我是蔡徐坤', '2026-04-15 09:47:13.738263', b'0', 2, '123', 3, '蔡徐坤');
INSERT INTO `private_message` VALUES (9, '我是张三', '2026-04-15 10:42:14.796842', b'0', 2, '123', 9, '张三');
INSERT INTO `private_message` VALUES (10, '收到', '2026-04-15 10:42:52.907023', b'0', 9, '张三', 2, '123');
INSERT INTO `private_message` VALUES (11, '你好', '2026-04-15 15:40:27.294069', b'0', 2, '123', 7, '1234');
INSERT INTO `private_message` VALUES (12, '你好我是123', '2026-04-17 05:11:46.234338', b'0', 3, '你好', 2, '123');
INSERT INTO `private_message` VALUES (13, '223232', '2026-04-17 05:11:51.706532', b'0', 3, '你好', 2, '123');

-- ----------------------------
-- Table structure for reading_activity
-- ----------------------------
DROP TABLE IF EXISTS `reading_activity`;
CREATE TABLE `reading_activity`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `title` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `cover_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `organizer_id` bigint UNSIGNED NOT NULL,
  `start_time` datetime(3) NOT NULL,
  `end_time` datetime(3) NOT NULL,
  `location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `max_participants` int NULL DEFAULT NULL,
  `participant_count` int NOT NULL DEFAULT 0,
  `status` enum('upcoming','ongoing','ended') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'upcoming',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3),
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_reading_activity_organizer`(`organizer_id` ASC) USING BTREE,
  INDEX `idx_reading_activity_status`(`status` ASC) USING BTREE,
  INDEX `idx_reading_activity_start_time`(`start_time` ASC) USING BTREE,
  CONSTRAINT `fk_reading_activity_organizer` FOREIGN KEY (`organizer_id`) REFERENCES `user_account` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of reading_activity
-- ----------------------------

-- ----------------------------
-- Table structure for user_account
-- ----------------------------
DROP TABLE IF EXISTS `user_account`;
CREATE TABLE `user_account`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `username` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `email` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `password_hash` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `avatar_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `title` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `bio` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `phone` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `status` int NOT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3),
  `role` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_user_account_username`(`username` ASC) USING BTREE,
  UNIQUE INDEX `uk_user_account_email`(`email` ASC) USING BTREE,
  INDEX `idx_user_account_created_at`(`created_at` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of user_account
-- ----------------------------
INSERT INTO `user_account` VALUES (1, 'apitestA_1', 'apitestA_1774965722961@example.com', '$2a$10$usBGWkK5XggHQ9k.CkKBfOukO9H3D1Ey5V15w1GvVEq65sUV9aRiW', '', '城市阅读者', '', '', 0, '2026-03-31 14:02:03.385', '2026-04-15 10:14:08.225', 'USER');
INSERT INTO `user_account` VALUES (2, '123', '123@qq.com', '$2a$10$usBGWkK5XggHQ9k.CkKBfOukO9H3D1Ey5V15w1GvVEq65sUV9aRiW', '', '城市阅读者', '', '', 1, '2026-03-31 15:25:30.486', '2026-04-17 13:06:31.949', 'USER');
INSERT INTO `user_account` VALUES (3, '你好', '1234@qq.com', '$2a$10$usBGWkK5XggHQ9k.CkKBfOukO9H3D1Ey5V15w1GvVEq65sUV9aRiW', '', '城市阅读者', '', '', 1, '2026-04-06 11:30:29.006', '2026-04-15 17:49:23.511', 'USER');
INSERT INTO `user_account` VALUES (4, 'admin', 'admin@shuyou.com', '$2a$10$FqzD1VvdoeMUeB7RhAU1FuC/RtiRepgFkBdhNu/dRERlvetEWNgbK', '', '系统管理员', 'ShuYou 管理后台管理员账号', '', 1, '2026-04-07 05:22:20.581', '2026-04-19 13:40:40.894', 'ADMIN');
INSERT INTO `user_account` VALUES (5, '13212653820', '123456@shuyou.com', '$2a$10$usBGWkK5XggHQ9k.CkKBfOukO9H3D1Ey5V15w1GvVEq65sUV9aRiW', '', '城市阅读者', '', '', 0, '2026-04-15 03:20:57.722', '2026-04-15 14:37:17.479', 'USER');
INSERT INTO `user_account` VALUES (6, '123456@qq.COM', '123456@qq.COM', '$2a$10$usBGWkK5XggHQ9k.CkKBfOukO9H3D1Ey5V15w1GvVEq65sUV9aRiW', '', '城市阅读者', '', '', 1, '2026-04-15 06:37:06.431', '2026-04-15 06:37:06.431', 'USER');
INSERT INTO `user_account` VALUES (7, '1234', '12322@qq.com', '$2a$10$usBGWkK5XggHQ9k.CkKBfOukO9H3D1Ey5V15w1GvVEq65sUV9aRiW', '', '城市阅读者', '', '', 1, '2026-04-15 09:55:00.690', '2026-04-15 18:03:27.398', 'USER');
INSERT INTO `user_account` VALUES (8, 'admin111', '123222@qq.com', '$2a$10$usBGWkK5XggHQ9k.CkKBfOukO9H3D1Ey5V15w1GvVEq65sUV9aRiW', '', '系统管理员', 'ShuYou 管理后台管理员账号', '', 1, '2026-04-15 09:55:00.690', '2026-04-15 19:01:17.591', 'ADMIN');
INSERT INTO `user_account` VALUES (9, '张三', '123@163.com', '$2a$10$bhfQgAAeB0.QS8uGo8JyAuQB5DeDxQ9FLLypbeJKp6XWfkO7wEI92', '', '城市阅读者', '', '', 1, '2026-04-15 10:39:51.974', '2026-04-15 10:39:51.974', 'USER');

-- ----------------------------
-- Table structure for user_follow
-- ----------------------------
DROP TABLE IF EXISTS `user_follow`;
CREATE TABLE `user_follow`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `follower_id` bigint UNSIGNED NOT NULL,
  `following_id` bigint UNSIGNED NOT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `follower_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `following_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_user_follow_pair`(`follower_id` ASC, `following_id` ASC) USING BTREE,
  UNIQUE INDEX `uk_user_follow`(`follower_id` ASC, `following_id` ASC) USING BTREE,
  INDEX `idx_user_follow_following`(`following_id` ASC) USING BTREE,
  CONSTRAINT `fk_user_follow_follower` FOREIGN KEY (`follower_id`) REFERENCES `user_account` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_user_follow_following` FOREIGN KEY (`following_id`) REFERENCES `user_account` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ck_user_follow_self` CHECK (`follower_id` <> `following_id`)
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of user_follow
-- ----------------------------
INSERT INTO `user_follow` VALUES (1, 4, 3, '2026-04-14 17:42:30.748', 'admin', 'test');

SET FOREIGN_KEY_CHECKS = 1;
