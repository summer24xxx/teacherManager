/*
 Navicat Premium Data Transfer

 Source Server         : localhost
 Source Server Type    : MySQL
 Source Server Version : 80030
 Source Host           : localhost:3306
 Source Schema         : manager

 Target Server Type    : MySQL
 Target Server Version : 80030
 File Encoding         : 65001

 Date: 25/12/2025 15:24:05
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for admin
-- ----------------------------
DROP TABLE IF EXISTS `admin`;
CREATE TABLE `admin`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `username` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '用户名',
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '密码',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '姓名',
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '头像',
  `role` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '角色标识',
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '电话',
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '邮箱',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '管理员' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of admin
-- ----------------------------
INSERT INTO `admin` VALUES (1, 'admin', 'admin', '管理员', 'http://localhost:9090/files/1719193737929-jij.jpg', 'ADMIN', '15188888888', '123@qq.com');

-- ----------------------------
-- Table structure for apply
-- ----------------------------
DROP TABLE IF EXISTS `apply`;
CREATE TABLE `apply`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `student_id` int NULL DEFAULT NULL,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `time` datetime NULL DEFAULT NULL,
  `day` int NULL DEFAULT NULL,
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `descr` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of apply
-- ----------------------------
INSERT INTO `apply` VALUES (4, 3, '事假\n', '2024-06-15 00:00:00', 1, '待审核', '');
INSERT INTO `apply` VALUES (6, 3, '病假', '2024-06-21 00:00:00', 2, '审核不通过', '三天两头病！回去上课！');
INSERT INTO `apply` VALUES (7, 3, '公事', '2024-06-20 00:00:00', 1, '待审核', NULL);
INSERT INTO `apply` VALUES (8, 3, '私事', '2024-06-20 00:00:00', 6, '审核通过', '情况属实，准许批假！');

-- ----------------------------
-- Table structure for attendance
-- ----------------------------
DROP TABLE IF EXISTS `attendance`;
CREATE TABLE `attendance`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `student_id` int NULL DEFAULT NULL,
  `course_id` int NULL DEFAULT NULL,
  `teacher_id` int NULL DEFAULT NULL,
  `time` datetime NULL DEFAULT NULL,
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of attendance
-- ----------------------------
INSERT INTO `attendance` VALUES (1, 3, 3, 1, '2024-06-14 00:00:00', '正常');
INSERT INTO `attendance` VALUES (2, 4, 1, 3, '2024-06-20 00:00:00', '正常');
INSERT INTO `attendance` VALUES (3, 4, 1, 3, '2024-06-14 00:00:00', '早退');
INSERT INTO `attendance` VALUES (4, 3, 1, 3, '2024-06-28 00:00:00', '缺勤');
INSERT INTO `attendance` VALUES (5, 4, 1, 3, '2024-06-03 00:00:00', '迟到');
INSERT INTO `attendance` VALUES (6, 4, 1, 3, '2024-06-28 00:00:00', '正常');
INSERT INTO `attendance` VALUES (7, 4, 1, 3, '2024-06-27 00:00:00', '正常');
INSERT INTO `attendance` VALUES (8, 4, 1, 3, '2024-06-08 00:00:00', '正常');
INSERT INTO `attendance` VALUES (9, 3, 1, 3, '2024-06-21 00:00:00', '正常');
INSERT INTO `attendance` VALUES (10, 4, 1, 3, '2024-06-17 00:00:00', '正常');
INSERT INTO `attendance` VALUES (11, 4, 1, 3, '2024-06-25 00:00:00', '正常');

-- ----------------------------
-- Table structure for choice
-- ----------------------------
DROP TABLE IF EXISTS `choice`;
CREATE TABLE `choice`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `teacher_id` int NULL DEFAULT NULL,
  `student_id` int NULL DEFAULT NULL,
  `course_id` int NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of choice
-- ----------------------------
INSERT INTO `choice` VALUES (3, 2, 3, 2);
INSERT INTO `choice` VALUES (4, 3, 3, 1);
INSERT INTO `choice` VALUES (5, 2, 4, 2);
INSERT INTO `choice` VALUES (6, 3, 4, 1);
INSERT INTO `choice` VALUES (7, 4, 4, 4);
INSERT INTO `choice` VALUES (8, 4, 3, 4);
INSERT INTO `choice` VALUES (9, 4, 3, 5);
INSERT INTO `choice` VALUES (10, 10, 3, 6);
INSERT INTO `choice` VALUES (11, 1, 3, 3);

-- ----------------------------
-- Table structure for classes
-- ----------------------------
DROP TABLE IF EXISTS `classes`;
CREATE TABLE `classes`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `teacher_id` int NULL DEFAULT NULL,
  `speciality_id` int NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of classes
-- ----------------------------
INSERT INTO `classes` VALUES (1, '软工5班', '软件工程', 1, 1);
INSERT INTO `classes` VALUES (2, '一年级一班', '欢迎来到一年级的学习之旅', 1, 1);
INSERT INTO `classes` VALUES (3, '一年级二班', '让我们一起探索知识的海洋', 2, 1);
INSERT INTO `classes` VALUES (4, '二年级一班', '开启智慧之门，迈向新高度', 3, 2);
INSERT INTO `classes` VALUES (5, '二年级二班', '携手共进，成就未来', 4, 2);
INSERT INTO `classes` VALUES (6, '三年级一班', '攀登知识巅峰，追求卓越', 5, 3);
INSERT INTO `classes` VALUES (7, '三年级二班', '创新思维，启迪智慧', 6, 3);
INSERT INTO `classes` VALUES (8, '四年级一班', '厚积薄发，学海无涯', 7, 4);
INSERT INTO `classes` VALUES (9, '四年级二班', '勤勉致知，实践出真知', 8, 4);
INSERT INTO `classes` VALUES (10, '五年级一班', '梦想启航，勇攀高峰', 9, 5);
INSERT INTO `classes` VALUES (11, '五年级二班', '团结协作，共创辉煌', 10, 5);

-- ----------------------------
-- Table structure for college
-- ----------------------------
DROP TABLE IF EXISTS `college`;
CREATE TABLE `college`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of college
-- ----------------------------
INSERT INTO `college` VALUES (1, '数信学院', '数据科学与信息工程');
INSERT INTO `college` VALUES (2, '生命科学学院', '研究生物多样性及生命科学前沿，促进可持续发展');
INSERT INTO `college` VALUES (3, '理学院', '涵盖数学、物理等多个基础科学领域，强调科研与教学并重');
INSERT INTO `college` VALUES (4, '艺术设计学院', '融合传统与现代艺术设计理念，培养创新设计人才');
INSERT INTO `college` VALUES (5, '外国语学院', '提供多语种教学，强化国际交流能力');
INSERT INTO `college` VALUES (6, '经济管理学院', '专注于经济学与企业管理教育');

-- ----------------------------
-- Table structure for comment
-- ----------------------------
DROP TABLE IF EXISTS `comment`;
CREATE TABLE `comment`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `time` datetime NULL DEFAULT NULL,
  `teacher` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `student` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of comment
-- ----------------------------
INSERT INTO `comment` VALUES (1, 'unity', '666', '2024-06-14 11:42:23', '吴吾', '徐');
INSERT INTO `comment` VALUES (2, 'python', '好学，爱学。', '2024-06-25 09:57:14', '张伟', '徐');
INSERT INTO `comment` VALUES (3, 'web', '课堂幽默', '2024-06-25 09:58:04', '韩信', '徐');

-- ----------------------------
-- Table structure for course
-- ----------------------------
DROP TABLE IF EXISTS `course`;
CREATE TABLE `course`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `teacher_id` int NULL DEFAULT NULL,
  `score` decimal(3, 1) NULL DEFAULT NULL,
  `num` int NULL DEFAULT NULL,
  `room` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `week` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `segment` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of course
-- ----------------------------
INSERT INTO `course` VALUES (1, 'java', '必修', 3, 10.0, 50, 'A223', '星期一', '第一大节（08:00 ~ 09:30）', '已结课');
INSERT INTO `course` VALUES (2, 'web', '选修', 2, 9.0, 51, 'A224', '星期二', '第二大节（09:40 ~ 12:00）', '已结课');
INSERT INTO `course` VALUES (3, 'unity', '选修', 1, 8.0, 49, 'A225', '星期三', '第三大节（14:00 ~ 15:30）', '未开课');
INSERT INTO `course` VALUES (4, 'python', '必修', 4, 99.0, 99, 'A256', '星期四', '第四大节（15:40 ~ 17:00）', '已结课');
INSERT INTO `course` VALUES (5, 'c', '必修', 4, 80.0, 50, 'A433', '星期五', '第一大节（08:00 ~ 09:30）', '已开课');
INSERT INTO `course` VALUES (6, 'redis', '必修', 10, 78.0, 80, 'C223', '星期五', '第二大节（09:40 ~ 12:00）', '未开课');
INSERT INTO `course` VALUES (7, 'cloud', '必修', 2, 10.0, 99, 'B222', '星期五', '第五大节（18:00 ~ 20:00）', '未开课');

-- ----------------------------
-- Table structure for examplan
-- ----------------------------
DROP TABLE IF EXISTS `examplan`;
CREATE TABLE `examplan`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `time` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of examplan
-- ----------------------------
INSERT INTO `examplan` VALUES (1, '期末考试', '马原', '2024-06-14 11:10:54');

-- ----------------------------
-- Table structure for homework
-- ----------------------------
DROP TABLE IF EXISTS `homework`;
CREATE TABLE `homework`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `student_id` int NULL DEFAULT NULL,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `course_id` int NULL DEFAULT NULL,
  `teacher_id` int NULL DEFAULT NULL,
  `file` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `score` decimal(3, 1) NULL DEFAULT NULL,
  `descr` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of homework
-- ----------------------------

-- ----------------------------
-- Table structure for notice
-- ----------------------------
DROP TABLE IF EXISTS `notice`;
CREATE TABLE `notice`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '标题',
  `content` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '内容',
  `time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '创建时间',
  `user` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '创建人',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '公告信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of notice
-- ----------------------------
INSERT INTO `notice` VALUES (4, '期末考试通知', '考试时间为十六周', '2024-06-14', 'admin');
INSERT INTO `notice` VALUES (5, '放假通知', '不放假！你这个年纪你想放假？！\n', '2024-06-14', 'admin');

-- ----------------------------
-- Table structure for roomplan
-- ----------------------------
DROP TABLE IF EXISTS `roomplan`;
CREATE TABLE `roomplan`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `content` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `num` int NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of roomplan
-- ----------------------------
INSERT INTO `roomplan` VALUES (1, 'A221', '马原考试用', '占用', 100);
INSERT INTO `roomplan` VALUES (2, 'A222', '无', '空闲', 100);

-- ----------------------------
-- Table structure for score
-- ----------------------------
DROP TABLE IF EXISTS `score`;
CREATE TABLE `score`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `student_id` int NULL DEFAULT NULL,
  `course_id` int NULL DEFAULT NULL,
  `teacher_id` int NULL DEFAULT NULL,
  `ordinary_score` decimal(5, 2) NULL DEFAULT NULL,
  `exam_score` decimal(5, 2) NULL DEFAULT NULL,
  `score` decimal(5, 2) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of score
-- ----------------------------
INSERT INTO `score` VALUES (1, 3, 3, 1, 99.00, 99.00, 99.00);
INSERT INTO `score` VALUES (2, 4, 1, 3, 80.00, 80.00, 80.00);
INSERT INTO `score` VALUES (3, 3, 1, 3, 89.00, 90.00, 89.70);
INSERT INTO `score` VALUES (4, 2, 2, 2, 59.00, 59.00, 59.00);
INSERT INTO `score` VALUES (5, 6, 6, 6, 60.00, 60.00, 60.00);
INSERT INTO `score` VALUES (6, 5, 6, 3, 66.00, 66.00, 66.00);
INSERT INTO `score` VALUES (7, 5, 3, 5, 63.00, 63.00, 63.00);
INSERT INTO `score` VALUES (8, 1, 1, 1, 63.00, 65.00, 65.00);
INSERT INTO `score` VALUES (9, 2, 3, 3, 80.00, 80.00, 80.00);
INSERT INTO `score` VALUES (10, 2, 4, 1, 40.00, 40.00, 40.00);

-- ----------------------------
-- Table structure for speciality
-- ----------------------------
DROP TABLE IF EXISTS `speciality`;
CREATE TABLE `speciality`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `content` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `college_id` int NULL DEFAULT NULL,
  `score` decimal(5, 2) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of speciality
-- ----------------------------
INSERT INTO `speciality` VALUES (1, '软工', '软件工程', 1, 10.00);
INSERT INTO `speciality` VALUES (2, '分子生物学', '微观世界的生命奥秘', 2, 665.00);
INSERT INTO `speciality` VALUES (3, '环境艺术设计', '环境规划与空间创意', 4, 685.00);
INSERT INTO `speciality` VALUES (4, '国际商务', '全球化商业策略与管理', 6, 675.00);
INSERT INTO `speciality` VALUES (5, '数据科学', '数据分析与机器学习', 1, 690.00);
INSERT INTO `speciality` VALUES (6, '生物技术', '研究基因工程与生物制药', 2, 640.00);
INSERT INTO `speciality` VALUES (7, '应用物理学', '深入学习物理理论与实验技能', 3, 670.00);
INSERT INTO `speciality` VALUES (8, '视觉传达设计', '探索创意设计与多媒体应用', 2, 660.00);
INSERT INTO `speciality` VALUES (9, '英语语言文学', '培养高级翻译与跨文化交流能力', 5, 630.00);
INSERT INTO `speciality` VALUES (10, '金融学', '聚焦金融市场分析与管理', 6, 650.00);
INSERT INTO `speciality` VALUES (11, '计算机科学与技术', '掌握软件开发与算法设计', 1, 680.00);

-- ----------------------------
-- Table structure for student
-- ----------------------------
DROP TABLE IF EXISTS `student`;
CREATE TABLE `student`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `role` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `college_id` int NULL DEFAULT NULL,
  `speciality_id` int NULL DEFAULT NULL,
  `class_id` int NULL DEFAULT NULL,
  `score` decimal(5, 2) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of student
-- ----------------------------
INSERT INTO `student` VALUES (1, 'guan', '123', '关管', 'http://localhost:9090/files/1718334512274-avat.png', 'STUDENT', 6, 7, 1, 67.00);
INSERT INTO `student` VALUES (2, 'chong', '123', '赫崇', 'http://localhost:9090/files/1718334538506-QQ图片20221124193327.jpg', 'STUDENT', 1, 1, 1, 76.00);
INSERT INTO `student` VALUES (3, 'summer', '111111', '徐', 'http://localhost:9090/files/1718334996315-000.png', 'STUDENT', 4, 9, 8, 88.00);
INSERT INTO `student` VALUES (4, 'lihua', 'securePwd1', '李华', 'http://localhost:9090/files/1718369955120-凡人修仙.png', 'STUDENT', 5, 6, 11, 79.00);
INSERT INTO `student` VALUES (5, 'wangming', 'safePass2', '王明', '/images/avatar02.jpg', 'STUDENT', 6, 8, 2, 87.00);
INSERT INTO `student` VALUES (6, 'zhaolei', 'pwd3Secure', '赵雷', '/images/avatar03.jpg', 'STUDENT', 1, 1, 1, 90.00);
INSERT INTO `student` VALUES (7, 'qiandian', 'password4', '钱电', '/images/avatar04.jpg', 'STUDENT', 2, 6, 11, 88.00);
INSERT INTO `student` VALUES (8, 'sunfeng', 'pwdFive', '孙风', '/images/avatar05.jpg', 'STUDENT', 2, 2, 6, 91.00);
INSERT INTO `student` VALUES (9, 'liyun', 'secureP@ss6', '李云', '/images/avatar06.jpg', 'STUDENT', 4, 3, 2, 85.00);
INSERT INTO `student` VALUES (10, 'zhoumei', '7SecurePwd', '周梅', '/images/avatar07.jpg', 'STUDENT', 6, 4, 5, 93.00);
INSERT INTO `student` VALUES (11, 'wulan', 'pwd8Secure', '吴兰', '/images/avatar08.jpg', 'STUDENT', 4, 8, 402, 89.00);
INSERT INTO `student` VALUES (12, 'zhenzhu', 'SecurePwd9', '郑竹', '/images/avatar09.jpg', 'STUDENT', 5, 9, 501, 90.00);

-- ----------------------------
-- Table structure for teacher
-- ----------------------------
DROP TABLE IF EXISTS `teacher`;
CREATE TABLE `teacher`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `role` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of teacher
-- ----------------------------
INSERT INTO `teacher` VALUES (1, 'zhaoyun', '123', '赵云', '15186197950', '15186197950@sina.com', 'http://localhost:9090/files/1718334565882-ins03.jpg', 'TEACHER', '教师');
INSERT INTO `teacher` VALUES (2, 'hanxin', '123', '韩信', '15186197951', '15186197951@sina.com', 'http://localhost:9090/files/1718335126493-64550.jpg', 'TEACHER', '教授');
INSERT INTO `teacher` VALUES (3, 'yase', '123', '亚瑟', '15186197952', '15186197952@sina.com', 'http://localhost:9090/files/1718336124641-OIP-C.jpg', 'TEACHER', '博士');
INSERT INTO `teacher` VALUES (4, 'zhangwei', '123', '张伟', '13800001111', 'zhangwei@example.com', 'http://localhost:9090/files/1719281960908-凡人修仙.png', 'TEACHER', '副教授');
INSERT INTO `teacher` VALUES (5, 'lina', '123', '李娜', '13900002222', 'lina@example.com', '[Avatar_URL]', 'TEACHER', '教授');
INSERT INTO `teacher` VALUES (6, 'wangqiang', '123', '王强', '13700003333', 'wangqiang@example.com', '[Avatar_URL]', 'TEACHER', '讲师');
INSERT INTO `teacher` VALUES (7, 'zhaoming', '123', '赵敏', '13600004444', 'zhaomin@example.com', '[Avatar_URL]', 'TEACHER', '副研究员');
INSERT INTO `teacher` VALUES (8, 'liyang', '123', '刘洋', '13500005555', 'liuyang@example.com', '[Avatar_URL]', 'TEACHER', '系主任');
INSERT INTO `teacher` VALUES (9, 'chenxiao', '123', '陈晓', '13400006666', 'chenxiao@example.com', '[Avatar_URL]', 'TEACHER', '访问学者');
INSERT INTO `teacher` VALUES (10, 'sunli', '123', '孙丽', '13300007777', 'sunli@example.com', '[Avatar_URL]', 'TEACHER', '研究员');
INSERT INTO `teacher` VALUES (11, 'zhoujie', '123', '周杰', '13200008888', 'zhoujie@example.com', '[Avatar_URL]', 'TEACHER', '兼职教授');

SET FOREIGN_KEY_CHECKS = 1;
