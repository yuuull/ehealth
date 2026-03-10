-- MySQL dump 10.13  Distrib 8.0.26, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: ehealth
-- ------------------------------------------------------
-- Server version	8.0.26

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `gen_table`
--

DROP TABLE IF EXISTS `gen_table`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gen_table`
(
    `table_id`          bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
    `table_name`        varchar(200)  DEFAULT '' COMMENT '表名称',
    `table_comment`     varchar(500)  DEFAULT '' COMMENT '表描述',
    `sub_table_name`    varchar(64)   DEFAULT NULL COMMENT '关联子表的表名',
    `sub_table_fk_name` varchar(64)   DEFAULT NULL COMMENT '子表关联的外键名',
    `class_name`        varchar(100)  DEFAULT '' COMMENT '实体类名称',
    `tpl_category`      varchar(200)  DEFAULT 'crud' COMMENT '使用的模板（crud单表操作 tree树表操作）',
    `tpl_web_type`      varchar(30)   DEFAULT '' COMMENT '前端模板类型（element-ui模版 element-plus模版）',
    `package_name`      varchar(100)  DEFAULT NULL COMMENT '生成包路径',
    `module_name`       varchar(30)   DEFAULT NULL COMMENT '生成模块名',
    `business_name`     varchar(30)   DEFAULT NULL COMMENT '生成业务名',
    `function_name`     varchar(50)   DEFAULT NULL COMMENT '生成功能名',
    `function_author`   varchar(50)   DEFAULT NULL COMMENT '生成功能作者',
    `gen_type`          char(1)       DEFAULT '0' COMMENT '生成代码方式（0zip压缩包 1自定义路径）',
    `gen_path`          varchar(200)  DEFAULT '/' COMMENT '生成路径（不填默认项目路径）',
    `options`           varchar(1000) DEFAULT NULL COMMENT '其它生成选项',
    `create_by`         varchar(64)   DEFAULT '' COMMENT '创建者',
    `create_time`       datetime      DEFAULT NULL COMMENT '创建时间',
    `update_by`         varchar(64)   DEFAULT '' COMMENT '更新者',
    `update_time`       datetime      DEFAULT NULL COMMENT '更新时间',
    `remark`            varchar(500)  DEFAULT NULL COMMENT '备注',
    PRIMARY KEY (`table_id`)
) ENGINE=InnoDB AUTO_INCREMENT=46 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='代码生成业务表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gen_table`
--

LOCK
TABLES `gen_table` WRITE;
/*!40000 ALTER TABLE `gen_table` DISABLE KEYS */;
INSERT INTO `gen_table`
VALUES (8, 't_volunteer_work', '志愿者工作量表（多对多，含内容+难易）', NULL, NULL, 'VolunteerWork', 'crud', 'element-ui',
        'com.ehealth.intervention.record.work', 'work', 'work', '志愿工量', 'zxy', '0', '/', '{\"parentMenuId\":2013}',
        'admin', '2025-11-30 16:40:28', '', '2025-12-03 16:08:23', NULL),
       (9, 't_volunteer', '志愿者基本信息', NULL, NULL, 'Volunteer', 'crud', 'element-ui',
        'com.ehealth.base.olderinfo.volunteer', 'volunteer', 'volunteer', '志愿信息', 'zxy', '0', '/',
        '{\"parentMenuId\":2015}', 'admin', '2025-11-30 16:40:32', '', '2025-12-03 19:48:01', NULL),
       (10, 't_volunteer_user', '志愿者与被调查用户多对多关系表', NULL, NULL, 'VolunteerUser', 'crud', 'element-ui',
        'com.ehealth.collect.volunteerUser', 'volunteerUser', 'volunteerUser', '志愿关联', 'zxy', '0', '/',
        '{\"parentMenuId\":2009}', 'admin', '2025-11-30 16:40:40', '', '2025-12-02 22:54:15', NULL),
       (11, 't_user_answer', '用户答题记录表（BIGINT保留）', NULL, NULL, 'UserAnswer', 'crud', 'element-ui',
        'com.ehealth.collect.answer', 'answer', 'answer', '答题记录', 'zxy', '0', '/', '{\"parentMenuId\":2009}',
        'admin', '2025-11-30 16:40:45', '', '2025-12-02 23:05:05', NULL),
       (13, 't_simple_user', '极简用户表（志愿者 + 非被调查者）', NULL, NULL, 'SimpleUser', 'crud', 'element-ui',
        'com.ehealth.base.simpleUser', 'simpleUser', 'simpleUser', '极简用户', 'zxy', '0', '/',
        '{\"parentMenuId\":2006}', 'admin', '2025-11-30 16:40:50', '', '2025-12-03 16:23:52', NULL),
       (14, 't_scale_result', '量表加权得分结果表（BIGINT保留）', NULL, NULL, 'ScaleResult', 'crud', 'element-ui',
        'com.ehealth.analysis.scaleResult', 'scaleResult', 'scaleResult', '加权得分', 'zxy', '0', '/',
        '{\"parentMenuId\":2010}', 'admin', '2025-11-30 16:40:52', '', '2025-12-02 23:00:11', NULL),
       (15, 't_survey_health_related', '健康相关社会信息表（保险、居住地）', NULL, NULL, 'SurveyHealthRelated', 'crud',
        'element-ui', 'com.ehealth.base.olderinfo.healthRelated', 'healthRelated', 'healthRelated', '健康相关', 'zxy',
        '0', '/', '{\"parentMenuId\":2015}', 'admin', '2025-11-30 16:40:56', '', '2025-12-03 19:33:05', NULL),
       (16, 't_section', '板块表（支持嵌套，问卷/量表共用）', NULL, NULL, 'Section', 'crud', 'element-ui',
        'com.ehealth.scaleManagement.section', 'section', 'section', '板块管理', 'zxy', '0', '/',
        '{\"parentMenuId\":2007}', 'admin', '2025-11-30 16:40:59', '', '2025-12-02 23:01:43', NULL),
       (20, 't_survey_user', '被调查用户基本信息表（含新增属性）', NULL, NULL, 'SurveyUser', 'crud', 'element-ui',
        'com.ehealth.base.olderinfo.surveyUser', 'surveyUser', 'surveyUser', '基本信息', 'zxy', '0', '/',
        '{\"parentMenuId\":2015}', 'admin', '2025-11-30 16:45:29', '', '2025-12-03 16:32:15', NULL),
       (23, 't_survey_social_relationship', '社会关系信息表（父母情况）', NULL, NULL, 'SurveySocialRelationship', 'crud',
        'element-ui', 'com.ehealth.base.olderinfo.socialRelationship', 'socialRelationship', 'socialRelationship',
        '社会信息', 'zxy', '0', '/', '{\"parentMenuId\":2015}', 'admin', '2025-11-30 16:45:41', '',
        '2025-12-03 16:39:24', NULL),
       (25, 't_intervention_strategy', '干预策略表', NULL, NULL, 'InterventionStrategy', 'crud', 'element-ui',
        'com.ehealth.intervention.plan.strategy', 'strategy', 'strategy', '干预策略', 'zxy', '0', '/',
        '{\"parentMenuId\":2012}', 'admin', '2025-11-30 16:45:52', '', '2025-12-03 16:01:31', NULL),
       (26, 't_option_score', '量表选项得分映射表', NULL, NULL, 'OptionScore', 'crud', 'element-ui',
        'com.ehealth.scaleManagement.score', 'score', 'score', '得分管理', 'zxy', '0', '/', '{\"parentMenuId\":2007}',
        'admin', '2025-11-30 16:45:52', '', '2025-12-02 22:48:48', NULL),
       (27, 't_prescription_category', '处方类别表', NULL, NULL, 'PrescriptionCategory', 'crud', 'element-ui',
        'com.ehealth.intervention.prescription.category', 'category', 'category', '处方类别', 'zxy', '0', '/',
        '{\"parentMenuId\":2014}', 'admin', '2025-11-30 16:45:52', '', '2025-12-03 16:11:54', NULL),
       (28, 't_prescription_item', '处方内容表', NULL, NULL, 'PrescriptionItem', 'crud', 'element-ui',
        'com.ehealth.intervention.prescription.item', 'item', 'item', '处方内容', 'zxy', '0', '/',
        '{\"parentMenuId\":2014}', 'admin', '2025-11-30 16:45:52', '', '2025-12-03 16:14:33', NULL),
       (29, 't_question', '题目表', NULL, NULL, 'Question', 'crud', 'element-ui',
        'com.ehealth.scaleManagement.question', 'question', 'question', '题目管理', 'zxy', '0', '/',
        '{\"parentMenuId\":2007}', 'admin', '2025-11-30 16:45:52', '', '2025-12-02 22:28:41', NULL),
       (30, 't_questionnaire', '调查问卷头表（INT主键）', NULL, NULL, 'Questionnaire', 'crud', 'element-ui',
        'com.ehealth.questionnaire.questionnaire', 'questionnaire', 'questionnaire', '问头管理', 'zxy', '0', '/',
        '{\"parentMenuId\":2011}', 'admin', '2025-11-30 16:45:52', '', '2025-12-02 23:03:48', NULL),
       (31, 't_expert', '专家基本信息', NULL, NULL, 'Expert', 'crud', 'element-ui', 'com.ehealth.base.olderinfo.expert',
        'expert', 'expert', '专家信息', 'zxy', '0', '/', '{\"parentMenuId\":2015}', 'admin', '2025-11-30 16:45:56', '',
        '2025-12-03 19:48:17', NULL),
       (32, 't_guidance_material', '指导资料表', NULL, NULL, 'GuidanceMaterial', 'crud', 'element-ui',
        'com.ehealth.intervention.plan.material', 'material', 'material', '指导资料', 'zxy', '0', '/',
        '{\"parentMenuId\":2012}', 'admin', '2025-11-30 16:45:56', '', '2025-12-03 16:03:15', NULL),
       (33, 't_intervention_mode', '干预模式表', NULL, NULL, 'InterventionMode', 'crud', 'element-ui',
        'com.ehealth.intervention.plan.mode', 'mode', 'mode', '干预模式', 'zxy', '0', '/', '{\"parentMenuId\":2012}',
        'admin', '2025-11-30 16:45:56', '', '2025-12-03 20:48:03', NULL),
       (34, 't_scale', '量表头表（INT主键）', NULL, NULL, 'Scale', 'crud', 'element-ui',
        'com.ehealth.scaleManagement.scale', 'scale', 'scale', '量头管理', 'zxy', '0', '/', '{}', 'admin',
        '2025-11-30 16:45:56', '', '2025-12-01 20:34:51', NULL),
       (35, 't_admin_division', '全国行政区划表（含身份证编码）', NULL, NULL, 'AdminDivision', 'crud', 'element-ui',
        'com.ehealth.base.division', 'division', 'division', '行政区划', 'mqy', '0', '/', '{\"parentMenuId\":2006}',
        'admin', '2025-11-30 16:46:00', '', '2025-12-03 16:21:58', NULL),
       (36, 't_elevation', '全国四省海拔高度数据表', NULL, NULL, 'Elevation', 'crud', 'element-ui',
        'com.ehealth.base.elevation', 'elevation', 'elevation', '四省海拔', 'mqy', '0', '/', '{\"parentMenuId\":2006}',
        'admin', '2025-11-30 16:46:01', '', '2025-12-03 16:19:59', NULL),
       (37, 't_expert_guidance', '专家指导记录表（BIGINT保留）', NULL, NULL, 'ExpertGuidance', 'crud', 'element-ui',
        'com.ehealth.intervention.record.guidance', 'guidance', 'guidance', '指导记录', 'zxy', '0', '/',
        '{\"parentMenuId\":2013}', 'admin', '2025-11-30 16:46:01', '', '2025-12-03 16:10:13', NULL),
       (38, 't_family_relation', '家属与被调查用户关系表（含同住+备注）', NULL, NULL, 'FamilyRelation', 'crud',
        'element-ui', 'com.ehealth.base.olderinfo.familyRelation', 'familyRelation', 'familyRelation', '亲属关系',
        'zxy', '0', '/', '{\"parentMenuId\":2015}', 'admin', '2025-11-30 16:46:01', '', '2025-12-03 21:29:55', NULL),
       (43, 't_survey_lifestyle', '用户生活习惯信息表', NULL, NULL, 'SurveyLifestyle', 'crud', 'element-ui',
        'com.ehealth.base.olderinfo.lifestyle', 'lifestyle', 'lifestyle', '生活习惯', 'zxy', '0', '/',
        '{\"parentMenuId\":2015}', 'admin', '2025-11-30 16:52:26', '', '2025-12-03 19:53:32', NULL),
       (44, 't_survey_medical_history', '用户病史信息表', NULL, NULL, 'SurveyMedicalHistory', 'crud', 'element-ui',
        'com.ehealth.base.olderinfo.medicalHistory', 'medicalHistory', 'medicalHistory', '病史信息', 'zxy', '0', '/',
        '{\"parentMenuId\":2015}', 'admin', '2025-11-30 16:52:29', '', '2025-12-03 19:41:38', NULL),
       (45, 't_survey_body_measurement', '用户身高体重及BMI信息表', NULL, NULL, 'SurveyBodyMeasurement', 'crud',
        'element-ui', 'com.ehealth.base.olderinfo.measurement', 'measurement', 'measurement', '身体状态', 'zxy', '0',
        '/', '{\"parentMenuId\":2015}', 'admin', '2025-12-03 18:15:09', '', '2025-12-03 18:16:39', NULL);
/*!40000 ALTER TABLE `gen_table` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `gen_table_column`
--

DROP TABLE IF EXISTS `gen_table_column`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gen_table_column`
(
    `column_id`      bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
    `table_id`       bigint       DEFAULT NULL COMMENT '归属表编号',
    `column_name`    varchar(200) DEFAULT NULL COMMENT '列名称',
    `column_comment` varchar(500) DEFAULT NULL COMMENT '列描述',
    `column_type`    varchar(500) DEFAULT NULL,
    `java_type`      varchar(500) DEFAULT NULL COMMENT 'JAVA类型',
    `java_field`     varchar(200) DEFAULT NULL COMMENT 'JAVA字段名',
    `is_pk`          char(1)      DEFAULT NULL COMMENT '是否主键（1是）',
    `is_increment`   char(1)      DEFAULT NULL COMMENT '是否自增（1是）',
    `is_required`    char(1)      DEFAULT NULL COMMENT '是否必填（1是）',
    `is_insert`      char(1)      DEFAULT NULL COMMENT '是否为插入字段（1是）',
    `is_edit`        char(1)      DEFAULT NULL COMMENT '是否编辑字段（1是）',
    `is_list`        char(1)      DEFAULT NULL COMMENT '是否列表字段（1是）',
    `is_query`       char(1)      DEFAULT NULL COMMENT '是否查询字段（1是）',
    `query_type`     varchar(200) DEFAULT 'EQ' COMMENT '查询方式（等于、不等于、大于、小于、范围）',
    `html_type`      varchar(200) DEFAULT NULL COMMENT '显示类型（文本框、文本域、下拉框、复选框、单选框、日期控件）',
    `dict_type`      varchar(200) DEFAULT '' COMMENT '字典类型',
    `sort`           int          DEFAULT NULL COMMENT '排序',
    `create_by`      varchar(64)  DEFAULT '' COMMENT '创建者',
    `create_time`    datetime     DEFAULT NULL COMMENT '创建时间',
    `update_by`      varchar(64)  DEFAULT '' COMMENT '更新者',
    `update_time`    datetime     DEFAULT NULL COMMENT '更新时间',
    PRIMARY KEY (`column_id`)
) ENGINE=InnoDB AUTO_INCREMENT=487 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='代码生成业务表字段';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gen_table_column`
--

LOCK
TABLES `gen_table_column` WRITE;
/*!40000 ALTER TABLE `gen_table_column` DISABLE KEYS */;
INSERT INTO `gen_table_column`
VALUES (67, 8, 'id', '工作量记录ID', 'int', 'Long', 'id', '1', '1', '0', '0', NULL, '1', '0', 'EQ', 'input', '', 1,
        'admin', '2025-11-30 16:40:28', '', '2025-12-03 16:08:23'),
       (68, 8, 'volunteer_id', '志愿者ID（来自t_simple_user，角色=volunteer）', 'int', 'Long', 'volunteerId', '0', '0',
        '1', '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2025-11-30 16:40:28', '', '2025-12-03 16:08:23'),
       (69, 8, 'session_id', '服务会话ID（对应一次服务）', 'char(32)', 'String', 'sessionId', '0', '0', '1', '1', '1',
        '1', '1', 'EQ', 'input', '', 3, 'admin', '2025-11-30 16:40:28', '', '2025-12-03 16:08:23'),
       (70, 8, 'served_count', '服务人次（被调查用户数）', 'int', 'Long', 'servedCount', '0', '0', '0', '1', '1', '1',
        '0', 'EQ', 'input', '', 4, 'admin', '2025-11-30 16:40:28', '', '2025-12-03 16:08:23'),
       (71, 8, 'work_content', '服务内容文字描述', 'text', 'String', 'workContent', '0', '0', '0', '1', '1', '1', '1',
        'EQ', 'editor', '', 5, 'admin', '2025-11-30 16:40:28', '', '2025-12-03 16:08:23'),
       (72, 8, 'difficulty_level', '难易程度：easy简单/medium中等/hard困难', 'enum(\'easy\',\'medium\',\'hard\')',
        'String', 'difficultyLevel', '0', '0', '0', '1', '1', '1', '0', 'EQ', 'select', 'difficulty_level', 6, 'admin',
        '2025-11-30 16:40:28', '', '2025-12-03 16:08:23'),
       (73, 8, 'work_minutes', '服务时长（分钟）', 'int', 'Long', 'workMinutes', '0', '0', '0', '1', '1', '1', '0', 'EQ',
        'input', '', 7, 'admin', '2025-11-30 16:40:28', '', '2025-12-03 16:08:23'),
       (74, 8, 'created_at', '记录创建时间', 'datetime', 'Date', 'createdAt', '0', '0', '0', '0', '0', '1', '0', 'EQ',
        'datetime', '', 8, 'admin', '2025-11-30 16:40:28', '', '2025-12-03 16:08:23'),
       (75, 9, 'id', 'ID', 'bigint', 'Long', 'id', '1', '1', '0', '0', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin',
        '2025-11-30 16:40:32', '', '2025-12-03 19:48:01'),
       (76, 9, 'name', '姓名', 'varchar(50)', 'String', 'name', '0', '0', '1', '1', '1', '1', '1', 'LIKE', 'input', '',
        2, 'admin', '2025-11-30 16:40:32', '', '2025-12-03 19:48:01'),
       (77, 9, 'gender', '性别（M男 F女 O其他）', 'enum(\'M\',\'F\',\'O\')', 'String', 'gender', '0', '0', '1', '1', '1',
        '1', '0', 'EQ', 'select', 'gender', 3, 'admin', '2025-11-30 16:40:32', '', '2025-12-03 19:48:01'),
       (78, 9, 'id_card', '身份证号', 'varchar(18)', 'String', 'idCard', '0', '0', '1', '1', '1', '1', '1', 'EQ',
        'input', '', 4, 'admin', '2025-11-30 16:40:32', '', '2025-12-03 19:48:01'),
       (79, 9, 'phone', '手机号', 'varchar(20)', 'String', 'phone', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input',
        '', 5, 'admin', '2025-11-30 16:40:32', '', '2025-12-03 19:48:01'),
       (80, 9, 'emergency_contact_phone', '紧急联系人电话', 'varchar(20)', 'String', 'emergencyContactPhone', '0', '0',
        '1', '1', '1', '1', '0', 'EQ', 'input', '', 6, 'admin', '2025-11-30 16:40:32', '', '2025-12-03 19:48:01'),
       (81, 9, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '0', NULL, '1', NULL, 'EQ',
        'datetime', '', 7, 'admin', '2025-11-30 16:40:32', '', '2025-12-03 19:48:01'),
       (82, 10, 'id', '关系记录主键', 'int', 'Long', 'id', '1', '1', '0', '0', NULL, NULL, NULL, 'EQ', 'input', '', 1,
        'admin', '2025-11-30 16:40:40', '', '2025-12-02 22:54:15'),
       (83, 10, 'volunteer_id', '志愿者ID（来自t_simple_user，角色=volunteer）', 'int', 'Long', 'volunteerId', '0', '0',
        '1', '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2025-11-30 16:40:40', '', '2025-12-02 22:54:15'),
       (84, 10, 'survey_user_id', '被服务用户ID（来自t_survey_user）', 'int', 'Long', 'surveyUserId', '0', '0', '1', '1',
        '1', '1', '1', 'EQ', 'input', '', 3, 'admin', '2025-11-30 16:40:40', '', '2025-12-02 22:54:15'),
       (85, 10, 'created_at', '关系建立时间', 'datetime', 'Date', 'createdAt', '0', '0', '0', '0', '0', '1', '0', 'EQ',
        'datetime', '', 4, 'admin', '2025-11-30 16:40:40', '', '2025-12-02 22:54:15'),
       (86, 11, 'id', '答题记录主键（BIGINT）', 'bigint', 'Long', 'id', '1', '1', '0', '0', NULL, '1', '1', 'EQ', 'input',
        '', 1, 'admin', '2025-11-30 16:40:45', '', '2025-12-02 23:05:05'),
       (87, 11, 'survey_user_id', '被调查用户ID（来自t_survey_user）', 'int', 'Long', 'surveyUserId', '0', '0', '1', '1',
        '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2025-11-30 16:40:45', '', '2025-12-02 23:05:05'),
       (88, 11, 'questionnaire_id', '所属问卷ID（NULL=属于量表）', 'int', 'Long', 'questionnaireId', '0', '0', '0', '1',
        '1', '1', '1', 'EQ', 'input', '', 3, 'admin', '2025-11-30 16:40:45', '', '2025-12-02 23:05:05'),
       (89, 11, 'scale_id', '所属量表ID（NULL=属于问卷）', 'int', 'Long', 'scaleId', '0', '0', '0', '1', '1', '1', '1',
        'EQ', 'input', '', 4, 'admin', '2025-11-30 16:40:45', '', '2025-12-02 23:05:05'),
       (90, 11, 'question_id', '所属题目ID', 'int', 'Long', 'questionId', '0', '0', '1', '1', '1', '1', '1', 'EQ',
        'input', '', 5, 'admin', '2025-11-30 16:40:45', '', '2025-12-02 23:05:05'),
       (91, 11, 'session_id', '一次填写会话ID', 'char(32)', 'String', 'sessionId', '0', '0', '1', '1', '1', '1', '0',
        'EQ', 'input', '', 6, 'admin', '2025-11-30 16:40:45', '', '2025-12-02 23:05:05'),
       (92, 11, 'answer_json', '用户答案（单选=文本；多选=JSON数组；填空=值）', 'json', 'String', 'answerJson', '0', '0',
        '1', '1', '1', '1', '0', 'EQ', 'input', '', 7, 'admin', '2025-11-30 16:40:45', '', '2025-12-02 23:05:05'),
       (93, 11, 'raw_score', '该题原始得分（生成列）', 'decimal(4,2)', 'BigDecimal', 'rawScore', '0', '0', '0', '1', '1',
        '1', '0', 'EQ', 'input', '', 8, 'admin', '2025-11-30 16:40:45', '', '2025-12-02 23:05:05'),
       (94, 11, 'created_at', '答题时间', 'datetime', 'Date', 'createdAt', '0', '0', '0', '0', '0', '1', '0', 'EQ',
        'datetime', '', 9, 'admin', '2025-11-30 16:40:45', '', '2025-12-02 23:05:05'),
       (103, 13, 'id', '用户主键（志愿者/非被调查者）', 'int', 'Long', 'id', '1', '1', '0', '0', NULL, '1', NULL, 'EQ',
        'input', '', 1, 'admin', '2025-11-30 16:40:50', '', '2025-12-03 16:23:52'),
       (104, 13, 'username', '登录用户名', 'varchar(50)', 'String', 'username', '0', '0', '1', '1', '1', '1', '1',
        'LIKE', 'input', '', 2, 'admin', '2025-11-30 16:40:50', '', '2025-12-03 16:23:52'),
       (105, 13, 'password_hash', '登录密码哈希', 'varchar(255)', 'String', 'passwordHash', '0', '0', '1', '1', '1',
        '1', '0', 'EQ', 'input', '', 3, 'admin', '2025-11-30 16:40:50', '', '2025-12-03 16:23:52'),
       (106, 13, 'real_name', '真实姓名', 'varchar(100)', 'String', 'realName', '0', '0', '0', '1', '1', '1', '1',
        'LIKE', 'input', '', 4, 'admin', '2025-11-30 16:40:50', '', '2025-12-03 16:23:52'),
       (107, 13, 'phone', '手机号（可选）', 'varchar(20)', 'String', 'phone', '0', '0', '0', '1', '1', '1', '1', 'EQ',
        'input', '', 5, 'admin', '2025-11-30 16:40:50', '', '2025-12-03 16:23:52'),
       (108, 13, 'role', '角色：志愿者或其他非被调查者', 'enum(\'volunteer\',\'other\')', 'String', 'role', '0', '0',
        '1', '1', '1', '1', '1', 'EQ', 'select', 'role', 6, 'admin', '2025-11-30 16:40:50', '', '2025-12-03 16:23:52'),
       (109, 13, 'created_at', '记录创建时间', 'datetime', 'Date', 'createdAt', '0', '0', '0', '0', '0', '1', '0', 'EQ',
        'datetime', '', 7, 'admin', '2025-11-30 16:40:50', '', '2025-12-03 16:23:52'),
       (110, 14, 'id', '结果主键（BIGINT）', 'bigint', 'Long', 'id', '1', '1', '0', '0', NULL, '1', '1', 'EQ', 'input',
        '', 1, 'admin', '2025-11-30 16:40:52', '', '2025-12-02 23:00:11'),
       (111, 14, 'user_id', '被调查用户ID（来自t_survey_user）', 'int', 'Long', 'userId', '0', '0', '1', '1', '1', '1',
        '1', 'EQ', 'input', '', 2, 'admin', '2025-11-30 16:40:52', '', '2025-12-02 23:00:11'),
       (112, 14, 'scale_id', '所属量表ID', 'int', 'Long', 'scaleId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input',
        '', 3, 'admin', '2025-11-30 16:40:52', '', '2025-12-02 23:00:11'),
       (113, 14, 'session_id', '一次填写会话ID', 'char(32)', 'String', 'sessionId', '0', '0', '1', '1', '1', '1', '1',
        'EQ', 'input', '', 4, 'admin', '2025-11-30 16:40:52', '', '2025-12-02 23:00:11'),
       (114, 14, 'total_score', '该量表加权后总分', 'decimal(6,2)', 'BigDecimal', 'totalScore', '0', '0', '1', '1', '1',
        '1', '1', 'EQ', 'input', '', 5, 'admin', '2025-11-30 16:40:52', '', '2025-12-02 23:00:11'),
       (115, 14, 'created_at', '结果生成时间', 'datetime', 'Date', 'createdAt', '0', '0', '0', '0', '0', '1', '0', 'EQ',
        'datetime', '', 6, 'admin', '2025-11-30 16:40:52', '', '2025-12-02 23:00:11'),
       (116, 15, 'id', '主键', 'int', 'Long', 'id', '1', '1', '0', '0', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin',
        '2025-11-30 16:40:56', '', '2025-12-03 19:33:05'),
       (117, 15, 'user_id', '关联用户ID', 'int', 'Long', 'userId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '',
        2, 'admin', '2025-11-30 16:40:56', '', '2025-12-03 19:33:05'),
       (118, 15, 'pension_insurance', '养老保险', 'varchar(100)', 'String', 'pensionInsurance', '0', '0', '0', '1', '1',
        '1', '0', 'EQ', 'input', '', 3, 'admin', '2025-11-30 16:40:56', '', '2025-12-03 19:33:05'),
       (119, 15, 'medical_insurance', '医疗保险', 'varchar(100)', 'String', 'medicalInsurance', '0', '0', '0', '1', '1',
        '1', '0', 'EQ', 'input', '', 4, 'admin', '2025-11-30 16:40:56', '', '2025-12-03 19:33:05'),
       (120, 15, 'residence_type', '现在居住地的类型',
        'enum(\'城或镇中心区\',\'城乡或镇乡结合区\',\'农村\',\'特殊区域\')', 'String', 'residenceType', '0', '0', '0',
        '1', '1', '1', '0', 'EQ', 'select', 'residence_type', 5, 'admin', '2025-11-30 16:40:56', '',
        '2025-12-03 19:33:05'),
       (121, 15, 'long_term_residence', '长期居住地', 'varchar(100)', 'String', 'longTermResidence', '0', '0', '0', '1',
        '1', '1', '0', 'EQ', 'input', '', 6, 'admin', '2025-11-30 16:40:56', '', '2025-12-03 19:33:05'),
       (122, 15, 'created_at', '创建时间', 'datetime', 'Date', 'createdAt', '0', '0', '0', '0', '0', '1', '0', 'EQ',
        'datetime', '', 7, 'admin', '2025-11-30 16:40:56', '', '2025-12-03 19:33:05'),
       (123, 15, 'updated_at', '更新时间', 'datetime', 'Date', 'updatedAt', '0', '0', '0', '0', '0', '0', '0', 'EQ',
        'datetime', '', 8, 'admin', '2025-11-30 16:40:56', '', '2025-12-03 19:33:05'),
       (124, 16, 'id', '板块ID', 'int', 'Long', 'id', '1', '1', '0', '0', NULL, '1', '1', 'EQ', 'input', '', 1, 'admin',
        '2025-11-30 16:40:59', '', '2025-12-02 23:01:43'),
       (125, 16, 'parent_id', '父板块ID（NULL=顶级）', 'int', 'Long', 'parentId', '0', '0', '0', '1', '1', '1', '1', 'EQ',
        'input', '', 2, 'admin', '2025-11-30 16:41:00', '', '2025-12-02 23:01:43'),
       (126, 16, 'questionnaire_id', '所属问卷ID（NULL=属于量表）', 'int', 'Long', 'questionnaireId', '0', '0', '0', '1',
        '1', '1', '1', 'EQ', 'input', '', 3, 'admin', '2025-11-30 16:41:00', '', '2025-12-02 23:01:43'),
       (127, 16, 'scale_id', '所属量表ID（NULL=属于问卷）', 'int', 'Long', 'scaleId', '0', '0', '0', '1', '1', '1', '1',
        'EQ', 'input', '', 4, 'admin', '2025-11-30 16:41:00', '', '2025-12-02 23:01:43'),
       (128, 16, 'title', '板块标题', 'varchar(200)', 'String', 'title', '0', '0', '1', '1', '1', '1', '0', 'EQ',
        'input', '', 5, 'admin', '2025-11-30 16:41:00', '', '2025-12-02 23:01:43'),
       (129, 16, 'sort_order', '板块内排序', 'int', 'Long', 'sortOrder', '0', '0', '0', '1', '1', '1', '0', 'EQ',
        'input', '', 6, 'admin', '2025-11-30 16:41:00', '', '2025-12-02 23:01:43'),
       (130, 16, 'created_at', '创建时间', 'datetime', 'Date', 'createdAt', '0', '0', '0', '0', '0', '1', '0', 'EQ',
        'datetime', '', 7, 'admin', '2025-11-30 16:41:00', '', '2025-12-02 23:01:43'),
       (179, 20, 'id', '被调查用户主键', 'int', 'Long', 'id', '1', '1', '0', '0', NULL, '1', NULL, 'EQ', 'input', '', 1,
        'admin', '2025-11-30 16:45:29', '', '2025-12-03 16:32:15'),
       (180, 20, 'real_name', '真实姓名', 'varchar(100)', 'String', 'realName', '0', '0', '1', '1', '1', '1', '1',
        'LIKE', 'input', '', 2, 'admin', '2025-11-30 16:45:29', '', '2025-12-03 16:32:15'),
       (181, 20, 'birth_date', '出生年月', 'date', 'Date', 'birthDate', '0', '0', '1', '1', '1', '1', '0', 'EQ',
        'datetime', '', 3, 'admin', '2025-11-30 16:45:29', '', '2025-12-03 16:32:15'),
       (182, 20, 'gender', '性别（M男 F女 O其他）', 'enum(\'M\',\'F\',\'O\')', 'String', 'gender', '0', '0', '1', '1',
        '1', '1', '0', 'EQ', 'select', 'gender', 4, 'admin', '2025-11-30 16:45:29', '', '2025-12-03 16:32:15'),
       (183, 20, 'id_card', '身份证号（脱敏存储）', 'char(18)', 'String', 'idCard', '0', '0', '1', '1', '1', '1', '1',
        'EQ', 'input', '', 5, 'admin', '2025-11-30 16:45:29', '', '2025-12-03 16:32:15'),
       (184, 20, 'phone', '手机号', 'varchar(20)', 'String', 'phone', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input',
        '', 6, 'admin', '2025-11-30 16:45:29', '', '2025-12-03 16:32:15'),
       (185, 20, 'province', '现居省份', 'varchar(50)', 'String', 'province', '0', '0', '1', '1', '1', '1', '0', 'EQ',
        'input', '', 7, 'admin', '2025-11-30 16:45:29', '', '2025-12-03 16:32:15'),
       (186, 20, 'city', '现居城市', 'varchar(50)', 'String', 'city', '0', '0', '1', '1', '1', '1', '0', 'EQ', 'input',
        '', 8, 'admin', '2025-11-30 16:45:29', '', '2025-12-03 16:32:15'),
       (187, 20, 'district', '现居区县', 'varchar(50)', 'String', 'district', '0', '0', '1', '1', '1', '1', '0', 'EQ',
        'input', '', 9, 'admin', '2025-11-30 16:45:29', '', '2025-12-03 16:32:15'),
       (188, 20, 'address_detail', '详细地址（可选）', 'varchar(200)', 'String', 'addressDetail', '0', '0', '0', '1', '1',
        '1', '0', 'EQ', 'input', '', 10, 'admin', '2025-11-30 16:45:29', '', '2025-12-03 16:32:15'),
       (189, 20, 'native_place', '籍贯（省-市格式，可选）', 'varchar(100)', 'String', 'nativePlace', '0', '0', '0', '1',
        '1', '1', '0', 'EQ', 'input', '', 11, 'admin', '2025-11-30 16:45:29', '', '2025-12-03 16:32:15'),
       (190, 20, 'living_start_date', '现居住地开始日期（可选）', 'date', 'Date', 'livingStartDate', '0', '0', '0', '1',
        '1', '1', '0', 'EQ', 'datetime', '', 12, 'admin', '2025-11-30 16:45:29', '', '2025-12-03 16:32:15'),
       (191, 20, 'ethnicity', '民族（可选，默认汉族）', 'varchar(50)', 'String', 'ethnicity', '0', '0', '0', '1', '1', '1',
        '0', 'EQ', 'input', '', 13, 'admin', '2025-11-30 16:45:29', '', '2025-12-03 16:32:15'),
       (192, 20, 'education_level', '学历（可选）',
        'enum(\'小学\',\'初中\',\'高中/中专\',\'大专\',\'本科\',\'硕士\',\'博士\')', 'String', 'educationLevel', '0',
        '0', '0', '1', '1', '1', '0', 'EQ', 'select', 'education_level', 14, 'admin', '2025-11-30 16:45:29', '',
        '2025-12-03 16:32:15'),
       (193, 20, 'marital_status', '婚姻状况（可选）', 'enum(\'未婚\',\'已婚\',\'离异\',\'丧偶\')', 'String',
        'maritalStatus', '0', '0', '0', '1', '1', '1', '0', 'EQ', 'select', 'marital_status', 15, 'admin',
        '2025-11-30 16:45:29', '', '2025-12-03 16:32:15'),
       (194, 20, 'pre_retirement_job', '退休前职业（可选）', 'varchar(200)', 'String', 'preRetirementJob', '0', '0', '0',
        '1', '1', '1', '0', 'EQ', 'input', '', 16, 'admin', '2025-11-30 16:45:29', '', '2025-12-03 16:32:15'),
       (195, 20, 'religion', '宗教信仰（可选）', 'varchar(100)', 'String', 'religion', '0', '0', '0', '1', '1', '1', '0',
        'EQ', 'input', '', 17, 'admin', '2025-11-30 16:45:29', '', '2025-12-03 16:32:15'),
       (196, 20, 'hukou_type', '户口类型（可选）', 'enum(\'农业\',\'非农业\',\'居民\')', 'String', 'hukouType', '0', '0',
        '0', '1', '1', '1', '0', 'EQ', 'select', 'hukou_type', 18, 'admin', '2025-11-30 16:45:29', '',
        '2025-12-03 16:32:15'),
       (197, 20, 'social_security', '社保类型（可选）', 'enum(\'城镇职工\',\'城乡居民\',\'新农合\',\'商业保险\',\'无\')',
        'String', 'socialSecurity', '0', '0', '0', '1', '1', '1', '0', 'EQ', 'select', 'social_security', 19, 'admin',
        '2025-11-30 16:45:29', '', '2025-12-03 16:32:15'),
       (198, 20, 'annual_income', '年收入（支持“3万以上”等描述，可选）', 'varchar(50)', 'String', 'annualIncome', '0', '0',
        '0', '1', '1', '1', '0', 'EQ', 'select', 'annual_income', 20, 'admin', '2025-11-30 16:45:29', '',
        '2025-12-03 16:32:15'),
       (199, 20, 'emergency_contact', '紧急联系人姓名', 'varchar(100)', 'String', 'emergencyContact', '0', '0', '0',
        '1', '1', '1', '0', 'EQ', 'input', '', 21, 'admin', '2025-11-30 16:45:29', '', '2025-12-03 16:32:15'),
       (200, 20, 'emergency_phone', '紧急联系人电话', 'varchar(20)', 'String', 'emergencyPhone', '0', '0', '0', '1',
        '1', '1', '0', 'EQ', 'input', '', 22, 'admin', '2025-11-30 16:45:29', '', '2025-12-03 16:32:15'),
       (201, 20, 'created_at', '记录创建时间', 'datetime', 'Date', 'createdAt', '0', '0', '0', '0', '0', '1', '0', 'EQ',
        'datetime', '', 23, 'admin', '2025-11-30 16:45:29', '', '2025-12-03 16:32:15'),
       (241, 23, 'id', '主键', 'int', 'Long', 'id', '1', '1', '0', '0', NULL, '0', NULL, 'EQ', 'input', '', 1, 'admin',
        '2025-11-30 16:45:41', '', '2025-12-03 16:39:24'),
       (242, 23, 'user_id', '关联用户ID', 'int', 'Long', 'userId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '',
        2, 'admin', '2025-11-30 16:45:41', '', '2025-12-03 16:39:24'),
       (243, 23, 'father_status', '父亲是否健在', 'enum(\'健在\',\'已故\')', 'String', 'fatherStatus', '0', '0', '1',
        '1', '1', '1', '0', 'EQ', 'select', 'parent_status', 3, 'admin', '2025-11-30 16:45:41', '',
        '2025-12-03 16:39:24'),
       (244, 23, 'father_alive_age', '父亲健在时的年龄（岁）', 'int unsigned', 'String', 'fatherAliveAge', '0', '0', '0',
        '1', '1', '1', '0', 'EQ', 'input', '', 4, 'admin', '2025-11-30 16:45:41', '', '2025-12-03 16:39:24'),
       (245, 23, 'father_death_age', '父亲去世时的年龄（岁）', 'int unsigned', 'String', 'fatherDeathAge', '0', '0', '0',
        '1', '1', '1', '0', 'EQ', 'input', '', 5, 'admin', '2025-11-30 16:45:41', '', '2025-12-03 16:39:24'),
       (246, 23, 'father_death_cause', '父亲死亡原因', 'varchar(100)', 'String', 'fatherDeathCause', '0', '0', '0', '1',
        '1', '1', '0', 'EQ', 'input', '', 6, 'admin', '2025-11-30 16:45:41', '', '2025-12-03 16:39:24'),
       (247, 23, 'mother_status', '母亲是否健在', 'enum(\'健在\',\'已故\')', 'String', 'motherStatus', '0', '0', '1',
        '1', '1', '1', '0', 'EQ', 'select', 'parent_status', 7, 'admin', '2025-11-30 16:45:41', '',
        '2025-12-03 16:39:24'),
       (248, 23, 'mother_alive_age', '母亲健在时的年龄（岁）', 'int unsigned', 'String', 'motherAliveAge', '0', '0', '0',
        '1', '1', '1', '0', 'EQ', 'input', '', 8, 'admin', '2025-11-30 16:45:41', '', '2025-12-03 16:39:24'),
       (249, 23, 'mother_death_age', '母亲去世时的年龄（岁）', 'int unsigned', 'String', 'motherDeathAge', '0', '0', '0',
        '1', '1', '1', '0', 'EQ', 'input', '', 9, 'admin', '2025-11-30 16:45:41', '', '2025-12-03 16:39:24'),
       (250, 23, 'mother_death_cause', '母亲死亡原因', 'varchar(100)', 'String', 'motherDeathCause', '0', '0', '0', '1',
        '1', '1', '0', 'EQ', 'input', '', 10, 'admin', '2025-11-30 16:45:41', '', '2025-12-03 16:39:24'),
       (251, 23, 'created_at', '创建时间', 'datetime', 'Date', 'createdAt', '0', '0', '0', '0', '0', '1', '0', 'EQ',
        'datetime', '', 11, 'admin', '2025-11-30 16:45:41', '', '2025-12-03 16:39:24'),
       (252, 23, 'updated_at', '更新时间', 'datetime', 'Date', 'updatedAt', '0', '0', '0', '0', '0', '0', '0', 'EQ',
        'datetime', '', 12, 'admin', '2025-11-30 16:45:41', '', '2025-12-03 16:39:24'),
       (269, 25, 'id', '策略ID', 'int', 'Long', 'id', '1', '1', '0', '0', NULL, '1', '1', 'EQ', 'input', '', 1, 'admin',
        '2025-11-30 16:45:52', '', '2025-12-03 16:01:31'),
       (270, 25, 'name', '策略名称', 'varchar(200)', 'String', 'name', '0', '0', '1', '1', '1', '1', '1', 'LIKE',
        'input', '', 2, 'admin', '2025-11-30 16:45:52', '', '2025-12-03 16:01:31'),
       (271, 25, 'description', '策略描述/说明', 'text', 'String', 'description', '0', '0', '0', '1', '1', '1', '1',
        'EQ', 'textarea', '', 3, 'admin', '2025-11-30 16:45:52', '', '2025-12-03 16:01:31'),
       (272, 25, 'min_score', '最小得分阈值', 'decimal(6,2)', 'BigDecimal', 'minScore', '0', '0', '1', '1', '1', '1',
        '0', 'EQ', 'input', '', 4, 'admin', '2025-11-30 16:45:52', '', '2025-12-03 16:01:31'),
       (273, 25, 'max_score', '最大得分阈值', 'decimal(6,2)', 'BigDecimal', 'maxScore', '0', '0', '1', '1', '1', '1',
        '0', 'EQ', 'input', '', 5, 'admin', '2025-11-30 16:45:52', '', '2025-12-03 16:01:31'),
       (274, 25, 'created_at', '创建时间', 'datetime', 'Date', 'createdAt', '0', '0', '0', '0', '0', '1', '0', 'EQ',
        'datetime', '', 6, 'admin', '2025-11-30 16:45:52', '', '2025-12-03 16:01:31'),
       (275, 26, 'id', '映射记录ID', 'int', 'Long', 'id', '1', '1', '0', '0', NULL, '0', '0', 'EQ', 'input', '', 1,
        'admin', '2025-11-30 16:45:52', '', '2025-12-02 22:48:48'),
       (276, 26, 'question_id', '所属题目ID', 'int', 'Long', 'questionId', '0', '0', '1', '1', '1', '1', '1', 'EQ',
        'input', '', 2, 'admin', '2025-11-30 16:45:52', '', '2025-12-02 22:48:48'),
       (277, 26, 'opt_key', '选项文本（或填空值）', 'varchar(200)', 'String', 'optKey', '0', '0', '1', '1', '1', '1', '1',
        'EQ', 'input', '', 3, 'admin', '2025-11-30 16:45:52', '', '2025-12-02 22:48:48'),
       (278, 26, 'score', '选项得分（可为空）', 'int', 'Long', 'score', '0', '0', '0', '1', '1', '1', '0', 'EQ', 'input',
        '', 4, 'admin', '2025-11-30 16:45:52', '', '2025-12-02 22:48:48'),
       (279, 27, 'id', '处方类别ID', 'int', 'Long', 'id', '1', '1', '0', '0', NULL, '1', NULL, 'EQ', 'input', '', 1,
        'admin', '2025-11-30 16:45:52', '', '2025-12-03 16:11:54'),
       (280, 27, 'name', '处方类别名称', 'varchar(100)', 'String', 'name', '0', '0', '1', '1', '1', '1', '1', 'LIKE',
        'input', '', 2, 'admin', '2025-11-30 16:45:52', '', '2025-12-03 16:11:54'),
       (281, 27, 'description', '处方描述/说明', 'text', 'String', 'description', '0', '0', '0', '1', '1', '1', '1',
        'LIKE', 'textarea', '', 3, 'admin', '2025-11-30 16:45:52', '', '2025-12-03 16:11:54'),
       (282, 27, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '0', NULL, '1', NULL, 'EQ',
        'datetime', '', 4, 'admin', '2025-11-30 16:45:52', '', '2025-12-03 16:11:54'),
       (283, 28, 'id', '内容ID', 'int', 'Long', 'id', '1', '1', '0', '0', NULL, '1', NULL, 'EQ', 'input', '', 1,
        'admin', '2025-11-30 16:45:52', '', '2025-12-03 16:14:33'),
       (284, 28, 'category_id', '所属处方类别ID', 'int', 'Long', 'categoryId', '0', '0', '1', '1', '1', '1', '1', 'EQ',
        'input', '', 2, 'admin', '2025-11-30 16:45:52', '', '2025-12-03 16:14:33'),
       (285, 28, 'exercise_type', '运动类型', 'varchar(50)', 'String', 'exerciseType', '0', '0', '1', '1', '1', '1',
        '1', 'EQ', 'select', '', 3, 'admin', '2025-11-30 16:45:52', '', '2025-12-03 16:14:33'),
       (286, 28, 'content_key', '内容项标识（如“运动频率”）', 'varchar(100)', 'String', 'contentKey', '0', '0', '1', '1',
        '1', '1', '1', 'EQ', 'input', '', 4, 'admin', '2025-11-30 16:45:52', '', '2025-12-03 16:14:33'),
       (287, 28, 'load_arrangement', '负荷安排', 'text', 'String', 'loadArrangement', '0', '0', '1', '1', '1', '1', '1',
        'LIKE', 'textarea', '', 5, 'admin', '2025-11-30 16:45:52', '', '2025-12-03 16:14:33'),
       (288, 28, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '0', NULL, '1', NULL, 'EQ',
        'datetime', '', 6, 'admin', '2025-11-30 16:45:52', '', '2025-12-03 16:14:33'),
       (289, 29, 'id', '题目ID', 'int', 'Long', 'id', '1', '1', '0', '0', NULL, '1', '1', 'EQ', 'input', '', 1, 'admin',
        '2025-11-30 16:45:52', '', '2025-12-02 22:28:41'),
       (290, 29, 'section_id', '所属板块ID', 'int', 'Long', 'sectionId', '0', '0', '1', '1', '1', '1', '1', 'EQ',
        'input', '', 2, 'admin', '2025-11-30 16:45:52', '', '2025-12-02 22:28:41'),
       (291, 29, 'q_type', '题目类型', 'enum(\'single\',\'multi\',\'fill\',\'subjective\')', 'String', 'qType', '0',
        '0', '1', '1', '1', '1', '1', 'EQ', 'select', 'q_type', 3, 'admin', '2025-11-30 16:45:52', '',
        '2025-12-02 22:28:41'),
       (292, 29, 'q_text', '题干文字', 'varchar(1000)', 'String', 'qText', '0', '0', '1', '1', '1', '1', '0', 'EQ',
        'textarea', '', 4, 'admin', '2025-11-30 16:45:52', '', '2025-12-02 22:28:41'),
       (293, 29, 'sort_order', '板块内排序', 'int', 'Long', 'sortOrder', '0', '0', '0', '1', '1', '1', '0', 'EQ',
        'input', '', 5, 'admin', '2025-11-30 16:45:52', '', '2025-12-02 22:28:41'),
       (294, 29, 'created_at', '创建时间', 'datetime', 'Date', 'createdAt', '0', '0', '0', '0', '0', '1', '0', 'EQ',
        'datetime', '', 6, 'admin', '2025-11-30 16:45:52', '', '2025-12-02 22:28:41'),
       (295, 30, 'id', '调查问卷ID（INT）', 'int', 'Long', 'id', '1', '1', '0', '0', NULL, '1', NULL, 'EQ', 'input', '',
        1, 'admin', '2025-11-30 16:45:52', '', '2025-12-02 23:03:48'),
       (296, 30, 'title', '问卷标题', 'varchar(200)', 'String', 'title', '0', '0', '1', '1', '1', '1', '1', 'EQ',
        'input', '', 2, 'admin', '2025-11-30 16:45:52', '', '2025-12-02 23:03:48'),
       (297, 30, 'description', '问卷描述/说明', 'text', 'String', 'description', '0', '0', '0', '1', '1', '1', '1',
        'EQ', 'textarea', '', 3, 'admin', '2025-11-30 16:45:52', '', '2025-12-02 23:03:48'),
       (298, 30, 'created_at', '创建时间', 'datetime', 'Date', 'createdAt', '0', '0', '0', '0', '0', '1', '0', 'EQ',
        'datetime', '', 4, 'admin', '2025-11-30 16:45:52', '', '2025-12-02 23:03:48'),
       (299, 31, 'id', NULL, 'bigint', 'Long', 'id', '1', '1', '0', '0', NULL, NULL, NULL, 'EQ', 'input', '', 1,
        'admin', '2025-11-30 16:45:56', '', '2025-12-03 19:48:17'),
       (300, 31, 'name', '姓名', 'varchar(50)', 'String', 'name', '0', '0', '1', '1', '1', '1', '1', 'LIKE', 'input',
        '', 2, 'admin', '2025-11-30 16:45:56', '', '2025-12-03 19:48:17'),
       (301, 31, 'gender', '性别（M男 F女 O其他）', 'enum(\'M\',\'F\',\'O\')', 'String', 'gender', '0', '0', '1', '1',
        '1', '1', '0', 'EQ', 'select', 'gender', 3, 'admin', '2025-11-30 16:45:56', '', '2025-12-03 19:48:17'),
       (302, 31, 'id_card', '身份证号', 'varchar(18)', 'String', 'idCard', '0', '0', '1', '1', '1', '1', '1', 'EQ',
        'input', '', 4, 'admin', '2025-11-30 16:45:56', '', '2025-12-03 19:48:17'),
       (303, 31, 'phone', '手机号', 'varchar(20)', 'String', 'phone', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input',
        '', 5, 'admin', '2025-11-30 16:45:56', '', '2025-12-03 19:48:17'),
       (304, 31, 'title', '职称/职务', 'varchar(50)', 'String', 'title', '0', '0', '1', '1', '1', '1', '1', 'EQ',
        'input', '', 6, 'admin', '2025-11-30 16:45:56', '', '2025-12-03 19:48:17'),
       (305, 31, 'organization', '所属机构', 'varchar(100)', 'String', 'organization', '0', '0', '1', '1', '1', '1',
        '1', 'EQ', 'input', '', 7, 'admin', '2025-11-30 16:45:56', '', '2025-12-03 19:48:17'),
       (306, 31, 'specialty', '专业领域', 'varchar(100)', 'String', 'specialty', '0', '0', '1', '1', '1', '1', '1',
        'EQ', 'input', '', 8, 'admin', '2025-11-30 16:45:56', '', '2025-12-03 19:48:17'),
       (307, 31, 'work_years', '从业年限（年）', 'tinyint unsigned', 'String', 'workYears', '0', '0', '0', '1', '1', '1',
        '0', 'EQ', 'input', '', 9, 'admin', '2025-11-30 16:45:56', '', '2025-12-03 19:48:17'),
       (308, 31, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '0', NULL, '1', NULL, 'EQ',
        'datetime', '', 10, 'admin', '2025-11-30 16:45:56', '', '2025-12-03 19:48:17'),
       (309, 32, 'id', '资料ID', 'int', 'Long', 'id', '1', '1', '0', '0', NULL, '1', NULL, 'EQ', 'input', '', 1,
        'admin', '2025-11-30 16:45:56', '', '2025-12-03 16:03:15'),
       (310, 32, 'strategy_id', '所属策略ID', 'int', 'Long', 'strategyId', '0', '0', '1', '1', '1', '1', '1', 'EQ',
        'input', '', 2, 'admin', '2025-11-30 16:45:56', '', '2025-12-03 16:03:15'),
       (311, 32, 'title', '资料标题', 'varchar(200)', 'String', 'title', '0', '0', '1', '1', '1', '1', '1', 'EQ',
        'input', '', 3, 'admin', '2025-11-30 16:45:56', '', '2025-12-03 16:03:15'),
       (312, 32, 'file_url', '文件URL（可选）', 'varchar(500)', 'String', 'fileUrl', '0', '0', '0', '1', '1', '1', '0',
        'EQ', 'input', '', 4, 'admin', '2025-11-30 16:45:56', '', '2025-12-03 16:03:15'),
       (313, 32, 'created_at', '创建时间', 'datetime', 'Date', 'createdAt', '0', '0', '0', '0', '0', '1', '0', 'EQ',
        'datetime', '', 5, 'admin', '2025-11-30 16:45:56', '', '2025-12-03 16:03:15'),
       (314, 33, 'id', '模式ID', 'int', 'Long', 'id', '1', '1', '0', '0', NULL, '1', NULL, 'EQ', 'input', '', 1,
        'admin', '2025-11-30 16:45:56', '', '2025-12-03 20:48:03'),
       (315, 33, 'strategy_id', '所属策略ID', 'int', 'Long', 'strategyId', '0', '0', '1', '1', '1', '1', '1', 'EQ',
        'input', '', 2, 'admin', '2025-11-30 16:45:56', '', '2025-12-03 20:48:03'),
       (316, 33, 'mode_name', '模式名称', 'varchar(200)', 'String', 'modeName', '0', '0', '1', '1', '1', '1', '1',
        'LIKE', 'input', '', 3, 'admin', '2025-11-30 16:45:56', '', '2025-12-03 20:48:03'),
       (317, 33, 'description', '模式描述/说明', 'text', 'String', 'description', '0', '0', '0', '1', '1', '1', '1',
        'LIKE', 'textarea', '', 4, 'admin', '2025-11-30 16:45:56', '', '2025-12-03 20:48:03'),
       (318, 33, 'created_at', '创建时间', 'datetime', 'Date', 'createdAt', '0', '0', '0', '0', '0', '1', '0', 'EQ',
        'datetime', '', 5, 'admin', '2025-11-30 16:45:56', '', '2025-12-03 20:48:03'),
       (319, 34, 'id', '量表ID（INT）', 'int', 'Long', 'id', '1', '1', '0', '0', NULL, '1', '1', 'EQ', 'input', '', 1,
        'admin', '2025-11-30 16:45:56', '', '2025-12-01 20:34:51'),
       (320, 34, 'title', '量表标题', 'varchar(200)', 'String', 'title', '0', '0', '1', '1', '1', '1', '1', 'EQ',
        'input', '', 2, 'admin', '2025-11-30 16:45:56', '', '2025-12-01 20:34:51'),
       (321, 34, 'description', '量表描述/说明', 'text', 'String', 'description', '0', '0', '0', '1', '1', '1', '0',
        'EQ', 'textarea', '', 3, 'admin', '2025-11-30 16:45:56', '', '2025-12-01 20:34:51'),
       (322, 34, 'weight', '量表加权权重', 'decimal(4,2)', 'BigDecimal', 'weight', '0', '0', '0', '1', '1', '1', '0',
        'EQ', 'input', '', 4, 'admin', '2025-11-30 16:45:56', '', '2025-12-01 20:34:51'),
       (323, 34, 'created_at', '创建时间', 'datetime', 'Date', 'createdAt', '0', '0', '0', '0', '0', '1', '0', 'EQ',
        'datetime', '', 5, 'admin', '2025-11-30 16:45:56', '', '2025-12-01 20:34:51'),
       (324, 35, 'id', '主键ID', 'int', 'Long', 'id', '1', '1', '0', '0', NULL, NULL, NULL, 'EQ', 'input', '', 1,
        'admin', '2025-11-30 16:46:00', '', '2025-12-03 16:21:58'),
       (325, 35, 'division_code', '行政区划代码（身份证前6位）', 'char(6)', 'String', 'divisionCode', '0', '0', '1', '1',
        '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2025-11-30 16:46:00', '', '2025-12-03 16:21:58'),
       (326, 35, 'province_code', '省级代码', 'char(2)', 'String', 'provinceCode', '0', '0', '1', '1', '1', '1', '1',
        'EQ', 'input', '', 3, 'admin', '2025-11-30 16:46:00', '', '2025-12-03 16:21:58'),
       (327, 35, 'city_code', '地级市代码', 'char(2)', 'String', 'cityCode', '0', '0', '1', '1', '1', '1', '1', 'EQ',
        'input', '', 4, 'admin', '2025-11-30 16:46:00', '', '2025-12-03 16:21:58'),
       (328, 35, 'district_code', '区县级代码', 'char(2)', 'String', 'districtCode', '0', '0', '1', '1', '1', '1', '1',
        'EQ', 'input', '', 5, 'admin', '2025-11-30 16:46:00', '', '2025-12-03 16:21:58'),
       (329, 35, 'province_name', '省份名称', 'varchar(50)', 'String', 'provinceName', '0', '0', '1', '1', '1', '1',
        '1', 'LIKE', 'input', '', 6, 'admin', '2025-11-30 16:46:00', '', '2025-12-03 16:21:58'),
       (330, 35, 'city_name', '地级市名称', 'varchar(50)', 'String', 'cityName', '0', '0', '1', '1', '1', '1', '1',
        'LIKE', 'input', '', 7, 'admin', '2025-11-30 16:46:01', '', '2025-12-03 16:21:58'),
       (331, 35, 'district_name', '区县名称', 'varchar(50)', 'String', 'districtName', '0', '0', '1', '1', '1', '1',
        '1', 'LIKE', 'input', '', 8, 'admin', '2025-11-30 16:46:01', '', '2025-12-03 16:21:58'),
       (332, 35, 'full_name', '完整名称', 'varchar(150)', 'String', 'fullName', '0', '0', '1', '1', '1', '1', '1',
        'LIKE', 'input', '', 9, 'admin', '2025-11-30 16:46:01', '', '2025-12-03 16:21:58'),
       (333, 35, 'admin_level', '行政级别：1-省级，2-地级，3-县级', 'tinyint', 'Long', 'adminLevel', '0', '0', '1', '1',
        '1', '1', '1', 'EQ', 'input', '', 10, 'admin', '2025-11-30 16:46:01', '', '2025-12-03 16:21:58'),
       (334, 35, 'is_direct_city', '是否直辖市辖区', 'tinyint(1)', 'Integer', 'isDirectCity', '0', '0', '0', '1', '1',
        '1', '1', 'EQ', 'input', '', 11, 'admin', '2025-11-30 16:46:01', '', '2025-12-03 16:21:58'),
       (335, 35, 'create_time', '创建时间', 'timestamp', 'Date', 'createTime', '0', '0', '0', '0', NULL, '1', NULL,
        'EQ', 'datetime', '', 12, 'admin', '2025-11-30 16:46:01', '', '2025-12-03 16:21:58'),
       (336, 35, 'update_time', '更新时间', 'timestamp', 'Date', 'updateTime', '0', '0', '0', '0', '0', NULL, NULL,
        'EQ', 'datetime', '', 13, 'admin', '2025-11-30 16:46:01', '', '2025-12-03 16:21:58'),
       (337, 36, 'id', NULL, 'int', 'Long', 'id', '1', '1', '0', '0', NULL, '0', NULL, 'EQ', 'input', '', 1, 'admin',
        '2025-11-30 16:46:01', '', '2025-12-03 16:19:59'),
       (338, 36, 'province', '省份', 'varchar(50)', 'String', 'province', '0', '0', '1', '1', '1', '1', '1', 'EQ',
        'input', '', 2, 'admin', '2025-11-30 16:46:01', '', '2025-12-03 16:19:59'),
       (339, 36, 'city', '市/自治州', 'varchar(50)', 'String', 'city', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input',
        '', 3, 'admin', '2025-11-30 16:46:01', '', '2025-12-03 16:19:59'),
       (340, 36, 'city_elevation', '市海拔高度', 'int', 'Long', 'cityElevation', '0', '0', '0', '1', '1', '1', '1',
        'EQ', 'input', '', 4, 'admin', '2025-11-30 16:46:01', '', '2025-12-03 16:19:59'),
       (341, 36, 'district', '区县', 'varchar(50)', 'String', 'district', '0', '0', '1', '1', '1', '1', '1', 'EQ',
        'input', '', 5, 'admin', '2025-11-30 16:46:01', '', '2025-12-03 16:19:59'),
       (342, 36, 'district_elevation', '区县海拔高度', 'int', 'Long', 'districtElevation', '0', '0', '0', '1', '1', '1',
        '1', 'EQ', 'input', '', 6, 'admin', '2025-11-30 16:46:01', '', '2025-12-03 16:19:59'),
       (343, 37, 'id', '指导记录ID（BIGINT）', 'bigint', 'Long', 'id', '1', '1', '0', '0', NULL, '1', NULL, 'EQ', 'input',
        '', 1, 'admin', '2025-11-30 16:46:01', '', '2025-12-03 16:10:13'),
       (344, 37, 'user_id', '被指导用户ID（来自t_survey_user）', 'int', 'Long', 'userId', '0', '0', '1', '1', '1', '1',
        '1', 'EQ', 'input', '', 2, 'admin', '2025-11-30 16:46:01', '', '2025-12-03 16:10:13'),
       (345, 37, 'mode_id', '所属干预模式ID', 'int', 'Long', 'modeId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input',
        '', 3, 'admin', '2025-11-30 16:46:01', '', '2025-12-03 16:10:13'),
       (346, 37, 'guidance_text', '专家指导文字内容', 'text', 'String', 'guidanceText', '0', '0', '1', '1', '1', '1',
        '1', 'LIKE', 'textarea', '', 4, 'admin', '2025-11-30 16:46:01', '', '2025-12-03 16:10:13'),
       (347, 37, 'created_at', '指导时间', 'datetime', 'Date', 'createdAt', '0', '0', '0', '0', '0', '1', '0', 'EQ',
        'datetime', '', 5, 'admin', '2025-11-30 16:46:01', '', '2025-12-03 16:10:13'),
       (348, 38, 'id', '关系记录主键', 'int', 'Long', 'id', '1', '1', '0', '0', NULL, '0', NULL, 'EQ', 'input', '', 1,
        'admin', '2025-11-30 16:46:01', '', '2025-12-03 21:29:55'),
       (349, 38, 'survey_user_id', '被调查用户ID', 'int', 'Long', 'surveyUserId', '0', '0', '1', '1', '1', '1', '1',
        'EQ', 'input', '', 2, 'admin', '2025-11-30 16:46:01', '', '2025-12-03 21:29:55'),
       (350, 38, 'family_user_id', '家属用户ID（来自t_simple_user）', 'int', 'Long', 'familyUserId', '0', '0', '1', '1',
        '1', '1', '1', 'EQ', 'input', '', 3, 'admin', '2025-11-30 16:46:01', '', '2025-12-03 21:29:55'),
       (351, 38, 'relationship', '关系描述（如：母子、夫妻等）', 'varchar(50)', 'String', 'relationship', '0', '0', '1',
        '1', '1', '1', '1', 'EQ', 'input', '', 4, 'admin', '2025-11-30 16:46:01', '', '2025-12-03 21:29:55'),
       (352, 38, 'is_cohabiting', '是否与被调查人同住（Y是 N否）', 'enum(\'Y\',\'N\')', 'String', 'isCohabiting', '0',
        '0', '0', '1', '1', '1', '1', 'EQ', 'select', 'is_cohabiting', 5, 'admin', '2025-11-30 16:46:01', '',
        '2025-12-03 21:29:55'),
       (353, 38, 'remark', '备注（可选，自由文本）', 'text', 'String', 'remark', '0', '0', '0', '1', '1', '1', NULL, 'EQ',
        'textarea', '', 6, 'admin', '2025-11-30 16:46:01', '', '2025-12-03 21:29:55'),
       (354, 38, 'created_at', '关系建立时间', 'datetime', 'Date', 'createdAt', '0', '0', '0', '0', '0', '1', '0', 'EQ',
        'datetime', '', 7, 'admin', '2025-11-30 16:46:01', '', '2025-12-03 21:29:55'),
       (419, 43, 'id', '主键', 'int', 'Long', 'id', '1', '1', '0', '0', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin',
        '2025-11-30 16:52:26', '', '2025-12-03 19:53:32'),
       (420, 43, 'user_id', '关联用户ID', 'int', 'Long', 'userId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '',
        2, 'admin', '2025-11-30 16:52:26', '', '2025-12-03 19:53:32'),
       (421, 43, 'smoking_status', '吸烟状态', 'enum(\'从不吸烟\',\'既往吸烟\',\'被动吸烟\',\'当前吸烟\')', 'String',
        'smokingStatus', '0', '0', '0', '1', '1', '1', '0', 'EQ', 'select', 'smoking_status', 3, 'admin',
        '2025-11-30 16:52:26', '', '2025-12-03 19:53:32'),
       (422, 43, 'smoking_start_age', '开始吸烟年龄（岁）', 'int unsigned', 'String', 'smokingStartAge', '0', '0', '0',
        '1', '1', '1', '0', 'EQ', 'input', '', 4, 'admin', '2025-11-30 16:52:26', '', '2025-12-03 19:53:32'),
       (423, 43, 'daily_cigarettes', '每日吸烟量（根）', 'int unsigned', 'String', 'dailyCigarettes', '0', '0', '0', '1',
        '1', '1', '0', 'EQ', 'input', '', 5, 'admin', '2025-11-30 16:52:26', '', '2025-12-03 19:53:32'),
       (424, 43, 'smoking_duration', '吸烟年限（年）', 'int unsigned', 'String', 'smokingDuration', '0', '0', '0', '1',
        '1', '1', '0', 'EQ', 'input', '', 6, 'admin', '2025-11-30 16:52:26', '', '2025-12-03 19:53:32'),
       (425, 43, 'quit_smoking_attempt', '是否有戒烟尝试', 'enum(\'有\',\'无\')', 'String', 'quitSmokingAttempt', '0',
        '0', '0', '1', '1', '1', '0', 'EQ', 'select', 'quit_smoking_attempt', 7, 'admin', '2025-11-30 16:52:26', '',
        '2025-12-03 19:53:32'),
       (426, 43, 'passive_smoking_duration', '被动吸烟暴露年限（年）', 'int unsigned', 'String', 'passiveSmokingDuration',
        '0', '0', '0', '1', '1', '1', '0', 'EQ', 'input', '', 8, 'admin', '2025-11-30 16:52:26', '',
        '2025-12-03 19:53:32'),
       (427, 43, 'drinking_frequency', '饮酒频率', 'enum(\'从不饮酒\',\'偶尔饮酒\',\'每天饮酒\')', 'String',
        'drinkingFrequency', '0', '0', '0', '1', '1', '1', '0', 'EQ', 'select', 'drinking_frequency', 9, 'admin',
        '2025-11-30 16:52:26', '', '2025-12-03 19:53:32'),
       (428, 43, 'occasional_drinking_amount', '偶尔饮酒每次饮酒量（两）', 'decimal(4,2)', 'BigDecimal',
        'occasionalDrinkingAmount', '0', '0', '0', '1', '1', '1', '0', 'EQ', 'input', '', 10, 'admin',
        '2025-11-30 16:52:26', '', '2025-12-03 19:53:32'),
       (429, 43, 'daily_drinking_amount', '每天饮酒每次饮酒量（两）', 'decimal(4,2)', 'BigDecimal', 'dailyDrinkingAmount',
        '0', '0', '0', '1', '1', '1', '0', 'EQ', 'input', '', 11, 'admin', '2025-11-30 16:52:26', '',
        '2025-12-03 19:53:32'),
       (430, 43, 'drinking_history_years', '饮酒史（年）', 'int unsigned', 'String', 'drinkingHistoryYears', '0', '0',
        '0', '1', '1', '1', '0', 'EQ', 'input', '', 12, 'admin', '2025-11-30 16:52:26', '', '2025-12-03 19:53:32'),
       (431, 43, 'sleep_duration', '睡眠时长', 'enum(\'8小时及以上\',\'6-8小时\',\'4-6小时\',\'不到4小时\')', 'String',
        'sleepDuration', '0', '0', '0', '1', '1', '1', '0', 'EQ', 'select', 'sleep_duration', 13, 'admin',
        '2025-11-30 16:52:26', '', '2025-12-03 19:53:32'),
       (432, 43, 'sleep_satisfaction', '对睡眠质量是否满意', 'enum(\'满意\',\'不满意\')', 'String', 'sleepSatisfaction',
        '0', '0', '0', '1', '1', '1', '0', 'EQ', 'select', 'sleep_satisfaction', 14, 'admin', '2025-11-30 16:52:26', '',
        '2025-12-03 19:53:32'),
       (433, 43, 'sleep_issues', '影响睡眠的主要因素',
        'set(\'高原缺氧\',\'环境噪音\',\'夜间排尿频繁\',\'身体疼痛\',\'焦虑/抑郁\',\'很难入睡\',\'容易惊醒\',\'睡眠表浅\',\'生物节律紊乱\',\'其他\')',
        'String', 'sleepIssues', '0', '0', '0', '1', '1', '1', '0', 'EQ', 'checkbox', 'sleep_issues', 15, 'admin',
        '2025-11-30 16:52:26', '', '2025-12-03 19:53:32'),
       (434, 43, 'sleep_issues_other', '影响睡眠因素-其他', 'varchar(100)', 'String', 'sleepIssuesOther', '0', '0', '0',
        '1', '1', '1', '0', 'EQ', 'input', '', 16, 'admin', '2025-11-30 16:52:26', '', '2025-12-03 19:53:32'),
       (435, 43, 'exercise_types', '常进行的身体活动类型',
        'set(\'散步/快走（低强度）\',\'家务（中强度）\',\'广场舞/健身操（中强度）\',\'柔韧性拉伸（如拉筋、瑜伽）（中强度）\',\'骑自行车（中强度）\',\'太极拳/八段锦/气功（中强度）\',\'骑马（高强度）\',\'器械训练（高强度）\',\'游泳（高强度）\',\'其他\')',
        'String', 'exerciseTypes', '0', '0', '0', '1', '1', '1', '0', 'EQ', 'checkbox', 'exercise_types', 17, 'admin',
        '2025-11-30 16:52:26', '', '2025-12-03 19:53:32'),
       (436, 43, 'exercise_types_other', '身体活动类型-其他', 'varchar(100)', 'String', 'exerciseTypesOther', '0', '0',
        '0', '1', '1', '1', '0', 'EQ', 'input', '', 18, 'admin', '2025-11-30 16:52:26', '', '2025-12-03 19:53:32'),
       (437, 43, 'exercise_frequency', '每周身体活动情况',
        'set(\'每天≥30分钟，每周≥5次身体活动\',\'每天＜30分钟\',\'每周＜5次身体活动\',\'久坐\')', 'String',
        'exerciseFrequency', '0', '0', '0', '1', '1', '1', '0', 'EQ', 'checkbox', 'exercise_frequency', 19, 'admin',
        '2025-11-30 16:52:26', '', '2025-12-03 19:53:32'),
       (438, 43, 'sedentary_duration', '每天久坐或卧躺累计时间', 'enum(\'＜4小时\',\'4-8小时\',\'＞8小时\')', 'String',
        'sedentaryDuration', '0', '0', '0', '1', '1', '1', '0', 'EQ', 'select', 'sedentary_duration', 20, 'admin',
        '2025-11-30 16:52:26', '', '2025-12-03 19:53:32'),
       (439, 43, 'sedentary_activities', '久坐时常做的事情',
        'set(\'看电视/听广播\',\'玩手机（看小说/刷视频/打游戏）\',\'静躺/坐聊天\',\'做手工\',\'打麻将/打牌\',\'其他\')',
        'String', 'sedentaryActivities', '0', '0', '0', '1', '1', '1', '0', 'EQ', 'checkbox', 'sedentary_activities',
        21, 'admin', '2025-11-30 16:52:26', '', '2025-12-03 19:53:32'),
       (440, 43, 'sedentary_activities_other', '久坐活动-其他', 'varchar(100)', 'String', 'sedentaryActivitiesOther',
        '0', '0', '0', '1', '1', '1', '0', 'EQ', 'input', '', 22, 'admin', '2025-11-30 16:52:26', '',
        '2025-12-03 19:53:32'),
       (441, 43, 'created_at', '创建时间', 'datetime', 'Date', 'createdAt', '0', '0', '0', '0', '0', '1', '0', 'EQ',
        'datetime', '', 23, 'admin', '2025-11-30 16:52:26', '', '2025-12-03 19:53:32'),
       (442, 43, 'updated_at', '更新时间', 'datetime', 'Date', 'updatedAt', '0', '0', '0', '0', '0', '0', '0', 'EQ',
        'datetime', '', 24, 'admin', '2025-11-30 16:52:26', '', '2025-12-03 19:53:32'),
       (443, 44, 'id', '主键', 'int', 'Long', 'id', '1', '1', '0', '0', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin',
        '2025-11-30 16:52:29', '', '2025-12-03 19:41:38'),
       (444, 44, 'user_id', '关联用户ID', 'int', 'Long', 'userId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '',
        2, 'admin', '2025-11-30 16:52:29', '', '2025-12-03 19:41:38'),
       (445, 44, 'has_hypertension', '是否有高血压', 'enum(\'是\',\'否/不清楚\')', 'String', 'hasHypertension', '0',
        '0', '0', '1', '1', '1', '1', 'EQ', 'select', 'has_hypertension', 3, 'admin', '2025-11-30 16:52:29', '',
        '2025-12-03 19:41:38'),
       (446, 44, 'hypertension_years', '高血压确诊几年', 'int unsigned', 'String', 'hypertensionYears', '0', '0', '0',
        '1', '1', '1', '1', 'EQ', 'input', '', 4, 'admin', '2025-11-30 16:52:29', '', '2025-12-03 19:41:38'),
       (447, 44, 'hypertension_complication', '高血压有无并发症', 'enum(\'有\',\'无\',\'不清楚\')', 'String',
        'hypertensionComplication', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'select', 'hypertension_complication', 5,
        'admin', '2025-11-30 16:52:29', '', '2025-12-03 19:41:38'),
       (448, 44, 'hypertension_complication_types', '高血压并发症类型',
        'set(\'心血管并发症\',\'脑血管并发症\',\'肾血管并发症\',\'眼部并发症\',\'其他\')', 'String',
        'hypertensionComplicationTypes', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'checkbox',
        'hypertension_complication_types', 6, 'admin', '2025-11-30 16:52:29', '', '2025-12-03 19:41:38'),
       (449, 44, 'hypertension_complication_other', '高血压并发症-其他', 'varchar(100)', 'String',
        'hypertensionComplicationOther', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 7, 'admin',
        '2025-11-30 16:52:29', '', '2025-12-03 19:41:38'),
       (450, 44, 'has_diabetes', '是否有糖尿病', 'enum(\'是\',\'否/不清楚\')', 'String', 'hasDiabetes', '0', '0', '0',
        '1', '1', '1', '1', 'EQ', 'select', 'has_diabetes', 8, 'admin', '2025-11-30 16:52:29', '',
        '2025-12-03 19:41:38'),
       (451, 44, 'diabetes_years', '糖尿病确诊几年', 'int unsigned', 'String', 'diabetesYears', '0', '0', '0', '1', '1',
        '1', '1', 'EQ', 'input', '', 9, 'admin', '2025-11-30 16:52:29', '', '2025-12-03 19:41:38'),
       (452, 44, 'diabetes_complication', '糖尿病有无并发症', 'enum(\'有\',\'无\')', 'String', 'diabetesComplication',
        '0', '0', '0', '1', '1', '1', '1', 'EQ', 'select', 'hypertension_complication', 10, 'admin',
        '2025-11-30 16:52:29', '', '2025-12-03 19:41:38'),
       (453, 44, 'diabetes_complication_types', '糖尿病并发症类型',
        'set(\'糖尿病足并发症\',\'酮症酸中毒并发症\',\'低血糖并发症\',\'眼部并发症\',\'心脑血管并发症\',\'肾血管并发症\',\'糖尿病神经系统病变\',\'其他\')',
        'String', 'diabetesComplicationTypes', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'checkbox',
        'hypertension_complication_types', 11, 'admin', '2025-11-30 16:52:29', '', '2025-12-03 19:41:38'),
       (454, 44, 'diabetes_complication_other', '糖尿病并发症-其他', 'varchar(100)', 'String',
        'diabetesComplicationOther', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 12, 'admin',
        '2025-11-30 16:52:29', '', '2025-12-03 19:41:38'),
       (455, 44, 'hba1c_diabetes', '糖化血红蛋白≥6.5%是否确诊糖尿病', 'enum(\'是\',\'否/不清楚\')', 'String',
        'hba1cDiabetes', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'select', 'hba1c_diabetes', 13, 'admin',
        '2025-11-30 16:52:29', '', '2025-12-03 19:41:38'),
       (456, 44, 'hba1c_years', '糖化血红蛋白确诊糖尿病几年', 'int unsigned', 'String', 'hba1cYears', '0', '0', '0',
        '1', '1', '1', '1', 'EQ', 'input', '', 14, 'admin', '2025-11-30 16:52:29', '', '2025-12-03 19:41:38'),
       (457, 44, 'hba1c_complication', '糖化血红蛋白糖尿病有无并发症', 'enum(\'有\',\'无\')', 'String',
        'hba1cComplication', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'select', 'hba1c_complication', 15, 'admin',
        '2025-11-30 16:52:29', '', '2025-12-03 19:41:38'),
       (458, 44, 'hba1c_complication_types', '糖化血红蛋白糖尿病并发症类型',
        'set(\'糖尿病足并发症\',\'酮症酸中毒并发症\',\'低血糖并发症\',\'眼部并发症\',\'心脑血管并发症\',\'肾血管并发症\',\'糖尿病神经系统病变\',\'其他\')',
        'String', 'hba1cComplicationTypes', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'checkbox',
        'hba1c_complication_types', 16, 'admin', '2025-11-30 16:52:29', '', '2025-12-03 19:41:38'),
       (459, 44, 'hba1c_complication_other', '糖化血红蛋白糖尿病并发症-其他', 'varchar(100)', 'String',
        'hba1cComplicationOther', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 17, 'admin',
        '2025-11-30 16:52:29', '', '2025-12-03 19:41:38'),
       (460, 44, 'has_hyperlipidemia', '是否有高血脂', 'enum(\'是\',\'不清楚\')', 'String', 'hasHyperlipidemia', '0',
        '0', '0', '1', '1', '1', '1', 'EQ', 'select', 'has_hyperlipidemia', 18, 'admin', '2025-11-30 16:52:29', '',
        '2025-12-03 19:41:38'),
       (461, 44, 'hyperlipidemia_years', '高血脂确诊几年', 'int unsigned', 'String', 'hyperlipidemiaYears', '0', '0',
        '0', '1', '1', '1', '1', 'EQ', 'input', '', 19, 'admin', '2025-11-30 16:52:29', '', '2025-12-03 19:41:38'),
       (462, 44, 'hyperlipidemia_complication', '高血脂有无并发症', 'enum(\'有\',\'无\')', 'String',
        'hyperlipidemiaComplication', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'select', 'hyperlipidemia_complication',
        20, 'admin', '2025-11-30 16:52:29', '', '2025-12-03 19:41:38'),
       (463, 44, 'hyperlipidemia_complication_types', '高血脂并发症类型',
        'set(\'心血管并发症\',\'脑血管并发症\',\'脂肪肝\',\'血管性痴呆\',\'其他\')', 'String',
        'hyperlipidemiaComplicationTypes', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'checkbox',
        'hyperlipidemia_complication_types', 21, 'admin', '2025-11-30 16:52:29', '', '2025-12-03 19:41:38'),
       (464, 44, 'hyperlipidemia_complication_other', '高血脂并发症-其他', 'varchar(100)', 'String',
        'hyperlipidemiaComplicationOther', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 22, 'admin',
        '2025-11-30 16:52:29', '', '2025-12-03 19:41:38'),
       (465, 44, 'has_highland_diseases', '是否有高原常见病', 'enum(\'无\',\'有\')', 'String', 'hasHighlandDiseases',
        '0', '0', '1', '1', '1', '1', '1', 'EQ', 'select', 'has_highland_diseases', 23, 'admin', '2025-11-30 16:52:29',
        '', '2025-12-03 19:41:38'),
       (466, 44, 'highland_diseases', '高原常见病（可多选）',
        'set(\'冠心病\',\'红细胞增多症\',\'肺动脉高压\',\'贫血\',\'右心衰\',\'中风（缺血性中风、出血性中风）\',\'包虫病\',\'骨质疏松\',\'颈肩腰背疼痛\',\'大骨节病\',\'视力问题（白内障、青光眼）\',\'跌倒史\',\'睡眠障碍\',\'癌症\',\'低血压\')',
        'String', 'highlandDiseases', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'checkbox', 'highland_diseases', 24,
        'admin', '2025-11-30 16:52:29', '', '2025-12-03 19:41:38'),
       (467, 44, 'highland_diseases_other', '高原常见病-其他', 'varchar(100)', 'String', 'highlandDiseasesOther', '0',
        '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 25, 'admin', '2025-11-30 16:52:29', '', '2025-12-03 19:41:38'),
       (468, 44, 'highland_treatment_status', '高原病是否接受正规治疗', 'enum(\'药物\',\'手术\',\'未治疗\')', 'String',
        'highlandTreatmentStatus', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'select', 'highland_treatment_status', 26,
        'admin', '2025-11-30 16:52:29', '', '2025-12-03 19:41:38'),
       (469, 44, 'long_term_medications', '长期服用的药物或保健品',
        'set(\'降血压药\',\'中药\',\'藏药\',\'降血糖药\',\'降血脂药\',\'抗心绞痛药\',\'止痛药\',\'镇静催眠药\',\'抗精神病药\',\'抗抑郁药\',\'抗帕金森药\',\'抗阿兹海默症药\',\'解热镇痛抗炎药\',\'抗痛风药\',\'抗肿瘤药\',\'维生素或微量元素补充剂等营养补充产品\',\'鱼油、卵磷脂等功能保健食品\',\'褪黑素等助眠剂\',\'中药或藏药等药食同源保健品\',\'其他\')',
        'String', 'longTermMedications', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'checkbox', 'long_term_medications',
        27, 'admin', '2025-11-30 16:52:29', '', '2025-12-03 19:41:38'),
       (470, 44, 'long_term_medications_other', '长期用药-其他', 'varchar(100)', 'String', 'longTermMedicationsOther',
        '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 28, 'admin', '2025-11-30 16:52:29', '',
        '2025-12-03 19:41:38'),
       (471, 44, 'analgesic_type', '服用的止痛药类型', 'set(\'西药类\',\'中药、藏药类\',\'中枢止痛药\')', 'String',
        'analgesicType', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'checkbox', 'analgesic_type', 29, 'admin',
        '2025-11-30 16:52:29', '', '2025-12-03 19:41:38'),
       (472, 44, 'central_analgesics', '服用的中枢止痛药',
        'set(\'吗啡\',\'杜冷丁\',\'哌替啶\',\'纳洛酮\',\'美沙酮\',\'喷他佐辛\',\'其他\')', 'String',
        'centralAnalgesics', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'checkbox', 'central_analgesics', 30, 'admin',
        '2025-11-30 16:52:29', '', '2025-12-03 19:41:38'),
       (473, 44, 'central_analgesics_other', '中枢止痛药-其他', 'varchar(100)', 'String', 'centralAnalgesicsOther', '0',
        '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 31, 'admin', '2025-11-30 16:52:29', '', '2025-12-03 19:41:38'),
       (474, 44, 'antipyretic_analgesics', '具体服用的解热镇痛抗炎药',
        'set(\'阿司匹林\',\'布洛芬（又称美林、芬必得）\',\'双氯芬酸\',\'贝诺脂\',\'吲哚美辛\',\'扑热息痛（对乙酰氨基酚）\',\'美洛昔康\',\'普奈生\',\'糖皮质激素类\',\'其他\')',
        'String', 'antipyreticAnalgesics', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'checkbox',
        'antipyretic_analgesics', 32, 'admin', '2025-11-30 16:52:29', '', '2025-12-03 19:41:38'),
       (475, 44, 'antipyretic_analgesics_other', '解热镇痛抗炎药-其他', 'varchar(100)', 'String',
        'antipyreticAnalgesicsOther', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 33, 'admin',
        '2025-11-30 16:52:29', '', '2025-12-03 19:41:38'),
       (476, 44, 'chronic_control_measures', '慢性疾病控制措施',
        'set(\'规律服药\',\'限制饮食（低盐低糖低脂饮食）\',\'定期复查\',\'改善不良生活习惯（如少吃多动）\',\'无措施\')',
        'String', 'chronicControlMeasures', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'checkbox',
        'chronic_control_measures', 34, 'admin', '2025-11-30 16:52:29', '', '2025-12-03 19:41:38'),
       (477, 44, 'created_at', '创建时间', 'datetime', 'Date', 'createdAt', '0', '0', '0', '0', '0', '1', '0', 'EQ',
        'datetime', '', 35, 'admin', '2025-11-30 16:52:29', '', '2025-12-03 19:41:38'),
       (478, 44, 'updated_at', '更新时间', 'datetime', 'Date', 'updatedAt', '0', '0', '0', '0', '0', '0', '0', 'EQ',
        'datetime', '', 36, 'admin', '2025-11-30 16:52:29', '', '2025-12-03 19:41:38'),
       (479, 45, 'id', '主键', 'int', 'Long', 'id', '1', '1', '0', '0', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin',
        '2025-12-03 18:15:09', '', '2025-12-03 18:16:39'),
       (480, 45, 'user_id', '关联用户ID', 'int', 'Long', 'userId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '',
        2, 'admin', '2025-12-03 18:15:09', '', '2025-12-03 18:16:39'),
       (481, 45, 'height_m', '身高（米）', 'decimal(3,2)', 'BigDecimal', 'heightM', '0', '0', '1', '1', '1', '1', '0',
        'EQ', 'input', '', 3, 'admin', '2025-12-03 18:15:09', '', '2025-12-03 18:16:39'),
       (482, 45, 'weight_kg', '体重（公斤）', 'decimal(5,2)', 'BigDecimal', 'weightKg', '0', '0', '1', '1', '1', '1', '0',
        'EQ', 'input', '', 4, 'admin', '2025-12-03 18:15:09', '', '2025-12-03 18:16:39'),
       (483, 45, 'bmi', 'BMI=体重/(身高*身高)', 'decimal(4,2)', 'BigDecimal', 'bmi', '0', '0', '0', '0', '0', '1', '0',
        'EQ', 'input', '', 5, 'admin', '2025-12-03 18:15:09', '', '2025-12-03 18:16:39'),
       (484, 45, 'obesity_screening', '自动筛查肥胖(kg/m²)', 'varchar(10)', 'String', 'obesityScreening', '0', '0', '0',
        '0', '0', '1', '0', 'EQ', 'input', '', 6, 'admin', '2025-12-03 18:15:09', '', '2025-12-03 18:16:39'),
       (485, 45, 'created_at', '创建时间', 'datetime', 'Date', 'createdAt', '0', '0', '0', '0', '0', '1', '0', 'EQ',
        'datetime', '', 7, 'admin', '2025-12-03 18:15:09', '', '2025-12-03 18:16:39'),
       (486, 45, 'updated_at', '更新时间', 'datetime', 'Date', 'updatedAt', '0', '0', '0', '0', '0', '0', '0', 'EQ',
        'datetime', '', 8, 'admin', '2025-12-03 18:15:09', '', '2025-12-03 18:16:39');
/*!40000 ALTER TABLE `gen_table_column` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `qrtz_blob_triggers`
--

DROP TABLE IF EXISTS `qrtz_blob_triggers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `qrtz_blob_triggers`
(
    `sched_name`    varchar(120) NOT NULL COMMENT '调度名称',
    `trigger_name`  varchar(200) NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
    `trigger_group` varchar(200) NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
    `blob_data`     blob COMMENT '存放持久化Trigger对象',
    PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`),
    CONSTRAINT `qrtz_blob_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Blob类型的触发器表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qrtz_blob_triggers`
--

LOCK
TABLES `qrtz_blob_triggers` WRITE;
/*!40000 ALTER TABLE `qrtz_blob_triggers` DISABLE KEYS */;
/*!40000 ALTER TABLE `qrtz_blob_triggers` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `qrtz_calendars`
--

DROP TABLE IF EXISTS `qrtz_calendars`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `qrtz_calendars`
(
    `sched_name`    varchar(120) NOT NULL COMMENT '调度名称',
    `calendar_name` varchar(200) NOT NULL COMMENT '日历名称',
    `calendar`      blob         NOT NULL COMMENT '存放持久化calendar对象',
    PRIMARY KEY (`sched_name`, `calendar_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='日历信息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qrtz_calendars`
--

LOCK
TABLES `qrtz_calendars` WRITE;
/*!40000 ALTER TABLE `qrtz_calendars` DISABLE KEYS */;
/*!40000 ALTER TABLE `qrtz_calendars` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `qrtz_cron_triggers`
--

DROP TABLE IF EXISTS `qrtz_cron_triggers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `qrtz_cron_triggers`
(
    `sched_name`      varchar(120) NOT NULL COMMENT '调度名称',
    `trigger_name`    varchar(200) NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
    `trigger_group`   varchar(200) NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
    `cron_expression` varchar(200) NOT NULL COMMENT 'cron表达式',
    `time_zone_id`    varchar(80) DEFAULT NULL COMMENT '时区',
    PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`),
    CONSTRAINT `qrtz_cron_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Cron类型的触发器表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qrtz_cron_triggers`
--

LOCK
TABLES `qrtz_cron_triggers` WRITE;
/*!40000 ALTER TABLE `qrtz_cron_triggers` DISABLE KEYS */;
/*!40000 ALTER TABLE `qrtz_cron_triggers` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `qrtz_fired_triggers`
--

DROP TABLE IF EXISTS `qrtz_fired_triggers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `qrtz_fired_triggers`
(
    `sched_name`        varchar(120) NOT NULL COMMENT '调度名称',
    `entry_id`          varchar(95)  NOT NULL COMMENT '调度器实例id',
    `trigger_name`      varchar(200) NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
    `trigger_group`     varchar(200) NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
    `instance_name`     varchar(200) NOT NULL COMMENT '调度器实例名',
    `fired_time`        bigint       NOT NULL COMMENT '触发的时间',
    `sched_time`        bigint       NOT NULL COMMENT '定时器制定的时间',
    `priority`          int          NOT NULL COMMENT '优先级',
    `state`             varchar(16)  NOT NULL COMMENT '状态',
    `job_name`          varchar(200) DEFAULT NULL COMMENT '任务名称',
    `job_group`         varchar(200) DEFAULT NULL COMMENT '任务组名',
    `is_nonconcurrent`  varchar(1)   DEFAULT NULL COMMENT '是否并发',
    `requests_recovery` varchar(1)   DEFAULT NULL COMMENT '是否接受恢复执行',
    PRIMARY KEY (`sched_name`, `entry_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='已触发的触发器表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qrtz_fired_triggers`
--

LOCK
TABLES `qrtz_fired_triggers` WRITE;
/*!40000 ALTER TABLE `qrtz_fired_triggers` DISABLE KEYS */;
/*!40000 ALTER TABLE `qrtz_fired_triggers` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `qrtz_job_details`
--

DROP TABLE IF EXISTS `qrtz_job_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `qrtz_job_details`
(
    `sched_name`        varchar(120) NOT NULL COMMENT '调度名称',
    `job_name`          varchar(200) NOT NULL COMMENT '任务名称',
    `job_group`         varchar(200) NOT NULL COMMENT '任务组名',
    `description`       varchar(250) DEFAULT NULL COMMENT '相关介绍',
    `job_class_name`    varchar(250) NOT NULL COMMENT '执行任务类名称',
    `is_durable`        varchar(1)   NOT NULL COMMENT '是否持久化',
    `is_nonconcurrent`  varchar(1)   NOT NULL COMMENT '是否并发',
    `is_update_data`    varchar(1)   NOT NULL COMMENT '是否更新数据',
    `requests_recovery` varchar(1)   NOT NULL COMMENT '是否接受恢复执行',
    `job_data`          blob COMMENT '存放持久化job对象',
    PRIMARY KEY (`sched_name`, `job_name`, `job_group`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='任务详细信息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qrtz_job_details`
--

LOCK
TABLES `qrtz_job_details` WRITE;
/*!40000 ALTER TABLE `qrtz_job_details` DISABLE KEYS */;
/*!40000 ALTER TABLE `qrtz_job_details` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `qrtz_locks`
--

DROP TABLE IF EXISTS `qrtz_locks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `qrtz_locks`
(
    `sched_name` varchar(120) NOT NULL COMMENT '调度名称',
    `lock_name`  varchar(40)  NOT NULL COMMENT '悲观锁名称',
    PRIMARY KEY (`sched_name`, `lock_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='存储的悲观锁信息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qrtz_locks`
--

LOCK
TABLES `qrtz_locks` WRITE;
/*!40000 ALTER TABLE `qrtz_locks` DISABLE KEYS */;
/*!40000 ALTER TABLE `qrtz_locks` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `qrtz_paused_trigger_grps`
--

DROP TABLE IF EXISTS `qrtz_paused_trigger_grps`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `qrtz_paused_trigger_grps`
(
    `sched_name`    varchar(120) NOT NULL COMMENT '调度名称',
    `trigger_group` varchar(200) NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
    PRIMARY KEY (`sched_name`, `trigger_group`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='暂停的触发器表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qrtz_paused_trigger_grps`
--

LOCK
TABLES `qrtz_paused_trigger_grps` WRITE;
/*!40000 ALTER TABLE `qrtz_paused_trigger_grps` DISABLE KEYS */;
/*!40000 ALTER TABLE `qrtz_paused_trigger_grps` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `qrtz_scheduler_state`
--

DROP TABLE IF EXISTS `qrtz_scheduler_state`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `qrtz_scheduler_state`
(
    `sched_name`        varchar(120) NOT NULL COMMENT '调度名称',
    `instance_name`     varchar(200) NOT NULL COMMENT '实例名称',
    `last_checkin_time` bigint       NOT NULL COMMENT '上次检查时间',
    `checkin_interval`  bigint       NOT NULL COMMENT '检查间隔时间',
    PRIMARY KEY (`sched_name`, `instance_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='调度器状态表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qrtz_scheduler_state`
--

LOCK
TABLES `qrtz_scheduler_state` WRITE;
/*!40000 ALTER TABLE `qrtz_scheduler_state` DISABLE KEYS */;
/*!40000 ALTER TABLE `qrtz_scheduler_state` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `qrtz_simple_triggers`
--

DROP TABLE IF EXISTS `qrtz_simple_triggers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `qrtz_simple_triggers`
(
    `sched_name`      varchar(120) NOT NULL COMMENT '调度名称',
    `trigger_name`    varchar(200) NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
    `trigger_group`   varchar(200) NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
    `repeat_count`    bigint       NOT NULL COMMENT '重复的次数统计',
    `repeat_interval` bigint       NOT NULL COMMENT '重复的间隔时间',
    `times_triggered` bigint       NOT NULL COMMENT '已经触发的次数',
    PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`),
    CONSTRAINT `qrtz_simple_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='简单触发器的信息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qrtz_simple_triggers`
--

LOCK
TABLES `qrtz_simple_triggers` WRITE;
/*!40000 ALTER TABLE `qrtz_simple_triggers` DISABLE KEYS */;
/*!40000 ALTER TABLE `qrtz_simple_triggers` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `qrtz_simprop_triggers`
--

DROP TABLE IF EXISTS `qrtz_simprop_triggers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `qrtz_simprop_triggers`
(
    `sched_name`    varchar(120) NOT NULL COMMENT '调度名称',
    `trigger_name`  varchar(200) NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
    `trigger_group` varchar(200) NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
    `str_prop_1`    varchar(512)   DEFAULT NULL COMMENT 'String类型的trigger的第一个参数',
    `str_prop_2`    varchar(512)   DEFAULT NULL COMMENT 'String类型的trigger的第二个参数',
    `str_prop_3`    varchar(512)   DEFAULT NULL COMMENT 'String类型的trigger的第三个参数',
    `int_prop_1`    int            DEFAULT NULL COMMENT 'int类型的trigger的第一个参数',
    `int_prop_2`    int            DEFAULT NULL COMMENT 'int类型的trigger的第二个参数',
    `long_prop_1`   bigint         DEFAULT NULL COMMENT 'long类型的trigger的第一个参数',
    `long_prop_2`   bigint         DEFAULT NULL COMMENT 'long类型的trigger的第二个参数',
    `dec_prop_1`    decimal(13, 4) DEFAULT NULL COMMENT 'decimal类型的trigger的第一个参数',
    `dec_prop_2`    decimal(13, 4) DEFAULT NULL COMMENT 'decimal类型的trigger的第二个参数',
    `bool_prop_1`   varchar(1)     DEFAULT NULL COMMENT 'Boolean类型的trigger的第一个参数',
    `bool_prop_2`   varchar(1)     DEFAULT NULL COMMENT 'Boolean类型的trigger的第二个参数',
    PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`),
    CONSTRAINT `qrtz_simprop_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='同步机制的行锁表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qrtz_simprop_triggers`
--

LOCK
TABLES `qrtz_simprop_triggers` WRITE;
/*!40000 ALTER TABLE `qrtz_simprop_triggers` DISABLE KEYS */;
/*!40000 ALTER TABLE `qrtz_simprop_triggers` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `qrtz_triggers`
--

DROP TABLE IF EXISTS `qrtz_triggers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `qrtz_triggers`
(
    `sched_name`     varchar(120) NOT NULL COMMENT '调度名称',
    `trigger_name`   varchar(200) NOT NULL COMMENT '触发器的名字',
    `trigger_group`  varchar(200) NOT NULL COMMENT '触发器所属组的名字',
    `job_name`       varchar(200) NOT NULL COMMENT 'qrtz_job_details表job_name的外键',
    `job_group`      varchar(200) NOT NULL COMMENT 'qrtz_job_details表job_group的外键',
    `description`    varchar(250) DEFAULT NULL COMMENT '相关介绍',
    `next_fire_time` bigint       DEFAULT NULL COMMENT '上一次触发时间（毫秒）',
    `prev_fire_time` bigint       DEFAULT NULL COMMENT '下一次触发时间（默认为-1表示不触发）',
    `priority`       int          DEFAULT NULL COMMENT '优先级',
    `trigger_state`  varchar(16)  NOT NULL COMMENT '触发器状态',
    `trigger_type`   varchar(8)   NOT NULL COMMENT '触发器的类型',
    `start_time`     bigint       NOT NULL COMMENT '开始时间',
    `end_time`       bigint       DEFAULT NULL COMMENT '结束时间',
    `calendar_name`  varchar(200) DEFAULT NULL COMMENT '日程表名称',
    `misfire_instr`  smallint     DEFAULT NULL COMMENT '补偿执行的策略',
    `job_data`       blob COMMENT '存放持久化job对象',
    PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`),
    KEY              `sched_name` (`sched_name`,`job_name`,`job_group`),
    CONSTRAINT `qrtz_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `job_name`, `job_group`) REFERENCES `qrtz_job_details` (`sched_name`, `job_name`, `job_group`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='触发器详细信息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qrtz_triggers`
--

LOCK
TABLES `qrtz_triggers` WRITE;
/*!40000 ALTER TABLE `qrtz_triggers` DISABLE KEYS */;
/*!40000 ALTER TABLE `qrtz_triggers` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `sys_config`
--

DROP TABLE IF EXISTS `sys_config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_config`
(
    `config_id`    int NOT NULL AUTO_INCREMENT COMMENT '参数主键',
    `config_name`  varchar(100) DEFAULT '' COMMENT '参数名称',
    `config_key`   varchar(100) DEFAULT '' COMMENT '参数键名',
    `config_value` varchar(500) DEFAULT '' COMMENT '参数键值',
    `config_type`  char(1)      DEFAULT 'N' COMMENT '系统内置（Y是 N否）',
    `create_by`    varchar(64)  DEFAULT '' COMMENT '创建者',
    `create_time`  datetime     DEFAULT NULL COMMENT '创建时间',
    `update_by`    varchar(64)  DEFAULT '' COMMENT '更新者',
    `update_time`  datetime     DEFAULT NULL COMMENT '更新时间',
    `remark`       varchar(500) DEFAULT NULL COMMENT '备注',
    PRIMARY KEY (`config_id`)
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='参数配置表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_config`
--

LOCK
TABLES `sys_config` WRITE;
/*!40000 ALTER TABLE `sys_config` DISABLE KEYS */;
INSERT INTO `sys_config`
VALUES (1, '主框架页-默认皮肤样式名称', 'sys.index.skinName', 'skin-blue', 'Y', 'admin', '2025-11-30 14:50:32', '',
        NULL, '蓝色 skin-blue、绿色 skin-green、紫色 skin-purple、红色 skin-red、黄色 skin-yellow'),
       (2, '用户管理-账号初始密码', 'sys.user.initPassword', '123456', 'Y', 'admin', '2025-11-30 14:50:32', '', NULL,
        '初始化密码 123456'),
       (3, '主框架页-侧边栏主题', 'sys.index.sideTheme', 'theme-dark', 'Y', 'admin', '2025-11-30 14:50:32', '', NULL,
        '深色主题theme-dark，浅色主题theme-light'),
       (4, '账号自助-验证码开关', 'sys.account.captchaEnabled', 'true', 'Y', 'admin', '2025-11-30 14:50:32', '', NULL,
        '是否开启验证码功能（true开启，false关闭）'),
       (5, '账号自助-是否开启用户注册功能', 'sys.account.registerUser', 'false', 'Y', 'admin', '2025-11-30 14:50:32',
        '', NULL, '是否开启注册用户功能（true开启，false关闭）'),
       (6, '用户登录-黑名单列表', 'sys.login.blackIPList', '', 'Y', 'admin', '2025-11-30 14:50:32', '', NULL,
        '设置登录IP黑名单限制，多个匹配项以;分隔，支持匹配（*通配、网段）'),
       (7, '用户管理-初始密码修改策略', 'sys.account.initPasswordModify', '1', 'Y', 'admin', '2025-11-30 14:50:32', '',
        NULL, '0：初始密码修改策略关闭，没有任何提示，1：提醒用户，如果未修改初始密码，则在登录时就会提醒修改密码对话框'),
       (8, '用户管理-账号密码更新周期', 'sys.account.passwordValidateDays', '0', 'Y', 'admin', '2025-11-30 14:50:32',
        '', NULL,
        '密码更新周期（填写数字，数据初始化值为0不限制，若修改必须为大于0小于365的正整数），如果超过这个周期登录系统时，则在登录时就会提醒修改密码对话框');
/*!40000 ALTER TABLE `sys_config` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `sys_dept`
--

DROP TABLE IF EXISTS `sys_dept`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_dept`
(
    `dept_id`     bigint NOT NULL AUTO_INCREMENT COMMENT '部门id',
    `parent_id`   bigint      DEFAULT '0' COMMENT '父部门id',
    `ancestors`   varchar(50) DEFAULT '' COMMENT '祖级列表',
    `dept_name`   varchar(30) DEFAULT '' COMMENT '部门名称',
    `order_num`   int         DEFAULT '0' COMMENT '显示顺序',
    `leader`      varchar(20) DEFAULT NULL COMMENT '负责人',
    `phone`       varchar(11) DEFAULT NULL COMMENT '联系电话',
    `email`       varchar(50) DEFAULT NULL COMMENT '邮箱',
    `status`      char(1)     DEFAULT '0' COMMENT '部门状态（0正常 1停用）',
    `del_flag`    char(1)     DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
    `create_by`   varchar(64) DEFAULT '' COMMENT '创建者',
    `create_time` datetime    DEFAULT NULL COMMENT '创建时间',
    `update_by`   varchar(64) DEFAULT '' COMMENT '更新者',
    `update_time` datetime    DEFAULT NULL COMMENT '更新时间',
    PRIMARY KEY (`dept_id`)
) ENGINE=InnoDB AUTO_INCREMENT=200 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='部门表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_dept`
--

LOCK
TABLES `sys_dept` WRITE;
/*!40000 ALTER TABLE `sys_dept` DISABLE KEYS */;
INSERT INTO `sys_dept`
VALUES (100, 0, '0', '若依科技', 0, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2025-11-30 14:50:30', '',
        NULL),
       (101, 100, '0,100', '深圳总公司', 1, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin',
        '2025-11-30 14:50:30', '', NULL),
       (102, 100, '0,100', '长沙分公司', 2, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin',
        '2025-11-30 14:50:30', '', NULL),
       (103, 101, '0,100,101', '研发部门', 1, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin',
        '2025-11-30 14:50:30', '', NULL),
       (104, 101, '0,100,101', '市场部门', 2, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin',
        '2025-11-30 14:50:30', '', NULL),
       (105, 101, '0,100,101', '测试部门', 3, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin',
        '2025-11-30 14:50:30', '', NULL),
       (106, 101, '0,100,101', '财务部门', 4, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin',
        '2025-11-30 14:50:30', '', NULL),
       (107, 101, '0,100,101', '运维部门', 5, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin',
        '2025-11-30 14:50:30', '', NULL),
       (108, 102, '0,100,102', '市场部门', 1, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin',
        '2025-11-30 14:50:30', '', NULL),
       (109, 102, '0,100,102', '财务部门', 2, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin',
        '2025-11-30 14:50:30', '', NULL);
/*!40000 ALTER TABLE `sys_dept` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `sys_dict_data`
--

DROP TABLE IF EXISTS `sys_dict_data`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_dict_data`
(
    `dict_code`   bigint NOT NULL AUTO_INCREMENT COMMENT '字典编码',
    `dict_sort`   int                                                           DEFAULT '0' COMMENT '字典排序',
    `dict_label`  varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '字典标签',
    `dict_value`  varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '字典键值',
    `dict_type`   varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '字典类型',
    `css_class`   varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '样式属性（其他样式扩展）',
    `list_class`  varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '表格回显样式',
    `is_default`  char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci      DEFAULT 'N' COMMENT '是否默认（Y是 N否）',
    `status`      char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci      DEFAULT '0' COMMENT '状态（0正常 1停用）',
    `create_by`   varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci  DEFAULT '' COMMENT '创建者',
    `create_time` datetime                                                      DEFAULT NULL COMMENT '创建时间',
    `update_by`   varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci  DEFAULT '' COMMENT '更新者',
    `update_time` datetime                                                      DEFAULT NULL COMMENT '更新时间',
    `remark`      varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '备注',
    PRIMARY KEY (`dict_code`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=307 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='字典数据表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_dict_data`
--

LOCK
TABLES `sys_dict_data` WRITE;
/*!40000 ALTER TABLE `sys_dict_data` DISABLE KEYS */;
INSERT INTO `sys_dict_data`
VALUES (1, 1, '男', '0', 'sys_user_sex', '', '', 'Y', '0', 'admin', '2025-09-19 18:36:18', '', NULL, '性别男'),
       (2, 2, '女', '1', 'sys_user_sex', '', '', 'N', '0', 'admin', '2025-09-19 18:36:18', '', NULL, '性别女'),
       (3, 3, '未知', '2', 'sys_user_sex', '', '', 'N', '0', 'admin', '2025-09-19 18:36:18', '', NULL, '性别未知'),
       (4, 1, '显示', '0', 'sys_show_hide', '', 'primary', 'Y', '0', 'admin', '2025-09-19 18:36:18', '', NULL,
        '显示菜单'),
       (5, 2, '隐藏', '1', 'sys_show_hide', '', 'danger', 'N', '0', 'admin', '2025-09-19 18:36:18', '', NULL,
        '隐藏菜单'),
       (6, 1, '正常', '0', 'sys_normal_disable', '', 'primary', 'Y', '0', 'admin', '2025-09-19 18:36:18', '', NULL,
        '正常状态'),
       (7, 2, '停用', '1', 'sys_normal_disable', '', 'danger', 'N', '0', 'admin', '2025-09-19 18:36:18', '', NULL,
        '停用状态'),
       (8, 1, '正常', '0', 'sys_job_status', '', 'primary', 'Y', '0', 'admin', '2025-09-19 18:36:18', '', NULL,
        '正常状态'),
       (9, 2, '暂停', '1', 'sys_job_status', '', 'danger', 'N', '0', 'admin', '2025-09-19 18:36:18', '', NULL,
        '停用状态'),
       (10, 1, '默认', 'DEFAULT', 'sys_job_group', '', '', 'Y', '0', 'admin', '2025-09-19 18:36:18', '', NULL,
        '默认分组'),
       (11, 2, '系统', 'SYSTEM', 'sys_job_group', '', '', 'N', '0', 'admin', '2025-09-19 18:36:18', '', NULL,
        '系统分组'),
       (12, 1, '是', 'Y', 'sys_yes_no', '', 'primary', 'Y', '0', 'admin', '2025-09-19 18:36:18', '', NULL,
        '系统默认是'),
       (13, 2, '否', 'N', 'sys_yes_no', '', 'danger', 'N', '0', 'admin', '2025-09-19 18:36:18', '', NULL, '系统默认否'),
       (14, 1, '通知', '1', 'sys_notice_type', '', 'warning', 'Y', '0', 'admin', '2025-09-19 18:36:18', '', NULL,
        '通知'),
       (15, 2, '公告', '2', 'sys_notice_type', '', 'success', 'N', '0', 'admin', '2025-09-19 18:36:18', '', NULL,
        '公告'),
       (16, 1, '正常', '0', 'sys_notice_status', '', 'primary', 'Y', '0', 'admin', '2025-09-19 18:36:18', '', NULL,
        '正常状态'),
       (17, 2, '关闭', '1', 'sys_notice_status', '', 'danger', 'N', '0', 'admin', '2025-09-19 18:36:18', '', NULL,
        '关闭状态'),
       (18, 99, '其他', '0', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2025-09-19 18:36:18', '', NULL,
        '其他操作'),
       (19, 1, '新增', '1', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2025-09-19 18:36:18', '', NULL,
        '新增操作'),
       (20, 2, '修改', '2', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2025-09-19 18:36:18', '', NULL,
        '修改操作'),
       (21, 3, '删除', '3', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2025-09-19 18:36:18', '', NULL,
        '删除操作'),
       (22, 4, '授权', '4', 'sys_oper_type', '', 'primary', 'N', '0', 'admin', '2025-09-19 18:36:18', '', NULL,
        '授权操作'),
       (23, 5, '导出', '5', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2025-09-19 18:36:18', '', NULL,
        '导出操作'),
       (24, 6, '导入', '6', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2025-09-19 18:36:18', '', NULL,
        '导入操作'),
       (25, 7, '强退', '7', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2025-09-19 18:36:18', '', NULL,
        '强退操作'),
       (26, 8, '生成代码', '8', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2025-09-19 18:36:18', '', NULL,
        '生成操作'),
       (27, 9, '清空数据', '9', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2025-09-19 18:36:18', '', NULL,
        '清空操作'),
       (28, 1, '成功', '0', 'sys_common_status', '', 'primary', 'N', '0', 'admin', '2025-09-19 18:36:18', '', NULL,
        '正常状态'),
       (29, 2, '失败', '1', 'sys_common_status', '', 'danger', 'N', '0', 'admin', '2025-09-19 18:36:18', '', NULL,
        '停用状态'),
       (100, 0, '单选', 'single', 'q_type', NULL, 'default', 'N', '0', 'admin', '2025-10-12 09:12:57', '', NULL, NULL),
       (101, 1, '多选', 'multi', 'q_type', NULL, 'default', 'N', '0', 'admin', '2025-10-12 09:13:11', '', NULL, NULL),
       (102, 2, '填空', 'fill', 'q_type', NULL, 'default', 'N', '0', 'admin', '2025-10-12 09:13:29', '', NULL, NULL),
       (103, 3, '主观评价', 'subjective', 'q_type', NULL, 'default', 'N', '0', 'admin', '2025-10-12 09:14:23', '', NULL,
        NULL),
       (104, 1, '简单', 'easy', 'difficulty_level', NULL, 'default', 'N', '0', 'admin', '2025-10-12 11:42:27', '', NULL,
        NULL),
       (105, 2, '中等', 'medium', 'difficulty_level', NULL, 'default', 'N', '0', 'admin', '2025-10-12 11:42:43', '',
        NULL, NULL),
       (106, 3, '困难', 'hard', 'difficulty_level', NULL, 'default', 'N', '0', 'admin', '2025-10-12 11:42:56', '', NULL,
        NULL),
       (107, 0, '志愿者', 'volunteer', 'role', NULL, 'default', 'N', '0', 'admin', '2025-10-12 12:36:14', '', NULL,
        NULL),
       (108, 1, '其他非被调查者', 'other', 'role', NULL, 'default', 'N', '0', 'admin', '2025-10-12 12:36:50', '', NULL,
        NULL),
       (109, 0, '是', 'Y', 'is_cohabiting', NULL, 'default', 'N', '0', 'admin', '2025-10-12 12:39:51', '', NULL, NULL),
       (110, 2, '否', 'N', 'is_cohabiting', NULL, 'default', 'N', '0', 'admin', '2025-10-12 12:40:02', '', NULL, NULL),
       (111, 0, '男', 'M', 'gender', NULL, 'default', 'N', '0', 'admin', '2025-10-12 12:48:11', '', NULL, NULL),
       (112, 1, '女', 'F', 'gender', NULL, 'default', 'N', '0', 'admin', '2025-10-12 12:48:19', '', NULL, NULL),
       (113, 3, '其他', 'O', 'gender', NULL, 'default', 'N', '0', 'admin', '2025-10-12 12:48:39', '', NULL, NULL),
       (114, 0, '小学', '小学', 'education_level', NULL, 'default', 'N', '0', 'admin', '2025-11-03 19:52:54', '', NULL,
        NULL),
       (115, 1, '初中', '初中', 'education_level', NULL, 'default', 'N', '0', 'admin', '2025-11-03 19:53:06', '', NULL,
        NULL),
       (116, 2, '高中/中专', '高中/中专', 'education_level', NULL, 'default', 'N', '0', 'admin', '2025-11-03 19:53:18',
        'admin', '2025-11-03 19:53:41', NULL),
       (117, 3, '大专', '大专', 'education_level', NULL, 'default', 'N', '0', 'admin', '2025-11-03 19:53:52', '', NULL,
        NULL),
       (118, 4, '本科', '本科', 'education_level', NULL, 'default', 'N', '0', 'admin', '2025-11-03 19:54:01', '', NULL,
        NULL),
       (119, 5, '硕士', '硕士', 'education_level', NULL, 'default', 'N', '0', 'admin', '2025-11-03 19:54:10', '', NULL,
        NULL),
       (120, 6, '博士', '博士', 'education_level', NULL, 'default', 'N', '0', 'admin', '2025-11-03 19:54:19', '', NULL,
        NULL),
       (121, 0, '未婚', '未婚', 'marital_status', NULL, 'default', 'N', '0', 'admin', '2025-11-03 19:55:53', '', NULL,
        NULL),
       (122, 1, '已婚', '已婚', 'marital_status', NULL, 'default', 'N', '0', 'admin', '2025-11-03 19:56:01', '', NULL,
        NULL),
       (123, 2, '离异', '离异', 'marital_status', NULL, 'default', 'N', '0', 'admin', '2025-11-03 19:56:10', '', NULL,
        NULL),
       (124, 3, '丧偶', '丧偶', 'marital_status', NULL, 'default', 'N', '0', 'admin', '2025-11-03 19:56:19', '', NULL,
        NULL),
       (125, 0, '城镇职工', '城镇职工', 'social_security', NULL, 'default', 'N', '0', 'admin', '2025-11-03 19:56:59',
        '', NULL, NULL),
       (126, 1, '城乡居民', '城乡居民', 'social_security', NULL, 'default', 'N', '0', 'admin', '2025-11-03 19:57:07',
        '', NULL, NULL),
       (127, 2, '新农合', '新农合', 'social_security', NULL, 'default', 'N', '0', 'admin', '2025-11-03 19:57:14',
        'admin', '2025-11-03 19:57:45', NULL),
       (128, 3, '商业保险', '商业保险', 'social_security', NULL, 'default', 'N', '0', 'admin', '2025-11-03 19:57:20',
        'admin', '2025-11-03 19:58:00', NULL),
       (129, 4, '无', '无', 'social_security', NULL, 'default', 'N', '0', 'admin', '2025-11-03 19:57:33', 'admin',
        '2025-11-03 19:58:04', NULL),
       (130, 0, '0没有收入', '0没有收入', 'annual_income', NULL, 'default', 'N', '0', 'admin', '2025-11-03 20:03:44',
        '', NULL, NULL),
       (131, 1, '少于2千元', '少于2千元', 'annual_income', NULL, 'default', 'N', '0', 'admin', '2025-11-03 20:03:58',
        '', NULL, NULL),
       (132, 2, '2千与5千之间', '2千与5千之间', 'annual_income', NULL, 'default', 'N', '0', 'admin',
        '2025-11-03 20:04:20', '', NULL, NULL),
       (133, 3, '5千与1万之间', '5千与1万之间', 'annual_income', NULL, 'default', 'N', '0', 'admin',
        '2025-11-03 20:04:36', '', NULL, NULL),
       (134, 4, '1万与2万之间', '1万与2万之间', 'annual_income', NULL, 'default', 'N', '0', 'admin',
        '2025-11-03 20:05:08', '', NULL, NULL),
       (135, 5, '2万与3万之间', '2万与3万之间', 'annual_income', NULL, 'default', 'N', '0', 'admin',
        '2025-11-03 20:05:21', '', NULL, NULL),
       (136, 6, '3万以上', '3万以上', 'annual_income', NULL, 'default', 'N', '0', 'admin', '2025-11-03 20:05:38',
        'admin', '2025-11-03 20:05:43', NULL),
       (137, 0, '农业', '农业', 'hukou_type', NULL, 'default', 'N', '0', 'admin', '2025-11-03 20:09:43', '', NULL,
        NULL),
       (138, 1, '非农业', '非农业', 'hukou_type', NULL, 'default', 'N', '0', 'admin', '2025-11-03 20:09:52', '', NULL,
        NULL),
       (139, 2, '居民', '居民', 'hukou_type', NULL, 'default', 'N', '0', 'admin', '2025-11-03 20:09:58', '', NULL,
        NULL),
       (140, 0, '健在', '健在', 'parent_status', NULL, 'default', 'N', '0', 'admin', '2025-11-04 00:51:49', '', NULL,
        NULL),
       (141, 1, '已故', '已故', 'parent_status', NULL, 'default', 'N', '0', 'admin', '2025-11-04 00:52:00', '', NULL,
        NULL),
       (142, 0, '18.5-21.9', '18.5-21.9', 'obesity_screening', NULL, 'default', 'N', '0', 'admin',
        '2025-11-05 20:57:11', '', NULL, NULL),
       (143, 1, '22-23.9', '22-23.9', 'obesity_screening', NULL, 'default', 'N', '0', 'admin', '2025-11-05 20:57:21',
        '', NULL, NULL),
       (144, 2, '24-27.9', '24-27.9', 'obesity_screening', NULL, 'default', 'N', '0', 'admin', '2025-11-05 20:57:31',
        '', NULL, NULL),
       (145, 3, '≥28', '≥28', 'obesity_screening', NULL, 'default', 'N', '0', 'admin', '2025-11-05 20:57:40', '', NULL,
        NULL),
       (146, 0, '从不吸烟', '从不吸烟', 'smoking_status', NULL, 'default', 'N', '0', 'admin', '2025-11-05 21:09:57', '',
        NULL, NULL),
       (147, 1, '既往吸烟', '既往吸烟', 'smoking_status', NULL, 'default', 'N', '0', 'admin', '2025-11-05 21:10:03', '',
        NULL, NULL),
       (148, 2, '被动吸烟', '被动吸烟', 'smoking_status', NULL, 'default', 'N', '0', 'admin', '2025-11-05 21:10:10', '',
        NULL, NULL),
       (149, 3, '当前吸烟', '当前吸烟', 'smoking_status', NULL, 'default', 'N', '0', 'admin', '2025-11-05 21:10:22', '',
        NULL, NULL),
       (150, 0, '有', '有', 'quit_smoking_attempt', NULL, 'default', 'N', '0', 'admin', '2025-11-05 21:10:34', '', NULL,
        NULL),
       (151, 1, '无', '无', 'quit_smoking_attempt', NULL, 'default', 'N', '0', 'admin', '2025-11-05 21:10:40', '', NULL,
        NULL),
       (152, 0, '从不饮酒', '从不饮酒', 'drinking_frequency', NULL, 'default', 'N', '0', 'admin', '2025-11-05 21:18:45',
        '', NULL, NULL),
       (153, 1, '偶尔饮酒', '偶尔饮酒', 'drinking_frequency', NULL, 'default', 'N', '0', 'admin', '2025-11-05 21:18:49',
        'admin', '2025-11-05 21:18:53', NULL),
       (154, 2, '每天饮酒', '每天饮酒', 'drinking_frequency', NULL, 'default', 'N', '0', 'admin', '2025-11-05 21:19:00',
        '', NULL, NULL),
       (155, 0, '8小时及以上', '8小时及以上', 'sleep_duration', NULL, 'default', 'N', '0', 'admin',
        '2025-11-05 21:19:22', '', NULL, NULL),
       (156, 1, '6-8小时', '6-8小时', 'sleep_duration', NULL, 'default', 'N', '0', 'admin', '2025-11-05 21:19:31', '',
        NULL, NULL),
       (157, 2, '4-6小时', '4-6小时', 'sleep_duration', NULL, 'default', 'N', '0', 'admin', '2025-11-05 21:19:38', '',
        NULL, NULL),
       (158, 3, '不到4小时', '不到4小时', 'sleep_duration', NULL, 'default', 'N', '0', 'admin', '2025-11-05 21:19:45',
        '', NULL, NULL),
       (159, 0, '满意', '满意', 'sleep_satisfaction', NULL, 'default', 'N', '0', 'admin', '2025-11-05 21:20:09', '',
        NULL, NULL),
       (160, 1, '不满意', '不满意', 'sleep_satisfaction', NULL, 'default', 'N', '0', 'admin', '2025-11-05 21:20:14', '',
        NULL, NULL),
       (161, 0, '高原缺氧', '高原缺氧', 'sleep_issues', NULL, 'default', 'N', '0', 'admin', '2025-11-05 21:20:50', '',
        NULL, NULL),
       (162, 1, '环境噪音', '环境噪音', 'sleep_issues', NULL, 'default', 'N', '0', 'admin', '2025-11-05 21:20:57', '',
        NULL, NULL),
       (163, 2, '夜间排尿频繁', '夜间排尿频繁', 'sleep_issues', NULL, 'default', 'N', '0', 'admin',
        '2025-11-05 21:21:03', '', NULL, NULL),
       (164, 3, '身体疼痛', '身体疼痛', 'sleep_issues', NULL, 'default', 'N', '0', 'admin', '2025-11-05 21:21:09', '',
        NULL, NULL),
       (165, 4, '焦虑/抑郁', '焦虑/抑郁', 'sleep_issues', NULL, 'default', 'N', '0', 'admin', '2025-11-05 21:21:17', '',
        NULL, NULL),
       (166, 5, '很难入睡', '很难入睡', 'sleep_issues', NULL, 'default', 'N', '0', 'admin', '2025-11-05 21:21:27', '',
        NULL, NULL),
       (167, 6, '容易惊醒', '容易惊醒', 'sleep_issues', NULL, 'default', 'N', '0', 'admin', '2025-11-05 21:21:36', '',
        NULL, NULL),
       (168, 7, '睡眠表浅', '睡眠表浅', 'sleep_issues', NULL, 'default', 'N', '0', 'admin', '2025-11-05 21:21:43', '',
        NULL, NULL),
       (169, 8, '生物节律紊乱', '生物节律紊乱', 'sleep_issues', NULL, 'default', 'N', '0', 'admin',
        '2025-11-05 21:21:51', '', NULL, NULL),
       (170, 9, '其他', '其他', 'sleep_issues', NULL, 'default', 'N', '0', 'admin', '2025-11-05 21:22:00', '', NULL,
        NULL),
       (171, 0, '散步/快走（低强度）', '散步/快走（低强度）', 'exercise_types', NULL, 'default', 'N', '0', 'admin',
        '2025-11-05 21:22:36', '', NULL, NULL),
       (172, 1, '家务（中强度）', '家务（中强度）', 'exercise_types', NULL, 'default', 'N', '0', 'admin',
        '2025-11-05 21:22:42', '', NULL, NULL),
       (173, 2, '广场舞/健身操（中强度）', '广场舞/健身操（中强度）', 'exercise_types', NULL, 'default', 'N', '0', 'admin',
        '2025-11-05 21:22:51', '', NULL, NULL),
       (174, 3, '柔韧性拉伸（如拉筋、瑜伽）（中强度）', '柔韧性拉伸（如拉筋、瑜伽）（中强度）', 'exercise_types', NULL, 'default',
        'N', '0', 'admin', '2025-11-05 21:23:06', '', NULL, NULL),
       (175, 4, '骑自行车（中强度）', '骑自行车（中强度）', 'exercise_types', NULL, 'default', 'N', '0', 'admin',
        '2025-11-05 21:23:16', '', NULL, NULL),
       (176, 5, '太极拳/八段锦/气功（中强度）', '太极拳/八段锦/气功（中强度）', 'exercise_types', NULL, 'default', 'N', '0',
        'admin', '2025-11-05 21:23:29', 'admin', '2025-11-05 21:23:35', NULL),
       (177, 6, '骑马（高强度）', '骑马（高强度）', 'exercise_types', NULL, 'default', 'N', '0', 'admin',
        '2025-11-05 21:25:37', '', NULL, NULL),
       (178, 7, '器械训练（高强度）', '器械训练（高强度）', 'exercise_types', NULL, 'default', 'N', '0', 'admin',
        '2025-11-05 21:25:45', '', NULL, NULL),
       (179, 8, '游泳（高强度）', '游泳（高强度）', 'exercise_types', NULL, 'default', 'N', '0', 'admin',
        '2025-11-05 21:25:54', '', NULL, NULL),
       (180, 9, '其他', '其他', 'exercise_types', NULL, 'default', 'N', '0', 'admin', '2025-11-05 21:26:02', '', NULL,
        NULL),
       (181, 0, '每天≥30分钟，每周≥5次身体活动', '每天≥30分钟，每周≥5次身体活动', 'exercise_frequency', NULL, 'default',
        'N', '0', 'admin', '2025-11-05 21:26:43', '', NULL, NULL),
       (182, 1, '每天＜30分钟', '每天＜30分钟', 'exercise_frequency', NULL, 'default', 'N', '0', 'admin',
        '2025-11-05 21:26:51', '', NULL, NULL),
       (183, 2, '每周＜5次身体活动', '每周＜5次身体活动', 'exercise_frequency', NULL, 'default', 'N', '0', 'admin',
        '2025-11-05 21:27:20', '', NULL, NULL),
       (184, 3, '久坐', '久坐', 'exercise_frequency', NULL, 'default', 'N', '0', 'admin', '2025-11-05 21:27:37', '',
        NULL, NULL),
       (185, 0, '＜4小时', '＜4小时', 'sedentary_duration', NULL, 'default', 'N', '0', 'admin', '2025-11-05 21:28:08', '',
        NULL, NULL),
       (186, 1, '4-8小时', '4-8小时', 'sedentary_duration', NULL, 'default', 'N', '0', 'admin', '2025-11-05 21:28:15',
        '', NULL, NULL),
       (187, 2, '＞8小时', '＞8小时', 'sedentary_duration', NULL, 'default', 'N', '0', 'admin', '2025-11-05 21:28:25', '',
        NULL, NULL),
       (188, 0, '看电视/听广播', '看电视/听广播', 'sedentary_activities', NULL, 'default', 'N', '0', 'admin',
        '2025-11-05 21:28:53', '', NULL, NULL),
       (189, 1, '玩手机（看小说/刷视频/打游戏）', '玩手机（看小说/刷视频/打游戏）', 'sedentary_activities', NULL, 'default',
        'N', '0', 'admin', '2025-11-05 21:29:00', '', NULL, NULL),
       (190, 2, '静躺/坐聊天', '静躺/坐聊天', 'sedentary_activities', NULL, 'default', 'N', '0', 'admin',
        '2025-11-05 21:29:10', '', NULL, NULL),
       (191, 3, '做手工', '做手工', 'sedentary_activities', NULL, 'default', 'N', '0', 'admin', '2025-11-05 21:29:20',
        '', NULL, NULL),
       (192, 4, '打麻将/打牌', '打麻将/打牌', 'sedentary_activities', NULL, 'default', 'N', '0', 'admin',
        '2025-11-05 21:29:28', '', NULL, NULL),
       (193, 5, '其他', '其他', 'sedentary_activities', NULL, 'default', 'N', '0', 'admin', '2025-11-05 21:29:34', '',
        NULL, NULL),
       (194, 0, '是', '是', 'has_hypertension', NULL, 'default', 'N', '0', 'admin', '2025-11-07 16:43:08', '', NULL,
        NULL),
       (195, 1, '否/不清楚', '否/不清楚', 'has_hypertension', NULL, 'default', 'N', '0', 'admin', '2025-11-07 16:43:21',
        '', NULL, NULL),
       (196, 0, '有', '有', 'hypertension_complication', NULL, 'default', 'N', '0', 'admin', '2025-11-07 16:44:00', '',
        NULL, NULL),
       (197, 1, '无', '无', 'hypertension_complication', NULL, 'default', 'N', '0', 'admin', '2025-11-07 16:44:06', '',
        NULL, NULL),
       (198, 2, '不清楚', '不清楚', 'hypertension_complication', NULL, 'default', 'N', '0', 'admin',
        '2025-11-07 16:44:12', '', NULL, NULL),
       (199, 0, '心血管并发症', '心血管并发症', 'hypertension_complication_types', NULL, 'default', 'N', '0', 'admin',
        '2025-11-07 16:45:16', '', NULL, NULL),
       (200, 1, '脑血管并发症', '脑血管并发症', 'hypertension_complication_types', NULL, 'default', 'N', '0', 'admin',
        '2025-11-07 16:45:23', '', NULL, NULL),
       (201, 2, '肾血管并发症', '肾血管并发症', 'hypertension_complication_types', NULL, 'default', 'N', '0', 'admin',
        '2025-11-07 16:45:30', '', NULL, NULL),
       (202, 3, '眼部并发症', '眼部并发症', 'hypertension_complication_types', NULL, 'default', 'N', '0', 'admin',
        '2025-11-07 16:45:37', '', NULL, NULL),
       (203, 4, '其他', '其他', 'hypertension_complication_types', NULL, 'default', 'N', '0', 'admin',
        '2025-11-07 16:45:45', '', NULL, NULL),
       (204, 0, '是', '是', 'has_diabetes', NULL, 'default', 'N', '0', 'admin', '2025-11-07 16:46:11', '', NULL, NULL),
       (205, 1, '否/不清楚', '否/不清楚', 'has_diabetes', NULL, 'default', 'N', '0', 'admin', '2025-11-07 16:46:19', '',
        NULL, NULL),
       (206, 0, '有', '有', 'diabetes_complication', NULL, 'default', 'N', '0', 'admin', '2025-11-07 16:46:46', '',
        NULL, NULL),
       (207, 1, '无', '无', 'diabetes_complication', NULL, 'default', 'N', '0', 'admin', '2025-11-07 16:46:53', '',
        NULL, NULL),
       (208, 0, '糖尿病足并发症', '糖尿病足并发症', 'diabetes_complication_types', NULL, 'default', 'N', '0', 'admin',
        '2025-11-07 16:47:19', '', NULL, NULL),
       (209, 1, '酮症酸中毒并发症', '酮症酸中毒并发症', 'diabetes_complication_types', NULL, 'default', 'N', '0',
        'admin', '2025-11-07 16:47:24', '', NULL, NULL),
       (210, 2, '低血糖并发症', '低血糖并发症', 'diabetes_complication_types', NULL, 'default', 'N', '0', 'admin',
        '2025-11-07 16:47:30', '', NULL, NULL),
       (211, 3, '眼部并发症', '眼部并发症', 'diabetes_complication_types', NULL, 'default', 'N', '0', 'admin',
        '2025-11-07 16:47:35', '', NULL, NULL),
       (212, 4, '心脑血管并发症', '心脑血管并发症', 'diabetes_complication_types', NULL, 'default', 'N', '0', 'admin',
        '2025-11-07 16:47:41', '', NULL, NULL),
       (213, 5, '肾血管并发症', '肾血管并发症', 'diabetes_complication_types', NULL, 'default', 'N', '0', 'admin',
        '2025-11-07 16:47:49', '', NULL, NULL),
       (214, 6, '糖尿病神经系统病变', '糖尿病神经系统病变', 'diabetes_complication_types', NULL, 'default', 'N', '0',
        'admin', '2025-11-07 16:48:02', '', NULL, NULL),
       (215, 7, '其他', '其他', 'diabetes_complication_types', NULL, 'default', 'N', '0', 'admin',
        '2025-11-07 16:48:10', '', NULL, NULL),
       (216, 0, '是', '是', 'hba1c_diabetes', NULL, 'default', 'N', '0', 'admin', '2025-11-07 16:48:44', '', NULL,
        NULL),
       (217, 1, '否/不清楚', '否/不清楚', 'hba1c_diabetes', NULL, 'default', 'N', '0', 'admin', '2025-11-07 16:48:50',
        '', NULL, NULL),
       (218, 0, '有', '有', 'hba1c_complication', NULL, 'default', 'N', '0', 'admin', '2025-11-07 16:49:11', '', NULL,
        NULL),
       (219, 1, '无', '无', 'hba1c_complication', NULL, 'default', 'N', '0', 'admin', '2025-11-07 16:49:19', '', NULL,
        NULL),
       (220, 0, '糖尿病足并发症', '糖尿病足并发症', 'hba1c_complication_types', NULL, 'default', 'N', '0', 'admin',
        '2025-11-07 17:04:01', '', NULL, NULL),
       (221, 1, '酮症酸中毒并发症', '酮症酸中毒并发症', 'hba1c_complication_types', NULL, 'default', 'N', '0', 'admin',
        '2025-11-07 17:04:06', '', NULL, NULL),
       (222, 2, '低血糖并发症', '低血糖并发症', 'hba1c_complication_types', NULL, 'default', 'N', '0', 'admin',
        '2025-11-07 17:04:12', '', NULL, NULL),
       (223, 3, '眼部并发症', '眼部并发症', 'hba1c_complication_types', NULL, 'default', 'N', '0', 'admin',
        '2025-11-07 17:04:19', '', NULL, NULL),
       (224, 4, '心脑血管并发症', '心脑血管并发症', 'hba1c_complication_types', NULL, 'default', 'N', '0', 'admin',
        '2025-11-07 17:04:31', '', NULL, NULL),
       (225, 5, '肾血管并发症', '肾血管并发症', 'hba1c_complication_types', NULL, 'default', 'N', '0', 'admin',
        '2025-11-07 17:04:42', '', NULL, NULL),
       (226, 6, '糖尿病神经系统病变', '糖尿病神经系统病变', 'hba1c_complication_types', NULL, 'default', 'N', '0',
        'admin', '2025-11-07 17:04:51', '', NULL, NULL),
       (227, 7, '其他', '其他', 'hba1c_complication_types', NULL, 'default', 'N', '0', 'admin', '2025-11-07 17:05:01',
        '', NULL, NULL),
       (228, 0, '是', '是', 'has_hyperlipidemia', NULL, 'default', 'N', '0', 'admin', '2025-11-07 17:05:25', '', NULL,
        NULL),
       (229, 1, '不清楚', '不清楚', 'has_hyperlipidemia', NULL, 'default', 'N', '0', 'admin', '2025-11-07 17:05:30', '',
        NULL, NULL),
       (230, 0, '有', '有', 'hyperlipidemia_complication', NULL, 'default', 'N', '0', 'admin', '2025-11-07 17:05:53',
        '', NULL, NULL),
       (231, 1, '无', '无', 'hyperlipidemia_complication', NULL, 'default', 'N', '0', 'admin', '2025-11-07 17:05:58',
        '', NULL, NULL),
       (232, 0, '心血管并发症', '心血管并发症', 'hyperlipidemia_complication_types', NULL, 'default', 'N', '0', 'admin',
        '2025-11-07 17:06:22', '', NULL, NULL),
       (233, 1, '脑血管并发症', '脑血管并发症', 'hyperlipidemia_complication_types', NULL, 'default', 'N', '0', 'admin',
        '2025-11-07 17:06:37', '', NULL, NULL),
       (234, 2, '脂肪肝', '脂肪肝', 'hyperlipidemia_complication_types', NULL, 'default', 'N', '0', 'admin',
        '2025-11-07 17:06:54', '', NULL, NULL),
       (235, 3, '血管性痴呆', '血管性痴呆', 'hyperlipidemia_complication_types', NULL, 'default', 'N', '0', 'admin',
        '2025-11-07 17:07:01', '', NULL, NULL),
       (236, 4, '其他', '其他', 'hyperlipidemia_complication_types', NULL, 'default', 'N', '0', 'admin',
        '2025-11-07 17:07:07', '', NULL, NULL),
       (237, 0, '无', '无', 'has_highland_diseases', NULL, 'default', 'N', '0', 'admin', '2025-11-07 17:07:25', '',
        NULL, NULL),
       (238, 1, '有', '有', 'has_highland_diseases', NULL, 'default', 'N', '0', 'admin', '2025-11-07 17:07:32', '',
        NULL, NULL),
       (239, 0, '冠心病', '冠心病', 'highland_diseases', NULL, 'default', 'N', '0', 'admin', '2025-11-07 17:08:11', '',
        NULL, NULL),
       (240, 1, '红细胞增多症', '红细胞增多症', 'highland_diseases', NULL, 'default', 'N', '0', 'admin',
        '2025-11-07 17:08:16', '', NULL, NULL),
       (241, 2, '肺动脉高压', '肺动脉高压', 'highland_diseases', NULL, 'default', 'N', '0', 'admin',
        '2025-11-07 17:08:22', '', NULL, NULL),
       (242, 3, '贫血', '贫血', 'highland_diseases', NULL, 'default', 'N', '0', 'admin', '2025-11-07 17:08:29', 'admin',
        '2025-11-07 17:08:39', NULL),
       (243, 4, '右心衰', '右心衰', 'highland_diseases', NULL, 'default', 'N', '0', 'admin', '2025-11-07 17:08:35', '',
        NULL, NULL),
       (244, 5, '中风（缺血性中风、出血性中风）', '中风（缺血性中风、出血性中风）', 'highland_diseases', NULL, 'default', 'N',
        '0', 'admin', '2025-11-07 17:08:50', '', NULL, NULL),
       (245, 6, '包虫病', '包虫病', 'highland_diseases', NULL, 'default', 'N', '0', 'admin', '2025-11-07 17:09:38', '',
        NULL, NULL),
       (246, 7, '骨质疏松', '骨质疏松', 'highland_diseases', NULL, 'default', 'N', '0', 'admin', '2025-11-07 17:09:45',
        '', NULL, NULL),
       (247, 8, '颈肩腰背疼痛', '颈肩腰背疼痛', 'highland_diseases', NULL, 'default', 'N', '0', 'admin',
        '2025-11-07 17:09:55', '', NULL, NULL),
       (248, 9, '大骨节病', '大骨节病', 'highland_diseases', NULL, 'default', 'N', '0', 'admin', '2025-11-07 17:10:01',
        '', NULL, NULL),
       (249, 10, '视力问题（白内障、青光眼）', '视力问题（白内障、青光眼）', 'highland_diseases', NULL, 'default', 'N', '0',
        'admin', '2025-11-07 17:10:11', '', NULL, NULL),
       (250, 11, '跌倒史', '跌倒史', 'highland_diseases', NULL, 'default', 'N', '0', 'admin', '2025-11-07 17:10:22',
        'admin', '2025-11-07 17:10:26', NULL),
       (251, 12, '睡眠障碍', '睡眠障碍', 'highland_diseases', NULL, 'default', 'N', '0', 'admin', '2025-11-07 17:10:36',
        '', NULL, NULL),
       (252, 13, '癌症', '癌症', 'highland_diseases', NULL, 'default', 'N', '0', 'admin', '2025-11-07 17:10:44', '',
        NULL, NULL),
       (253, 14, '低血压', '低血压', 'highland_diseases', NULL, 'default', 'N', '0', 'admin', '2025-11-07 17:10:51', '',
        NULL, NULL),
       (254, 0, '药物', '药物', 'highland_treatment_status', NULL, 'default', 'N', '0', 'admin', '2025-11-07 17:12:00',
        '', NULL, NULL),
       (255, 1, '手术', '手术', 'highland_treatment_status', NULL, 'default', 'N', '0', 'admin', '2025-11-07 17:12:05',
        '', NULL, NULL),
       (256, 2, '未治疗', '未治疗', 'highland_treatment_status', NULL, 'default', 'N', '0', 'admin',
        '2025-11-07 17:12:12', '', NULL, NULL),
       (257, 0, '降血压药', '降血压药', 'long_term_medications', NULL, 'default', 'N', '0', 'admin',
        '2025-11-07 17:12:43', '', NULL, NULL),
       (258, 1, '中药', '中药', 'long_term_medications', NULL, 'default', 'N', '0', 'admin', '2025-11-07 17:12:49', '',
        NULL, NULL),
       (259, 2, '藏药', '藏药', 'long_term_medications', NULL, 'default', 'N', '0', 'admin', '2025-11-07 17:12:55', '',
        NULL, NULL),
       (260, 3, '降血糖药', '降血糖药', 'long_term_medications', NULL, 'default', 'N', '0', 'admin',
        '2025-11-07 17:13:01', '', NULL, NULL),
       (261, 4, '降血脂药', '降血脂药', 'long_term_medications', NULL, 'default', 'N', '0', 'admin',
        '2025-11-07 17:13:07', '', NULL, NULL),
       (262, 5, '抗心绞痛药', '抗心绞痛药', 'long_term_medications', NULL, 'default', 'N', '0', 'admin',
        '2025-11-07 17:13:13', '', NULL, NULL),
       (263, 6, '止痛药', '止痛药', 'long_term_medications', NULL, 'default', 'N', '0', 'admin', '2025-11-07 17:13:20',
        '', NULL, NULL),
       (264, 7, '镇静催眠药', '镇静催眠药', 'long_term_medications', NULL, 'default', 'N', '0', 'admin',
        '2025-11-07 17:13:29', '', NULL, NULL),
       (265, 8, '抗精神病药', '抗精神病药', 'long_term_medications', NULL, 'default', 'N', '0', 'admin',
        '2025-11-07 17:13:42', '', NULL, NULL),
       (266, 9, '抗抑郁药', '抗抑郁药', 'long_term_medications', NULL, 'default', 'N', '0', 'admin',
        '2025-11-07 17:13:50', '', NULL, NULL),
       (267, 10, '抗帕金森药', '抗帕金森药', 'long_term_medications', NULL, 'default', 'N', '0', 'admin',
        '2025-11-07 17:13:58', '', NULL, NULL),
       (268, 11, '抗阿兹海默症药', '抗阿兹海默症药', 'long_term_medications', NULL, 'default', 'N', '0', 'admin',
        '2025-11-07 17:14:10', '', NULL, NULL),
       (269, 12, '解热镇痛抗炎药', '解热镇痛抗炎药', 'long_term_medications', NULL, 'default', 'N', '0', 'admin',
        '2025-11-07 17:14:16', '', NULL, NULL),
       (270, 13, '抗痛风药', '抗痛风药', 'long_term_medications', NULL, 'default', 'N', '0', 'admin',
        '2025-11-07 17:14:24', '', NULL, NULL),
       (271, 14, '抗肿瘤药', '抗肿瘤药', 'long_term_medications', NULL, 'default', 'N', '0', 'admin',
        '2025-11-07 17:14:30', '', NULL, NULL),
       (272, 15, '维生素或微量元素补充剂等营养补充产品', '维生素或微量元素补充剂等营养补充产品',
        'long_term_medications', NULL, 'default', 'N', '0', 'admin', '2025-11-07 17:14:37', '', NULL, NULL),
       (273, 16, '鱼油、卵磷脂等功能保健食品', '鱼油、卵磷脂等功能保健食品', 'long_term_medications', NULL, 'default',
        'N', '0', 'admin', '2025-11-07 17:14:48', '', NULL, NULL),
       (274, 17, '褪黑素等助眠剂', '褪黑素等助眠剂', 'long_term_medications', NULL, 'default', 'N', '0', 'admin',
        '2025-11-07 17:14:57', '', NULL, NULL),
       (275, 18, '中药或藏药等药食同源保健品', '中药或藏药等药食同源保健品', 'long_term_medications', NULL, 'default',
        'N', '0', 'admin', '2025-11-07 17:15:05', '', NULL, NULL),
       (276, 19, '其他', '其他', 'long_term_medications', NULL, 'default', 'N', '0', 'admin', '2025-11-07 17:15:16', '',
        NULL, NULL),
       (277, 0, '西药类', '西药类', 'analgesic_type', NULL, 'default', 'N', '0', 'admin', '2025-11-07 17:16:05', '',
        NULL, NULL),
       (278, 1, '中药', '中药', 'analgesic_type', NULL, 'default', 'N', '0', 'admin', '2025-11-07 17:16:11', '', NULL,
        NULL),
       (279, 2, '藏药类', '藏药类', 'analgesic_type', NULL, 'default', 'N', '0', 'admin', '2025-11-07 17:16:17', '',
        NULL, NULL),
       (280, 3, '中枢止痛药', '中枢止痛药', 'analgesic_type', NULL, 'default', 'N', '0', 'admin', '2025-11-07 17:16:24',
        '', NULL, NULL),
       (281, 0, '吗啡', '吗啡', 'central_analgesics', NULL, 'default', 'N', '0', 'admin', '2025-11-07 17:16:43', '',
        NULL, NULL),
       (282, 1, '杜冷丁', '杜冷丁', 'central_analgesics', NULL, 'default', 'N', '0', 'admin', '2025-11-07 17:16:50', '',
        NULL, NULL),
       (283, 2, '哌替啶', '哌替啶', 'central_analgesics', NULL, 'default', 'N', '0', 'admin', '2025-11-07 17:16:56', '',
        NULL, NULL),
       (284, 3, '纳洛酮', '纳洛酮', 'central_analgesics', NULL, 'default', 'N', '0', 'admin', '2025-11-07 17:17:03', '',
        NULL, NULL),
       (285, 4, '美沙酮', '美沙酮', 'central_analgesics', NULL, 'default', 'N', '0', 'admin', '2025-11-07 17:17:13', '',
        NULL, NULL),
       (286, 5, '喷他佐辛', '喷他佐辛', 'central_analgesics', NULL, 'default', 'N', '0', 'admin', '2025-11-07 17:17:20',
        '', NULL, NULL),
       (287, 6, '其他', '其他', 'central_analgesics', NULL, 'default', 'N', '0', 'admin', '2025-11-07 17:17:29', '',
        NULL, NULL),
       (288, 0, '阿司匹林', '阿司匹林', 'antipyretic_analgesics', NULL, 'default', 'N', '0', 'admin',
        '2025-11-07 17:18:00', '', NULL, NULL),
       (289, 1, '布洛芬（又称美林、芬必得）', '布洛芬（又称美林、芬必得）', 'antipyretic_analgesics', NULL, 'default', 'N',
        '0', 'admin', '2025-11-07 17:18:08', '', NULL, NULL),
       (290, 2, '双氯芬酸', '双氯芬酸', 'antipyretic_analgesics', NULL, 'default', 'N', '0', 'admin',
        '2025-11-07 17:18:13', '', NULL, NULL),
       (291, 3, '贝诺脂', '贝诺脂', 'antipyretic_analgesics', NULL, 'default', 'N', '0', 'admin', '2025-11-07 17:18:19',
        'admin', '2025-11-07 17:23:15', NULL),
       (292, 4, '吲哚美辛', '吲哚美辛', 'antipyretic_analgesics', NULL, 'default', 'N', '0', 'admin',
        '2025-11-07 17:23:24', '', NULL, NULL),
       (293, 5, '扑热息痛（对乙酰氨基酚）', '扑热息痛（对乙酰氨基酚）', 'antipyretic_analgesics', NULL, 'default', 'N', '0',
        'admin', '2025-11-07 17:23:36', '', NULL, NULL),
       (294, 6, '美洛昔康', '美洛昔康', 'antipyretic_analgesics', NULL, 'default', 'N', '0', 'admin',
        '2025-11-07 17:23:44', '', NULL, NULL),
       (295, 7, '普奈生', '普奈生', 'antipyretic_analgesics', NULL, 'default', 'N', '0', 'admin', '2025-11-07 17:23:51',
        '', NULL, NULL),
       (296, 8, '糖皮质激素类', '糖皮质激素类', 'antipyretic_analgesics', NULL, 'default', 'N', '0', 'admin',
        '2025-11-07 17:23:58', '', NULL, NULL),
       (297, 9, '其他', '其他', 'antipyretic_analgesics', NULL, 'default', 'N', '0', 'admin', '2025-11-07 17:24:05', '',
        NULL, NULL),
       (298, 0, '规律服药', '规律服药', 'chronic_control_measures', NULL, 'default', 'N', '0', 'admin',
        '2025-11-07 17:24:34', '', NULL, NULL),
       (299, 1, '限制饮食（低盐低糖低脂饮食）', '限制饮食（低盐低糖低脂饮食）', 'chronic_control_measures', NULL, 'default',
        'N', '0', 'admin', '2025-11-07 17:24:45', '', NULL, NULL),
       (300, 2, '定期复查', '定期复查', 'chronic_control_measures', NULL, 'default', 'N', '0', 'admin',
        '2025-11-07 17:24:52', '', NULL, NULL),
       (301, 3, '改善不良生活习惯（如少吃多动）', '改善不良生活习惯（如少吃多动）', 'chronic_control_measures', NULL,
        'default', 'N', '0', 'admin', '2025-11-07 17:25:03', '', NULL, NULL),
       (302, 4, '无措施', '无措施', 'chronic_control_measures', NULL, 'default', 'N', '0', 'admin',
        '2025-11-07 17:25:09', '', NULL, NULL),
       (303, 0, '城或镇中心区', '城或镇中心区', 'residence_type', NULL, 'default', 'N', '0', 'admin',
        '2025-12-03 19:31:43', '', NULL, NULL),
       (304, 1, '城乡或镇乡结合区', '城乡或镇乡结合区', 'residence_type', NULL, 'default', 'N', '0', 'admin',
        '2025-12-03 19:31:59', '', NULL, NULL),
       (305, 2, '农村', '农村', 'residence_type', NULL, 'default', 'N', '0', 'admin', '2025-12-03 19:32:12', '', NULL,
        NULL),
       (306, 3, '特殊区域', '特殊区域', 'residence_type', NULL, 'default', 'N', '0', 'admin', '2025-12-03 19:32:23',
        'admin', '2025-12-03 19:32:27', NULL);
/*!40000 ALTER TABLE `sys_dict_data` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `sys_dict_type`
--

DROP TABLE IF EXISTS `sys_dict_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_dict_type`
(
    `dict_id`     bigint NOT NULL AUTO_INCREMENT COMMENT '字典主键',
    `dict_name`   varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '字典名称',
    `dict_type`   varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '字典类型',
    `status`      char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci      DEFAULT '0' COMMENT '状态（0正常 1停用）',
    `create_by`   varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci  DEFAULT '' COMMENT '创建者',
    `create_time` datetime                                                      DEFAULT NULL COMMENT '创建时间',
    `update_by`   varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci  DEFAULT '' COMMENT '更新者',
    `update_time` datetime                                                      DEFAULT NULL COMMENT '更新时间',
    `remark`      varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '备注',
    PRIMARY KEY (`dict_id`) USING BTREE,
    UNIQUE KEY `dict_type` (`dict_type`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=144 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='字典类型表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_dict_type`
--

LOCK
TABLES `sys_dict_type` WRITE;
/*!40000 ALTER TABLE `sys_dict_type` DISABLE KEYS */;
INSERT INTO `sys_dict_type`
VALUES (1, '用户性别', 'sys_user_sex', '0', 'admin', '2025-09-19 18:36:18', '', NULL, '用户性别列表'),
       (2, '菜单状态', 'sys_show_hide', '0', 'admin', '2025-09-19 18:36:18', '', NULL, '菜单状态列表'),
       (3, '系统开关', 'sys_normal_disable', '0', 'admin', '2025-09-19 18:36:18', '', NULL, '系统开关列表'),
       (4, '任务状态', 'sys_job_status', '0', 'admin', '2025-09-19 18:36:18', '', NULL, '任务状态列表'),
       (5, '任务分组', 'sys_job_group', '0', 'admin', '2025-09-19 18:36:18', '', NULL, '任务分组列表'),
       (6, '系统是否', 'sys_yes_no', '0', 'admin', '2025-09-19 18:36:18', '', NULL, '系统是否列表'),
       (7, '通知类型', 'sys_notice_type', '0', 'admin', '2025-09-19 18:36:18', '', NULL, '通知类型列表'),
       (8, '通知状态', 'sys_notice_status', '0', 'admin', '2025-09-19 18:36:18', '', NULL, '通知状态列表'),
       (9, '操作类型', 'sys_oper_type', '0', 'admin', '2025-09-19 18:36:18', '', NULL, '操作类型列表'),
       (10, '系统状态', 'sys_common_status', '0', 'admin', '2025-09-19 18:36:18', '', NULL, '登录状态列表'),
       (100, '题目类型', 'q_type', '0', 'admin', '2025-10-12 09:10:43', '', NULL, NULL),
       (101, '难易程度', 'difficulty_level', '0', 'admin', '2025-10-12 11:42:10', '', NULL, NULL),
       (102, '角色', 'role', '0', 'admin', '2025-10-12 12:36:04', '', NULL, NULL),
       (103, '是否与被调查人同住', 'is_cohabiting', '0', 'admin', '2025-10-12 12:39:31', '', NULL, NULL),
       (104, '性别', 'gender', '0', 'admin', '2025-10-12 12:47:55', '', NULL, NULL),
       (105, '学历', 'education_level', '0', 'admin', '2025-11-03 20:32:19', '', NULL, NULL),
       (106, '婚姻状态', 'marital_status', '0', 'admin', '2025-11-03 20:32:43', '', NULL, NULL),
       (107, '社保类型', 'social_security', '0', 'admin', '2025-11-03 20:33:41', '', NULL, NULL),
       (108, '收入', 'annual_income', '0', 'admin', '2025-11-03 20:34:05', '', NULL, NULL),
       (109, '户口类型', 'hukou_type', '0', 'admin', '2025-11-03 20:34:31', '', NULL, NULL),
       (110, '是否健在', 'parent_status', '0', 'admin', '2025-11-04 00:51:19', '', NULL, NULL),
       (111, '筛查肥胖', 'obesity_screening', '0', 'admin', '2025-11-05 20:56:53', '', NULL, NULL),
       (112, '吸烟状态', 'smoking_status', '0', 'admin', '2025-11-05 21:07:52', '', NULL, NULL),
       (113, '是否有戒烟尝试', 'quit_smoking_attempt', '0', 'admin', '2025-11-05 21:09:43', '', NULL, NULL),
       (114, '饮酒频率', 'drinking_frequency', '0', 'admin', '2025-11-05 21:18:35', '', NULL, NULL),
       (115, '睡眠时长', 'sleep_duration', '0', 'admin', '2025-11-05 21:19:16', '', NULL, NULL),
       (116, '对睡眠质量是否满意', 'sleep_satisfaction', '0', 'admin', '2025-11-05 21:20:01', '', NULL, NULL),
       (117, '影响睡眠的主要因素', 'sleep_issues', '0', 'admin', '2025-11-05 21:20:35', '', NULL, NULL),
       (118, '常进行的身体活动类型', 'exercise_types', '0', 'admin', '2025-11-05 21:22:25', '', NULL, NULL),
       (119, '每周身体活动情况', 'exercise_frequency', '0', 'admin', '2025-11-05 21:26:24', '', NULL, NULL),
       (120, '每天久坐或卧躺累计时间', 'sedentary_duration', '0', 'admin', '2025-11-05 21:27:57', '', NULL, NULL),
       (121, '久坐时常做的事情', 'sedentary_activities', '0', 'admin', '2025-11-05 21:28:43', '', NULL, NULL),
       (122, '是否有高血压', 'has_hypertension', '0', 'admin', '2025-11-07 16:42:57', '', NULL, NULL),
       (123, '高血压有无并发症', 'hypertension_complication', '0', 'admin', '2025-11-07 16:43:46', '', NULL, NULL),
       (125, '高血压并发症类型', 'hypertension_complication_types', '0', 'admin', '2025-11-07 16:45:08', '', NULL,
        NULL),
       (126, '是否有糖尿病', 'has_diabetes', '0', 'admin', '2025-11-07 16:46:01', '', NULL, NULL),
       (127, '糖尿病有无并发症', 'diabetes_complication', '0', 'admin', '2025-11-07 16:46:34', '', NULL, NULL),
       (128, '糖尿病并发症类型', 'diabetes_complication_types', '0', 'admin', '2025-11-07 16:47:09', '', NULL, NULL),
       (129, '糖化血红蛋白≥6.5%是否确诊糖尿病', 'hba1c_diabetes', '0', 'admin', '2025-11-07 16:48:37', '', NULL, NULL),
       (130, '糖化血红蛋白糖尿病有无并发症', 'hba1c_complication', '0', 'admin', '2025-11-07 16:49:03', '', NULL, NULL),
       (131, '糖化血红蛋白糖尿病并发症类型', 'hba1c_complication_types', '0', 'admin', '2025-11-07 17:03:47', '', NULL,
        NULL),
       (132, '是否有高血脂', 'has_hyperlipidemia', '0', 'admin', '2025-11-07 17:05:19', '', NULL, NULL),
       (133, '高血脂有无并发症', 'hyperlipidemia_complication', '0', 'admin', '2025-11-07 17:05:45', '', NULL, NULL),
       (134, '高血脂并发症类型', 'hyperlipidemia_complication_types', '0', 'admin', '2025-11-07 17:06:13', '', NULL,
        NULL),
       (135, '是否有高原常见病', 'has_highland_diseases', '0', 'admin', '2025-11-07 17:07:18', '', NULL, NULL),
       (136, '高原常见病（可多选）', 'highland_diseases', '0', 'admin', '2025-11-07 17:08:02', '', NULL, NULL),
       (137, '高原病是否接受正规治疗', 'highland_treatment_status', '0', 'admin', '2025-11-07 17:11:53', '', NULL,
        NULL),
       (138, '长期服用的药物或保健品', 'long_term_medications', '0', 'admin', '2025-11-07 17:12:35', '', NULL, NULL),
       (139, '服用的止痛药类型', 'analgesic_type', '0', 'admin', '2025-11-07 17:15:37', '', NULL, NULL),
       (140, '服用的中枢止痛药', 'central_analgesics', '0', 'admin', '2025-11-07 17:16:36', '', NULL, NULL),
       (141, '具体服用的解热镇痛抗炎药', 'antipyretic_analgesics', '0', 'admin', '2025-11-07 17:17:49', '', NULL, NULL),
       (142, '慢性疾病控制措施', 'chronic_control_measures', '0', 'admin', '2025-11-07 17:24:25', '', NULL, NULL),
       (143, '现住地类型', 'residence_type', '0', 'admin', '2025-12-03 19:31:04', '', NULL, NULL);
/*!40000 ALTER TABLE `sys_dict_type` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `sys_job`
--

DROP TABLE IF EXISTS `sys_job`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_job`
(
    `job_id`          bigint       NOT NULL AUTO_INCREMENT COMMENT '任务ID',
    `job_name`        varchar(64)  NOT NULL DEFAULT '' COMMENT '任务名称',
    `job_group`       varchar(64)  NOT NULL DEFAULT 'DEFAULT' COMMENT '任务组名',
    `invoke_target`   varchar(500) NOT NULL COMMENT '调用目标字符串',
    `cron_expression` varchar(255)          DEFAULT '' COMMENT 'cron执行表达式',
    `misfire_policy`  varchar(20)           DEFAULT '3' COMMENT '计划执行错误策略（1立即执行 2执行一次 3放弃执行）',
    `concurrent`      char(1)               DEFAULT '1' COMMENT '是否并发执行（0允许 1禁止）',
    `status`          char(1)               DEFAULT '0' COMMENT '状态（0正常 1暂停）',
    `create_by`       varchar(64)           DEFAULT '' COMMENT '创建者',
    `create_time`     datetime              DEFAULT NULL COMMENT '创建时间',
    `update_by`       varchar(64)           DEFAULT '' COMMENT '更新者',
    `update_time`     datetime              DEFAULT NULL COMMENT '更新时间',
    `remark`          varchar(500)          DEFAULT '' COMMENT '备注信息',
    PRIMARY KEY (`job_id`, `job_name`, `job_group`)
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='定时任务调度表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_job`
--

LOCK
TABLES `sys_job` WRITE;
/*!40000 ALTER TABLE `sys_job` DISABLE KEYS */;
INSERT INTO `sys_job`
VALUES (1, '系统默认（无参）', 'DEFAULT', 'ryTask.ryNoParams', '0/10 * * * * ?', '3', '1', '1', 'admin',
        '2025-11-30 14:50:32', '', NULL, ''),
       (2, '系统默认（有参）', 'DEFAULT', 'ryTask.ryParams(\'ry\')', '0/15 * * * * ?', '3', '1', '1', 'admin',
        '2025-11-30 14:50:32', '', NULL, ''),
       (3, '系统默认（多参）', 'DEFAULT', 'ryTask.ryMultipleParams(\'ry\', true, 2000L, 316.50D, 100)', '0/20 * * * * ?',
        '3', '1', '1', 'admin', '2025-11-30 14:50:32', '', NULL, '');
/*!40000 ALTER TABLE `sys_job` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `sys_job_log`
--

DROP TABLE IF EXISTS `sys_job_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_job_log`
(
    `job_log_id`     bigint       NOT NULL AUTO_INCREMENT COMMENT '任务日志ID',
    `job_name`       varchar(64)  NOT NULL COMMENT '任务名称',
    `job_group`      varchar(64)  NOT NULL COMMENT '任务组名',
    `invoke_target`  varchar(500) NOT NULL COMMENT '调用目标字符串',
    `job_message`    varchar(500)  DEFAULT NULL COMMENT '日志信息',
    `status`         char(1)       DEFAULT '0' COMMENT '执行状态（0正常 1失败）',
    `exception_info` varchar(2000) DEFAULT '' COMMENT '异常信息',
    `create_time`    datetime      DEFAULT NULL COMMENT '创建时间',
    PRIMARY KEY (`job_log_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='定时任务调度日志表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_job_log`
--

LOCK
TABLES `sys_job_log` WRITE;
/*!40000 ALTER TABLE `sys_job_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `sys_job_log` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `sys_logininfor`
--

DROP TABLE IF EXISTS `sys_logininfor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_logininfor`
(
    `info_id`        bigint NOT NULL AUTO_INCREMENT COMMENT '访问ID',
    `user_name`      varchar(50)  DEFAULT '' COMMENT '用户账号',
    `ipaddr`         varchar(128) DEFAULT '' COMMENT '登录IP地址',
    `login_location` varchar(255) DEFAULT '' COMMENT '登录地点',
    `browser`        varchar(50)  DEFAULT '' COMMENT '浏览器类型',
    `os`             varchar(50)  DEFAULT '' COMMENT '操作系统',
    `status`         char(1)      DEFAULT '0' COMMENT '登录状态（0成功 1失败）',
    `msg`            varchar(255) DEFAULT '' COMMENT '提示消息',
    `login_time`     datetime     DEFAULT NULL COMMENT '访问时间',
    PRIMARY KEY (`info_id`),
    KEY              `idx_sys_logininfor_s` (`status`),
    KEY              `idx_sys_logininfor_lt` (`login_time`)
) ENGINE=InnoDB AUTO_INCREMENT=107 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='系统访问记录';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_logininfor`
--

LOCK
TABLES `sys_logininfor` WRITE;
/*!40000 ALTER TABLE `sys_logininfor` DISABLE KEYS */;
INSERT INTO `sys_logininfor`
VALUES (100, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-02 20:46:17'),
       (101, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-02 22:22:49'),
       (102, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-03 15:57:52'),
       (103, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-03 17:03:39'),
       (104, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-03 18:14:41'),
       (105, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-03 19:22:02'),
       (106, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-03 21:02:16');
/*!40000 ALTER TABLE `sys_logininfor` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `sys_menu`
--

DROP TABLE IF EXISTS `sys_menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_menu`
(
    `menu_id`     bigint      NOT NULL AUTO_INCREMENT COMMENT '菜单ID',
    `menu_name`   varchar(50) NOT NULL COMMENT '菜单名称',
    `parent_id`   bigint       DEFAULT '0' COMMENT '父菜单ID',
    `order_num`   int          DEFAULT '0' COMMENT '显示顺序',
    `path`        varchar(200) DEFAULT '' COMMENT '路由地址',
    `component`   varchar(255) DEFAULT NULL COMMENT '组件路径',
    `query`       varchar(255) DEFAULT NULL COMMENT '路由参数',
    `route_name`  varchar(50)  DEFAULT '' COMMENT '路由名称',
    `is_frame`    int          DEFAULT '1' COMMENT '是否为外链（0是 1否）',
    `is_cache`    int          DEFAULT '0' COMMENT '是否缓存（0缓存 1不缓存）',
    `menu_type`   char(1)      DEFAULT '' COMMENT '菜单类型（M目录 C菜单 F按钮）',
    `visible`     char(1)      DEFAULT '0' COMMENT '菜单状态（0显示 1隐藏）',
    `status`      char(1)      DEFAULT '0' COMMENT '菜单状态（0正常 1停用）',
    `perms`       varchar(100) DEFAULT NULL COMMENT '权限标识',
    `icon`        varchar(100) DEFAULT '#' COMMENT '菜单图标',
    `create_by`   varchar(64)  DEFAULT '' COMMENT '创建者',
    `create_time` datetime     DEFAULT NULL COMMENT '创建时间',
    `update_by`   varchar(64)  DEFAULT '' COMMENT '更新者',
    `update_time` datetime     DEFAULT NULL COMMENT '更新时间',
    `remark`      varchar(500) DEFAULT '' COMMENT '备注',
    PRIMARY KEY (`menu_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2172 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='菜单权限表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_menu`
--

LOCK
TABLES `sys_menu` WRITE;
/*!40000 ALTER TABLE `sys_menu` DISABLE KEYS */;
INSERT INTO `sys_menu`
VALUES (1, '系统管理', 0, 1, 'system', NULL, '', '', 1, 0, 'M', '0', '0', '', 'system', 'admin', '2025-11-30 14:50:30',
        '', NULL, '系统管理目录'),
       (2, '系统监控', 0, 2, 'monitor', NULL, '', '', 1, 0, 'M', '0', '0', '', 'monitor', 'admin',
        '2025-11-30 14:50:30', '', NULL, '系统监控目录'),
       (3, '系统工具', 0, 3, 'tool', NULL, '', '', 1, 0, 'M', '0', '0', '', 'tool', 'admin', '2025-11-30 14:50:30', '',
        NULL, '系统工具目录'),
       (4, '若依官网', 0, 4, 'http://ruoyi.vip', NULL, '', '', 0, 0, 'M', '0', '0', '', 'guide', 'admin',
        '2025-11-30 14:50:30', '', NULL, '若依官网地址'),
       (100, '用户管理', 1, 1, 'user', 'system/user/index', '', '', 1, 0, 'C', '0', '0', 'system:user:list', 'user',
        'admin', '2025-11-30 14:50:30', '', NULL, '用户管理菜单'),
       (101, '角色管理', 1, 2, 'role', 'system/role/index', '', '', 1, 0, 'C', '0', '0', 'system:role:list', 'peoples',
        'admin', '2025-11-30 14:50:30', '', NULL, '角色管理菜单'),
       (102, '菜单管理', 1, 3, 'menu', 'system/menu/index', '', '', 1, 0, 'C', '0', '0', 'system:menu:list',
        'tree-table', 'admin', '2025-11-30 14:50:30', '', NULL, '菜单管理菜单'),
       (103, '部门管理', 1, 4, 'dept', 'system/dept/index', '', '', 1, 0, 'C', '0', '0', 'system:dept:list', 'tree',
        'admin', '2025-11-30 14:50:30', '', NULL, '部门管理菜单'),
       (104, '岗位管理', 1, 5, 'post', 'system/post/index', '', '', 1, 0, 'C', '0', '0', 'system:post:list', 'post',
        'admin', '2025-11-30 14:50:30', '', NULL, '岗位管理菜单'),
       (105, '字典管理', 1, 6, 'dict', 'system/dict/index', '', '', 1, 0, 'C', '0', '0', 'system:dict:list', 'dict',
        'admin', '2025-11-30 14:50:30', '', NULL, '字典管理菜单'),
       (106, '参数设置', 1, 7, 'config', 'system/config/index', '', '', 1, 0, 'C', '0', '0', 'system:config:list',
        'edit', 'admin', '2025-11-30 14:50:30', '', NULL, '参数设置菜单'),
       (107, '通知公告', 1, 8, 'notice', 'system/notice/index', '', '', 1, 0, 'C', '0', '0', 'system:notice:list',
        'message', 'admin', '2025-11-30 14:50:30', '', NULL, '通知公告菜单'),
       (108, '日志管理', 1, 9, 'log', '', '', '', 1, 0, 'M', '0', '0', '', 'log', 'admin', '2025-11-30 14:50:30', '',
        NULL, '日志管理菜单'),
       (109, '在线用户', 2, 1, 'online', 'monitor/online/index', '', '', 1, 0, 'C', '0', '0', 'monitor:online:list',
        'online', 'admin', '2025-11-30 14:50:30', '', NULL, '在线用户菜单'),
       (110, '定时任务', 2, 2, 'job', 'monitor/job/index', '', '', 1, 0, 'C', '0', '0', 'monitor:job:list', 'job',
        'admin', '2025-11-30 14:50:30', '', NULL, '定时任务菜单'),
       (111, '数据监控', 2, 3, 'druid', 'monitor/druid/index', '', '', 1, 0, 'C', '0', '0', 'monitor:druid:list',
        'druid', 'admin', '2025-11-30 14:50:30', '', NULL, '数据监控菜单'),
       (112, '服务监控', 2, 4, 'server', 'monitor/server/index', '', '', 1, 0, 'C', '0', '0', 'monitor:server:list',
        'server', 'admin', '2025-11-30 14:50:30', '', NULL, '服务监控菜单'),
       (113, '缓存监控', 2, 5, 'cache', 'monitor/cache/index', '', '', 1, 0, 'C', '0', '0', 'monitor:cache:list',
        'redis', 'admin', '2025-11-30 14:50:30', '', NULL, '缓存监控菜单'),
       (114, '缓存列表', 2, 6, 'cacheList', 'monitor/cache/list', '', '', 1, 0, 'C', '0', '0', 'monitor:cache:list',
        'redis-list', 'admin', '2025-11-30 14:50:30', '', NULL, '缓存列表菜单'),
       (115, '表单构建', 3, 1, 'build', 'tool/build/index', '', '', 1, 0, 'C', '0', '0', 'tool:build:list', 'build',
        'admin', '2025-11-30 14:50:30', '', NULL, '表单构建菜单'),
       (116, '代码生成', 3, 2, 'gen', 'tool/gen/index', '', '', 1, 0, 'C', '0', '0', 'tool:gen:list', 'code', 'admin',
        '2025-11-30 14:50:30', '', NULL, '代码生成菜单'),
       (117, '系统接口', 3, 3, 'swagger', 'tool/swagger/index', '', '', 1, 0, 'C', '0', '0', 'tool:swagger:list',
        'swagger', 'admin', '2025-11-30 14:50:30', '', NULL, '系统接口菜单'),
       (500, '操作日志', 108, 1, 'operlog', 'monitor/operlog/index', '', '', 1, 0, 'C', '0', '0',
        'monitor:operlog:list', 'form', 'admin', '2025-11-30 14:50:30', '', NULL, '操作日志菜单'),
       (501, '登录日志', 108, 2, 'logininfor', 'monitor/logininfor/index', '', '', 1, 0, 'C', '0', '0',
        'monitor:logininfor:list', 'logininfor', 'admin', '2025-11-30 14:50:30', '', NULL, '登录日志菜单'),
       (1000, '用户查询', 100, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:query', '#', 'admin',
        '2025-11-30 14:50:30', '', NULL, ''),
       (1001, '用户新增', 100, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:add', '#', 'admin',
        '2025-11-30 14:50:30', '', NULL, ''),
       (1002, '用户修改', 100, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:edit', '#', 'admin',
        '2025-11-30 14:50:30', '', NULL, ''),
       (1003, '用户删除', 100, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:remove', '#', 'admin',
        '2025-11-30 14:50:30', '', NULL, ''),
       (1004, '用户导出', 100, 5, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:export', '#', 'admin',
        '2025-11-30 14:50:30', '', NULL, ''),
       (1005, '用户导入', 100, 6, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:import', '#', 'admin',
        '2025-11-30 14:50:30', '', NULL, ''),
       (1006, '重置密码', 100, 7, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:resetPwd', '#', 'admin',
        '2025-11-30 14:50:30', '', NULL, ''),
       (1007, '角色查询', 101, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:query', '#', 'admin',
        '2025-11-30 14:50:30', '', NULL, ''),
       (1008, '角色新增', 101, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:add', '#', 'admin',
        '2025-11-30 14:50:30', '', NULL, ''),
       (1009, '角色修改', 101, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:edit', '#', 'admin',
        '2025-11-30 14:50:30', '', NULL, ''),
       (1010, '角色删除', 101, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:remove', '#', 'admin',
        '2025-11-30 14:50:30', '', NULL, ''),
       (1011, '角色导出', 101, 5, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:export', '#', 'admin',
        '2025-11-30 14:50:30', '', NULL, ''),
       (1012, '菜单查询', 102, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:query', '#', 'admin',
        '2025-11-30 14:50:30', '', NULL, ''),
       (1013, '菜单新增', 102, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:add', '#', 'admin',
        '2025-11-30 14:50:30', '', NULL, ''),
       (1014, '菜单修改', 102, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:edit', '#', 'admin',
        '2025-11-30 14:50:30', '', NULL, ''),
       (1015, '菜单删除', 102, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:remove', '#', 'admin',
        '2025-11-30 14:50:30', '', NULL, ''),
       (1016, '部门查询', 103, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:dept:query', '#', 'admin',
        '2025-11-30 14:50:30', '', NULL, ''),
       (1017, '部门新增', 103, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:dept:add', '#', 'admin',
        '2025-11-30 14:50:30', '', NULL, ''),
       (1018, '部门修改', 103, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:dept:edit', '#', 'admin',
        '2025-11-30 14:50:30', '', NULL, ''),
       (1019, '部门删除', 103, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:dept:remove', '#', 'admin',
        '2025-11-30 14:50:30', '', NULL, ''),
       (1020, '岗位查询', 104, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:query', '#', 'admin',
        '2025-11-30 14:50:30', '', NULL, ''),
       (1021, '岗位新增', 104, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:add', '#', 'admin',
        '2025-11-30 14:50:30', '', NULL, ''),
       (1022, '岗位修改', 104, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:edit', '#', 'admin',
        '2025-11-30 14:50:30', '', NULL, ''),
       (1023, '岗位删除', 104, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:remove', '#', 'admin',
        '2025-11-30 14:50:30', '', NULL, ''),
       (1024, '岗位导出', 104, 5, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:export', '#', 'admin',
        '2025-11-30 14:50:30', '', NULL, ''),
       (1025, '字典查询', 105, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:query', '#', 'admin',
        '2025-11-30 14:50:30', '', NULL, ''),
       (1026, '字典新增', 105, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:add', '#', 'admin',
        '2025-11-30 14:50:30', '', NULL, ''),
       (1027, '字典修改', 105, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:edit', '#', 'admin',
        '2025-11-30 14:50:30', '', NULL, ''),
       (1028, '字典删除', 105, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:remove', '#', 'admin',
        '2025-11-30 14:50:30', '', NULL, ''),
       (1029, '字典导出', 105, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:export', '#', 'admin',
        '2025-11-30 14:50:30', '', NULL, ''),
       (1030, '参数查询', 106, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:query', '#', 'admin',
        '2025-11-30 14:50:30', '', NULL, ''),
       (1031, '参数新增', 106, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:add', '#', 'admin',
        '2025-11-30 14:50:30', '', NULL, ''),
       (1032, '参数修改', 106, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:edit', '#', 'admin',
        '2025-11-30 14:50:30', '', NULL, ''),
       (1033, '参数删除', 106, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:remove', '#', 'admin',
        '2025-11-30 14:50:30', '', NULL, ''),
       (1034, '参数导出', 106, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:export', '#', 'admin',
        '2025-11-30 14:50:30', '', NULL, ''),
       (1035, '公告查询', 107, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:query', '#', 'admin',
        '2025-11-30 14:50:30', '', NULL, ''),
       (1036, '公告新增', 107, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:add', '#', 'admin',
        '2025-11-30 14:50:30', '', NULL, ''),
       (1037, '公告修改', 107, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:edit', '#', 'admin',
        '2025-11-30 14:50:30', '', NULL, ''),
       (1038, '公告删除', 107, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:remove', '#', 'admin',
        '2025-11-30 14:50:30', '', NULL, ''),
       (1039, '操作查询', 500, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:query', '#', 'admin',
        '2025-11-30 14:50:30', '', NULL, ''),
       (1040, '操作删除', 500, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:remove', '#', 'admin',
        '2025-11-30 14:50:30', '', NULL, ''),
       (1041, '日志导出', 500, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:export', '#', 'admin',
        '2025-11-30 14:50:30', '', NULL, ''),
       (1042, '登录查询', 501, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:query', '#', 'admin',
        '2025-11-30 14:50:30', '', NULL, ''),
       (1043, '登录删除', 501, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:remove', '#', 'admin',
        '2025-11-30 14:50:31', '', NULL, ''),
       (1044, '日志导出', 501, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:export', '#', 'admin',
        '2025-11-30 14:50:31', '', NULL, ''),
       (1045, '账户解锁', 501, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:unlock', '#', 'admin',
        '2025-11-30 14:50:31', '', NULL, ''),
       (1046, '在线查询', 109, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:online:query', '#', 'admin',
        '2025-11-30 14:50:31', '', NULL, ''),
       (1047, '批量强退', 109, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:online:batchLogout', '#', 'admin',
        '2025-11-30 14:50:31', '', NULL, ''),
       (1048, '单条强退', 109, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:online:forceLogout', '#', 'admin',
        '2025-11-30 14:50:31', '', NULL, ''),
       (1049, '任务查询', 110, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:query', '#', 'admin',
        '2025-11-30 14:50:31', '', NULL, ''),
       (1050, '任务新增', 110, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:add', '#', 'admin',
        '2025-11-30 14:50:31', '', NULL, ''),
       (1051, '任务修改', 110, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:edit', '#', 'admin',
        '2025-11-30 14:50:31', '', NULL, ''),
       (1052, '任务删除', 110, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:remove', '#', 'admin',
        '2025-11-30 14:50:31', '', NULL, ''),
       (1053, '状态修改', 110, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:changeStatus', '#', 'admin',
        '2025-11-30 14:50:31', '', NULL, ''),
       (1054, '任务导出', 110, 6, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:export', '#', 'admin',
        '2025-11-30 14:50:31', '', NULL, ''),
       (1055, '生成查询', 116, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:query', '#', 'admin',
        '2025-11-30 14:50:31', '', NULL, ''),
       (1056, '生成修改', 116, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:edit', '#', 'admin',
        '2025-11-30 14:50:31', '', NULL, ''),
       (1057, '生成删除', 116, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:remove', '#', 'admin',
        '2025-11-30 14:50:31', '', NULL, ''),
       (1058, '导入代码', 116, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:import', '#', 'admin',
        '2025-11-30 14:50:31', '', NULL, ''),
       (1059, '预览代码', 116, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:preview', '#', 'admin',
        '2025-11-30 14:50:31', '', NULL, ''),
       (1060, '生成代码', 116, 6, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:code', '#', 'admin',
        '2025-11-30 14:50:31', '', NULL, ''),
       (2000, '量头管理', 2007, 1, 'scale', 'scale/scale/index', NULL, '', 1, 0, 'C', '0', '0', 'scale:scale:list',
        'dict', 'admin', '2025-12-01 20:37:56', 'admin', '2025-12-02 20:55:05', '量头管理菜单'),
       (2001, '量头管理查询', 2000, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'scale:scale:query', '#', 'admin',
        '2025-12-01 20:37:56', '', NULL, ''),
       (2002, '量头管理新增', 2000, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'scale:scale:add', '#', 'admin',
        '2025-12-01 20:37:56', '', NULL, ''),
       (2003, '量头管理修改', 2000, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'scale:scale:edit', '#', 'admin',
        '2025-12-01 20:37:56', '', NULL, ''),
       (2004, '量头管理删除', 2000, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'scale:scale:remove', '#', 'admin',
        '2025-12-01 20:37:56', '', NULL, ''),
       (2005, '量头管理导出', 2000, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'scale:scale:export', '#', 'admin',
        '2025-12-01 20:37:56', '', NULL, ''),
       (2006, '基础信息', 0, 5, '/base', NULL, NULL, '', 1, 0, 'M', '0', '0', '', 'message', 'admin',
        '2025-12-02 20:47:03', 'admin', '2025-12-02 20:49:50', ''),
       (2007, '量表管理', 0, 6, '/scale', NULL, NULL, '', 1, 0, 'M', '0', '0', '', 'table', 'admin',
        '2025-12-02 20:47:50', 'admin', '2025-12-03 21:00:30', ''),
       (2008, '干预管理', 0, 7, '/intervention', NULL, NULL, '', 1, 0, 'M', '0', '0', '', 'dict', 'admin',
        '2025-12-02 20:48:55', 'admin', '2025-12-02 20:50:05', ''),
       (2009, '信息采集', 0, 8, '/collect', NULL, NULL, '', 1, 0, 'M', '0', '0', NULL, 'message', 'admin',
        '2025-12-02 20:51:03', '', NULL, ''),
       (2010, '统计分析', 0, 9, 'analysis', NULL, NULL, '', 1, 0, 'M', '0', '0', NULL, 'chart', 'admin',
        '2025-12-02 20:53:05', '', NULL, ''),
       (2011, '问卷管理', 0, 10, '/questionnaire', NULL, NULL, '', 1, 0, 'M', '0', '0', NULL, 'question', 'admin',
        '2025-12-02 20:53:45', '', NULL, ''),
       (2012, '干预方案', 2008, 0, '/plan', NULL, NULL, '', 1, 0, 'M', '0', '0', NULL, 'example', 'admin',
        '2025-12-02 23:08:16', '', NULL, ''),
       (2013, '干预记录', 2008, 1, '/record', NULL, NULL, '', 1, 0, 'M', '0', '0', NULL, 'redis-list', 'admin',
        '2025-12-02 23:09:03', '', NULL, ''),
       (2014, '运功处方', 2008, 2, '/prescription', NULL, NULL, '', 1, 0, 'M', '0', '0', NULL, 'clipboard', 'admin',
        '2025-12-02 23:09:50', '', NULL, ''),
       (2015, '老人信息', 2006, 0, '/olderinfo', NULL, NULL, '', 1, 0, 'M', '0', '0', NULL, 'peoples', 'admin',
        '2025-12-02 23:26:33', '', NULL, ''),
       (2016, '题目管理', 2007, 1, 'question', 'question/question/index', NULL, '', 1, 0, 'C', '0', '0',
        'question:question:list', '#', 'admin', '2025-12-03 20:49:59', '', NULL, '题目管理菜单'),
       (2017, '题目管理查询', 2016, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'question:question:query', '#', 'admin',
        '2025-12-03 20:49:59', '', NULL, ''),
       (2018, '题目管理新增', 2016, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'question:question:add', '#', 'admin',
        '2025-12-03 20:49:59', '', NULL, ''),
       (2019, '题目管理修改', 2016, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'question:question:edit', '#', 'admin',
        '2025-12-03 20:49:59', '', NULL, ''),
       (2020, '题目管理删除', 2016, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'question:question:remove', '#', 'admin',
        '2025-12-03 20:49:59', '', NULL, ''),
       (2021, '题目管理导出', 2016, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'question:question:export', '#', 'admin',
        '2025-12-03 20:49:59', '', NULL, ''),
       (2022, '得分管理', 2007, 1, 'score', 'score/score/index', NULL, '', 1, 0, 'C', '0', '0', 'score:score:list', '#',
        'admin', '2025-12-03 20:49:59', '', NULL, '得分管理菜单'),
       (2023, '得分管理查询', 2022, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'score:score:query', '#', 'admin',
        '2025-12-03 20:49:59', '', NULL, ''),
       (2024, '得分管理新增', 2022, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'score:score:add', '#', 'admin',
        '2025-12-03 20:49:59', '', NULL, ''),
       (2025, '得分管理修改', 2022, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'score:score:edit', '#', 'admin',
        '2025-12-03 20:49:59', '', NULL, ''),
       (2026, '得分管理删除', 2022, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'score:score:remove', '#', 'admin',
        '2025-12-03 20:49:59', '', NULL, ''),
       (2027, '得分管理导出', 2022, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'score:score:export', '#', 'admin',
        '2025-12-03 20:49:59', '', NULL, ''),
       (2028, '板块管理', 2007, 1, 'section', 'section/section/index', NULL, '', 1, 0, 'C', '0', '0',
        'section:section:list', '#', 'admin', '2025-12-03 20:49:59', '', NULL, '板块管理菜单'),
       (2029, '板块管理查询', 2028, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'section:section:query', '#', 'admin',
        '2025-12-03 20:49:59', '', NULL, ''),
       (2030, '板块管理新增', 2028, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'section:section:add', '#', 'admin',
        '2025-12-03 20:49:59', '', NULL, ''),
       (2031, '板块管理修改', 2028, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'section:section:edit', '#', 'admin',
        '2025-12-03 20:49:59', '', NULL, ''),
       (2032, '板块管理删除', 2028, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'section:section:remove', '#', 'admin',
        '2025-12-03 20:49:59', '', NULL, ''),
       (2033, '板块管理导出', 2028, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'section:section:export', '#', 'admin',
        '2025-12-03 20:49:59', '', NULL, ''),
       (2034, '志愿关联', 2009, 1, 'volunteerUser', 'volunteerUser/volunteerUser/index', NULL, '', 1, 0, 'C', '0', '0',
        'volunteerUser:volunteerUser:list', '#', 'admin', '2025-12-03 20:49:59', '', NULL, '志愿关联菜单'),
       (2035, '志愿关联查询', 2034, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'volunteerUser:volunteerUser:query', '#',
        'admin', '2025-12-03 20:49:59', '', NULL, ''),
       (2036, '志愿关联新增', 2034, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'volunteerUser:volunteerUser:add', '#',
        'admin', '2025-12-03 20:49:59', '', NULL, ''),
       (2037, '志愿关联修改', 2034, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'volunteerUser:volunteerUser:edit', '#',
        'admin', '2025-12-03 20:49:59', '', NULL, ''),
       (2038, '志愿关联删除', 2034, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'volunteerUser:volunteerUser:remove',
        '#', 'admin', '2025-12-03 20:49:59', '', NULL, ''),
       (2039, '志愿关联导出', 2034, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'volunteerUser:volunteerUser:export',
        '#', 'admin', '2025-12-03 20:49:59', '', NULL, ''),
       (2040, '答题记录', 2009, 1, 'answer', 'answer/answer/index', NULL, '', 1, 0, 'C', '0', '0', 'answer:answer:list',
        '#', 'admin', '2025-12-03 20:49:59', '', NULL, '答题记录菜单'),
       (2041, '答题记录查询', 2040, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'answer:answer:query', '#', 'admin',
        '2025-12-03 20:49:59', '', NULL, ''),
       (2042, '答题记录新增', 2040, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'answer:answer:add', '#', 'admin',
        '2025-12-03 20:49:59', '', NULL, ''),
       (2043, '答题记录修改', 2040, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'answer:answer:edit', '#', 'admin',
        '2025-12-03 20:49:59', '', NULL, ''),
       (2044, '答题记录删除', 2040, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'answer:answer:remove', '#', 'admin',
        '2025-12-03 20:49:59', '', NULL, ''),
       (2045, '答题记录导出', 2040, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'answer:answer:export', '#', 'admin',
        '2025-12-03 20:49:59', '', NULL, ''),
       (2046, '加权得分', 2010, 1, 'scaleResult', 'scaleResult/scaleResult/index', NULL, '', 1, 0, 'C', '0', '0',
        'scaleResult:scaleResult:list', '#', 'admin', '2025-12-03 20:49:59', '', NULL, '加权得分菜单'),
       (2047, '加权得分查询', 2046, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'scaleResult:scaleResult:query', '#',
        'admin', '2025-12-03 20:49:59', '', NULL, ''),
       (2048, '加权得分新增', 2046, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'scaleResult:scaleResult:add', '#',
        'admin', '2025-12-03 20:49:59', '', NULL, ''),
       (2049, '加权得分修改', 2046, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'scaleResult:scaleResult:edit', '#',
        'admin', '2025-12-03 20:49:59', '', NULL, ''),
       (2050, '加权得分删除', 2046, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'scaleResult:scaleResult:remove', '#',
        'admin', '2025-12-03 20:49:59', '', NULL, ''),
       (2051, '加权得分导出', 2046, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'scaleResult:scaleResult:export', '#',
        'admin', '2025-12-03 20:49:59', '', NULL, ''),
       (2052, '问头管理', 2011, 1, 'questionnaire', 'questionnaire/questionnaire/index', NULL, '', 1, 0, 'C', '0', '0',
        'questionnaire:questionnaire:list', '#', 'admin', '2025-12-03 20:49:59', '', NULL, '问头管理菜单'),
       (2053, '问头管理查询', 2052, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'questionnaire:questionnaire:query', '#',
        'admin', '2025-12-03 20:49:59', '', NULL, ''),
       (2054, '问头管理新增', 2052, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'questionnaire:questionnaire:add', '#',
        'admin', '2025-12-03 20:49:59', '', NULL, ''),
       (2055, '问头管理修改', 2052, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'questionnaire:questionnaire:edit', '#',
        'admin', '2025-12-03 20:49:59', '', NULL, ''),
       (2056, '问头管理删除', 2052, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'questionnaire:questionnaire:remove',
        '#', 'admin', '2025-12-03 20:49:59', '', NULL, ''),
       (2057, '问头管理导出', 2052, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'questionnaire:questionnaire:export',
        '#', 'admin', '2025-12-03 20:49:59', '', NULL, ''),
       (2058, '干预策略', 2012, 1, 'strategy', 'strategy/strategy/index', NULL, '', 1, 0, 'C', '0', '0',
        'strategy:strategy:list', '#', 'admin', '2025-12-03 20:49:59', '', NULL, '干预策略菜单'),
       (2059, '干预策略查询', 2058, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'strategy:strategy:query', '#', 'admin',
        '2025-12-03 20:49:59', '', NULL, ''),
       (2060, '干预策略新增', 2058, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'strategy:strategy:add', '#', 'admin',
        '2025-12-03 20:49:59', '', NULL, ''),
       (2061, '干预策略修改', 2058, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'strategy:strategy:edit', '#', 'admin',
        '2025-12-03 20:49:59', '', NULL, ''),
       (2062, '干预策略删除', 2058, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'strategy:strategy:remove', '#', 'admin',
        '2025-12-03 20:49:59', '', NULL, ''),
       (2063, '干预策略导出', 2058, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'strategy:strategy:export', '#', 'admin',
        '2025-12-03 20:49:59', '', NULL, ''),
       (2064, '指导资料', 2012, 1, 'material', 'material/material/index', NULL, '', 1, 0, 'C', '0', '0',
        'material:material:list', '#', 'admin', '2025-12-03 20:52:54', '', NULL, '指导资料菜单'),
       (2065, '指导资料查询', 2064, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'material:material:query', '#', 'admin',
        '2025-12-03 20:52:54', '', NULL, ''),
       (2066, '指导资料新增', 2064, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'material:material:add', '#', 'admin',
        '2025-12-03 20:52:54', '', NULL, ''),
       (2067, '指导资料修改', 2064, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'material:material:edit', '#', 'admin',
        '2025-12-03 20:52:54', '', NULL, ''),
       (2068, '指导资料删除', 2064, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'material:material:remove', '#', 'admin',
        '2025-12-03 20:52:54', '', NULL, ''),
       (2069, '指导资料导出', 2064, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'material:material:export', '#', 'admin',
        '2025-12-03 20:52:54', '', NULL, ''),
       (2070, '干预模式', 2012, 1, 'mode', 'mode/mode/index', NULL, '', 1, 0, 'C', '0', '0', 'mode:mode:list', '#',
        'admin', '2025-12-03 20:52:54', '', NULL, '干预模式菜单'),
       (2071, '干预模式查询', 2070, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'mode:mode:query', '#', 'admin',
        '2025-12-03 20:52:54', '', NULL, ''),
       (2072, '干预模式新增', 2070, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'mode:mode:add', '#', 'admin',
        '2025-12-03 20:52:54', '', NULL, ''),
       (2073, '干预模式修改', 2070, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'mode:mode:edit', '#', 'admin',
        '2025-12-03 20:52:54', '', NULL, ''),
       (2074, '干预模式删除', 2070, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'mode:mode:remove', '#', 'admin',
        '2025-12-03 20:52:54', '', NULL, ''),
       (2075, '干预模式导出', 2070, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'mode:mode:export', '#', 'admin',
        '2025-12-03 20:52:54', '', NULL, ''),
       (2076, '志愿工量', 2013, 1, 'work', 'work/work/index', NULL, '', 1, 0, 'C', '0', '0', 'work:work:list', '#',
        'admin', '2025-12-03 21:04:50', '', NULL, '志愿工量菜单'),
       (2077, '志愿工量查询', 2076, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'work:work:query', '#', 'admin',
        '2025-12-03 21:04:50', '', NULL, ''),
       (2078, '志愿工量新增', 2076, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'work:work:add', '#', 'admin',
        '2025-12-03 21:04:50', '', NULL, ''),
       (2079, '志愿工量修改', 2076, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'work:work:edit', '#', 'admin',
        '2025-12-03 21:04:50', '', NULL, ''),
       (2080, '志愿工量删除', 2076, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'work:work:remove', '#', 'admin',
        '2025-12-03 21:04:50', '', NULL, ''),
       (2081, '志愿工量导出', 2076, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'work:work:export', '#', 'admin',
        '2025-12-03 21:04:50', '', NULL, ''),
       (2082, '指导记录', 2013, 1, 'guidance', 'guidance/guidance/index', NULL, '', 1, 0, 'C', '0', '0',
        'guidance:guidance:list', '#', 'admin', '2025-12-03 21:04:50', '', NULL, '指导记录菜单'),
       (2083, '指导记录查询', 2082, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'guidance:guidance:query', '#', 'admin',
        '2025-12-03 21:04:50', '', NULL, ''),
       (2084, '指导记录新增', 2082, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'guidance:guidance:add', '#', 'admin',
        '2025-12-03 21:04:50', '', NULL, ''),
       (2085, '指导记录修改', 2082, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'guidance:guidance:edit', '#', 'admin',
        '2025-12-03 21:04:50', '', NULL, ''),
       (2086, '指导记录删除', 2082, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'guidance:guidance:remove', '#', 'admin',
        '2025-12-03 21:04:50', '', NULL, ''),
       (2087, '指导记录导出', 2082, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'guidance:guidance:export', '#', 'admin',
        '2025-12-03 21:04:50', '', NULL, ''),
       (2088, '处方类别', 2014, 1, 'category', 'category/category/index', NULL, '', 1, 0, 'C', '0', '0',
        'category:category:list', '#', 'admin', '2025-12-03 21:08:35', '', NULL, '处方类别菜单'),
       (2089, '处方类别查询', 2088, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'category:category:query', '#', 'admin',
        '2025-12-03 21:08:35', '', NULL, ''),
       (2090, '处方类别新增', 2088, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'category:category:add', '#', 'admin',
        '2025-12-03 21:08:35', '', NULL, ''),
       (2091, '处方类别修改', 2088, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'category:category:edit', '#', 'admin',
        '2025-12-03 21:08:35', '', NULL, ''),
       (2092, '处方类别删除', 2088, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'category:category:remove', '#', 'admin',
        '2025-12-03 21:08:35', '', NULL, ''),
       (2093, '处方类别导出', 2088, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'category:category:export', '#', 'admin',
        '2025-12-03 21:08:35', '', NULL, ''),
       (2094, '处方内容', 2014, 1, 'item', 'item/item/index', NULL, '', 1, 0, 'C', '0', '0', 'item:item:list', '#',
        'admin', '2025-12-03 21:08:35', '', NULL, '处方内容菜单'),
       (2095, '处方内容查询', 2094, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'item:item:query', '#', 'admin',
        '2025-12-03 21:08:35', '', NULL, ''),
       (2096, '处方内容新增', 2094, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'item:item:add', '#', 'admin',
        '2025-12-03 21:08:35', '', NULL, ''),
       (2097, '处方内容修改', 2094, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'item:item:edit', '#', 'admin',
        '2025-12-03 21:08:35', '', NULL, ''),
       (2098, '处方内容删除', 2094, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'item:item:remove', '#', 'admin',
        '2025-12-03 21:08:35', '', NULL, ''),
       (2099, '处方内容导出', 2094, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'item:item:export', '#', 'admin',
        '2025-12-03 21:08:35', '', NULL, ''),
       (2100, '四省海拔', 2006, 1, 'elevation', 'elevation/elevation/index', NULL, '', 1, 0, 'C', '0', '0',
        'elevation:elevation:list', '#', 'admin', '2025-12-03 21:12:11', '', NULL, '四省海拔菜单'),
       (2101, '四省海拔查询', 2100, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'elevation:elevation:query', '#',
        'admin', '2025-12-03 21:12:11', '', NULL, ''),
       (2102, '四省海拔新增', 2100, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'elevation:elevation:add', '#', 'admin',
        '2025-12-03 21:12:11', '', NULL, ''),
       (2103, '四省海拔修改', 2100, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'elevation:elevation:edit', '#', 'admin',
        '2025-12-03 21:12:11', '', NULL, ''),
       (2104, '四省海拔删除', 2100, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'elevation:elevation:remove', '#',
        'admin', '2025-12-03 21:12:11', '', NULL, ''),
       (2105, '四省海拔导出', 2100, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'elevation:elevation:export', '#',
        'admin', '2025-12-03 21:12:11', '', NULL, ''),
       (2106, '行政区划', 2006, 1, 'division', 'division/division/index', NULL, '', 1, 0, 'C', '0', '0',
        'division:division:list', '#', 'admin', '2025-12-03 21:15:19', '', NULL, '行政区划菜单'),
       (2107, '行政区划查询', 2106, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'division:division:query', '#', 'admin',
        '2025-12-03 21:15:19', '', NULL, ''),
       (2108, '行政区划新增', 2106, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'division:division:add', '#', 'admin',
        '2025-12-03 21:15:19', '', NULL, ''),
       (2109, '行政区划修改', 2106, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'division:division:edit', '#', 'admin',
        '2025-12-03 21:15:19', '', NULL, ''),
       (2110, '行政区划删除', 2106, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'division:division:remove', '#', 'admin',
        '2025-12-03 21:15:19', '', NULL, ''),
       (2111, '行政区划导出', 2106, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'division:division:export', '#', 'admin',
        '2025-12-03 21:15:19', '', NULL, ''),
       (2112, '极简用户', 2006, 1, 'simpleUser', 'simpleUser/simpleUser/index', NULL, '', 1, 0, 'C', '0', '0',
        'simpleUser:simpleUser:list', '#', 'admin', '2025-12-03 21:25:48', '', NULL, '极简用户菜单'),
       (2113, '极简用户查询', 2112, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'simpleUser:simpleUser:query', '#',
        'admin', '2025-12-03 21:25:48', '', NULL, ''),
       (2114, '极简用户新增', 2112, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'simpleUser:simpleUser:add', '#',
        'admin', '2025-12-03 21:25:48', '', NULL, ''),
       (2115, '极简用户修改', 2112, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'simpleUser:simpleUser:edit', '#',
        'admin', '2025-12-03 21:25:48', '', NULL, ''),
       (2116, '极简用户删除', 2112, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'simpleUser:simpleUser:remove', '#',
        'admin', '2025-12-03 21:25:48', '', NULL, ''),
       (2117, '极简用户导出', 2112, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'simpleUser:simpleUser:export', '#',
        'admin', '2025-12-03 21:25:48', '', NULL, ''),
       (2118, '基本信息', 2015, 1, 'surveyUser', 'surveyUser/surveyUser/index', NULL, '', 1, 0, 'C', '0', '0',
        'surveyUser:surveyUser:list', '#', 'admin', '2025-12-03 21:27:45', '', NULL, '基本信息菜单'),
       (2119, '基本信息查询', 2118, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'surveyUser:surveyUser:query', '#',
        'admin', '2025-12-03 21:27:45', '', NULL, ''),
       (2120, '基本信息新增', 2118, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'surveyUser:surveyUser:add', '#',
        'admin', '2025-12-03 21:27:45', '', NULL, ''),
       (2121, '基本信息修改', 2118, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'surveyUser:surveyUser:edit', '#',
        'admin', '2025-12-03 21:27:45', '', NULL, ''),
       (2122, '基本信息删除', 2118, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'surveyUser:surveyUser:remove', '#',
        'admin', '2025-12-03 21:27:45', '', NULL, ''),
       (2123, '基本信息导出', 2118, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'surveyUser:surveyUser:export', '#',
        'admin', '2025-12-03 21:27:45', '', NULL, ''),
       (2124, '亲属关系', 2015, 1, 'familyRelation', 'familyRelation/familyRelation/index', NULL, '', 1, 0, 'C', '0',
        '0', 'familyRelation:familyRelation:list', '#', 'admin', '2025-12-03 21:30:37', '', NULL, '亲属关系菜单'),
       (2125, '亲属关系查询', 2124, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'familyRelation:familyRelation:query',
        '#', 'admin', '2025-12-03 21:30:37', '', NULL, ''),
       (2126, '亲属关系新增', 2124, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'familyRelation:familyRelation:add', '#',
        'admin', '2025-12-03 21:30:37', '', NULL, ''),
       (2127, '亲属关系修改', 2124, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'familyRelation:familyRelation:edit',
        '#', 'admin', '2025-12-03 21:30:37', '', NULL, ''),
       (2128, '亲属关系删除', 2124, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'familyRelation:familyRelation:remove',
        '#', 'admin', '2025-12-03 21:30:37', '', NULL, ''),
       (2129, '亲属关系导出', 2124, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'familyRelation:familyRelation:export',
        '#', 'admin', '2025-12-03 21:30:37', '', NULL, ''),
       (2130, '社会信息', 2015, 1, 'socialRelationship', 'socialRelationship/socialRelationship/index', NULL, '', 1, 0,
        'C', '0', '0', 'socialRelationship:socialRelationship:list', '#', 'admin', '2025-12-03 21:32:20', '', NULL,
        '社会信息菜单'),
       (2131, '社会信息查询', 2130, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0',
        'socialRelationship:socialRelationship:query', '#', 'admin', '2025-12-03 21:32:20', '', NULL, ''),
       (2132, '社会信息新增', 2130, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0',
        'socialRelationship:socialRelationship:add', '#', 'admin', '2025-12-03 21:32:20', '', NULL, ''),
       (2133, '社会信息修改', 2130, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0',
        'socialRelationship:socialRelationship:edit', '#', 'admin', '2025-12-03 21:32:20', '', NULL, ''),
       (2134, '社会信息删除', 2130, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0',
        'socialRelationship:socialRelationship:remove', '#', 'admin', '2025-12-03 21:32:20', '', NULL, ''),
       (2135, '社会信息导出', 2130, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0',
        'socialRelationship:socialRelationship:export', '#', 'admin', '2025-12-03 21:32:20', '', NULL, ''),
       (2136, '身体状态', 2015, 1, 'measurement', 'measurement/measurement/index', NULL, '', 1, 0, 'C', '0', '0',
        'measurement:measurement:list', '#', 'admin', '2025-12-03 21:34:09', '', NULL, '身体状态菜单'),
       (2137, '身体状态查询', 2136, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'measurement:measurement:query', '#',
        'admin', '2025-12-03 21:34:09', '', NULL, ''),
       (2138, '身体状态新增', 2136, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'measurement:measurement:add', '#',
        'admin', '2025-12-03 21:34:09', '', NULL, ''),
       (2139, '身体状态修改', 2136, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'measurement:measurement:edit', '#',
        'admin', '2025-12-03 21:34:09', '', NULL, ''),
       (2140, '身体状态删除', 2136, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'measurement:measurement:remove', '#',
        'admin', '2025-12-03 21:34:09', '', NULL, ''),
       (2141, '身体状态导出', 2136, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'measurement:measurement:export', '#',
        'admin', '2025-12-03 21:34:09', '', NULL, ''),
       (2142, '健康相关', 2015, 1, 'healthRelated', 'healthRelated/healthRelated/index', NULL, '', 1, 0, 'C', '0', '0',
        'healthRelated:healthRelated:list', '#', 'admin', '2025-12-03 21:35:25', '', NULL, '健康相关菜单'),
       (2143, '健康相关查询', 2142, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'healthRelated:healthRelated:query', '#',
        'admin', '2025-12-03 21:35:25', '', NULL, ''),
       (2144, '健康相关新增', 2142, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'healthRelated:healthRelated:add', '#',
        'admin', '2025-12-03 21:35:25', '', NULL, ''),
       (2145, '健康相关修改', 2142, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'healthRelated:healthRelated:edit', '#',
        'admin', '2025-12-03 21:35:25', '', NULL, ''),
       (2146, '健康相关删除', 2142, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'healthRelated:healthRelated:remove',
        '#', 'admin', '2025-12-03 21:35:25', '', NULL, ''),
       (2147, '健康相关导出', 2142, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'healthRelated:healthRelated:export',
        '#', 'admin', '2025-12-03 21:35:25', '', NULL, ''),
       (2148, '生活习惯', 2015, 1, 'lifestyle', 'lifestyle/lifestyle/index', NULL, '', 1, 0, 'C', '0', '0',
        'lifestyle:lifestyle:list', '#', 'admin', '2025-12-03 21:38:16', '', NULL, '生活习惯菜单'),
       (2149, '生活习惯查询', 2148, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'lifestyle:lifestyle:query', '#',
        'admin', '2025-12-03 21:38:16', '', NULL, ''),
       (2150, '生活习惯新增', 2148, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'lifestyle:lifestyle:add', '#', 'admin',
        '2025-12-03 21:38:16', '', NULL, ''),
       (2151, '生活习惯修改', 2148, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'lifestyle:lifestyle:edit', '#', 'admin',
        '2025-12-03 21:38:16', '', NULL, ''),
       (2152, '生活习惯删除', 2148, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'lifestyle:lifestyle:remove', '#',
        'admin', '2025-12-03 21:38:16', '', NULL, ''),
       (2153, '生活习惯导出', 2148, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'lifestyle:lifestyle:export', '#',
        'admin', '2025-12-03 21:38:16', '', NULL, ''),
       (2154, '病史信息', 2015, 1, 'medicalHistory', 'medicalHistory/medicalHistory/index', NULL, '', 1, 0, 'C', '0',
        '0', 'medicalHistory:medicalHistory:list', '#', 'admin', '2025-12-03 21:39:43', '', NULL, '病史信息菜单'),
       (2155, '病史信息查询', 2154, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'medicalHistory:medicalHistory:query',
        '#', 'admin', '2025-12-03 21:39:43', '', NULL, ''),
       (2156, '病史信息新增', 2154, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'medicalHistory:medicalHistory:add', '#',
        'admin', '2025-12-03 21:39:43', '', NULL, ''),
       (2157, '病史信息修改', 2154, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'medicalHistory:medicalHistory:edit',
        '#', 'admin', '2025-12-03 21:39:43', '', NULL, ''),
       (2158, '病史信息删除', 2154, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'medicalHistory:medicalHistory:remove',
        '#', 'admin', '2025-12-03 21:39:43', '', NULL, ''),
       (2159, '病史信息导出', 2154, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'medicalHistory:medicalHistory:export',
        '#', 'admin', '2025-12-03 21:39:43', '', NULL, ''),
       (2160, '专家信息', 2015, 1, 'expert', 'expert/expert/index', NULL, '', 1, 0, 'C', '0', '0', 'expert:expert:list',
        '#', 'admin', '2025-12-03 21:41:26', '', NULL, '专家信息菜单'),
       (2161, '专家信息查询', 2160, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'expert:expert:query', '#', 'admin',
        '2025-12-03 21:41:26', '', NULL, ''),
       (2162, '专家信息新增', 2160, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'expert:expert:add', '#', 'admin',
        '2025-12-03 21:41:26', '', NULL, ''),
       (2163, '专家信息修改', 2160, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'expert:expert:edit', '#', 'admin',
        '2025-12-03 21:41:26', '', NULL, ''),
       (2164, '专家信息删除', 2160, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'expert:expert:remove', '#', 'admin',
        '2025-12-03 21:41:26', '', NULL, ''),
       (2165, '专家信息导出', 2160, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'expert:expert:export', '#', 'admin',
        '2025-12-03 21:41:26', '', NULL, ''),
       (2166, '志愿信息', 2015, 1, 'volunteer', 'volunteer/volunteer/index', NULL, '', 1, 0, 'C', '0', '0',
        'volunteer:volunteer:list', '#', 'admin', '2025-12-03 21:43:41', '', NULL, '志愿信息菜单'),
       (2167, '志愿信息查询', 2166, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'volunteer:volunteer:query', '#',
        'admin', '2025-12-03 21:43:41', '', NULL, ''),
       (2168, '志愿信息新增', 2166, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'volunteer:volunteer:add', '#', 'admin',
        '2025-12-03 21:43:41', '', NULL, ''),
       (2169, '志愿信息修改', 2166, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'volunteer:volunteer:edit', '#', 'admin',
        '2025-12-03 21:43:41', '', NULL, ''),
       (2170, '志愿信息删除', 2166, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'volunteer:volunteer:remove', '#',
        'admin', '2025-12-03 21:43:41', '', NULL, ''),
       (2171, '志愿信息导出', 2166, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'volunteer:volunteer:export', '#',
        'admin', '2025-12-03 21:43:41', '', NULL, '');
/*!40000 ALTER TABLE `sys_menu` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `sys_notice`
--

DROP TABLE IF EXISTS `sys_notice`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_notice`
(
    `notice_id`      int         NOT NULL AUTO_INCREMENT COMMENT '公告ID',
    `notice_title`   varchar(50) NOT NULL COMMENT '公告标题',
    `notice_type`    char(1)     NOT NULL COMMENT '公告类型（1通知 2公告）',
    `notice_content` longblob COMMENT '公告内容',
    `status`         char(1)      DEFAULT '0' COMMENT '公告状态（0正常 1关闭）',
    `create_by`      varchar(64)  DEFAULT '' COMMENT '创建者',
    `create_time`    datetime     DEFAULT NULL COMMENT '创建时间',
    `update_by`      varchar(64)  DEFAULT '' COMMENT '更新者',
    `update_time`    datetime     DEFAULT NULL COMMENT '更新时间',
    `remark`         varchar(255) DEFAULT NULL COMMENT '备注',
    PRIMARY KEY (`notice_id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='通知公告表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_notice`
--

LOCK
TABLES `sys_notice` WRITE;
/*!40000 ALTER TABLE `sys_notice` DISABLE KEYS */;
INSERT INTO `sys_notice`
VALUES (1, '温馨提醒：2018-07-01 若依新版本发布啦', '2', _binary '新版本内容', '0', 'admin', '2025-11-30 14:50:32', '',
        NULL, '管理员'),
       (2, '维护通知：2018-07-01 若依系统凌晨维护', '1', _binary '维护内容', '0', 'admin', '2025-11-30 14:50:32', '',
        NULL, '管理员');
/*!40000 ALTER TABLE `sys_notice` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `sys_oper_log`
--

DROP TABLE IF EXISTS `sys_oper_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_oper_log`
(
    `oper_id`        bigint NOT NULL AUTO_INCREMENT COMMENT '日志主键',
    `title`          varchar(50)   DEFAULT '' COMMENT '模块标题',
    `business_type`  int           DEFAULT '0' COMMENT '业务类型（0其它 1新增 2修改 3删除）',
    `method`         varchar(200)  DEFAULT '' COMMENT '方法名称',
    `request_method` varchar(10)   DEFAULT '' COMMENT '请求方式',
    `operator_type`  int           DEFAULT '0' COMMENT '操作类别（0其它 1后台用户 2手机端用户）',
    `oper_name`      varchar(50)   DEFAULT '' COMMENT '操作人员',
    `dept_name`      varchar(50)   DEFAULT '' COMMENT '部门名称',
    `oper_url`       varchar(255)  DEFAULT '' COMMENT '请求URL',
    `oper_ip`        varchar(128)  DEFAULT '' COMMENT '主机地址',
    `oper_location`  varchar(255)  DEFAULT '' COMMENT '操作地点',
    `oper_param`     varchar(2000) DEFAULT '' COMMENT '请求参数',
    `json_result`    varchar(2000) DEFAULT '' COMMENT '返回参数',
    `status`         int           DEFAULT '0' COMMENT '操作状态（0正常 1异常）',
    `error_msg`      varchar(2000) DEFAULT '' COMMENT '错误消息',
    `oper_time`      datetime      DEFAULT NULL COMMENT '操作时间',
    `cost_time`      bigint        DEFAULT '0' COMMENT '消耗时间',
    PRIMARY KEY (`oper_id`),
    KEY              `idx_sys_oper_log_bt` (`business_type`),
    KEY              `idx_sys_oper_log_s` (`status`),
    KEY              `idx_sys_oper_log_ot` (`oper_time`)
) ENGINE=InnoDB AUTO_INCREMENT=229 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='操作日志记录';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_oper_log`
--

LOCK
TABLES `sys_oper_log` WRITE;
/*!40000 ALTER TABLE `sys_oper_log` DISABLE KEYS */;
INSERT INTO `sys_oper_log`
VALUES (100, '代码生成', 6, 'com.ehealth.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin',
        '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"sys_dict_data\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-11-30 16:36:49', 398),
       (101, '代码生成', 3, 'com.ehealth.generator.controller.GenController.remove()', 'DELETE', 1, 'admin', '研发部门',
        '/tool/gen/1', '127.0.0.1', '内网IP', '[1]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL,
        '2025-11-30 16:36:57', 17),
       (102, '代码生成', 6, 'com.ehealth.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin',
        '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP',
        '{\"tables\":\"t_survey_health_related,t_survey_body_measurement,t_simple_user,t_section,t_scale_result,t_survey_lifestyle,t_volunteer_user,t_volunteer_work\"}',
        NULL, 1,
        '导入失败：\r\n### Error updating database.  Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'column_type\' at row 1\r\n### The error may exist in file [D:\\zxy\\banben\\new1\\ehealth\\ehealth-generator\\target\\classes\\mapper\\generator\\GenTableColumnMapper.xml]\r\n### The error may involve com.ehealth.generator.mapper.GenTableColumnMapper.insertGenTableColumn-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into gen_table_column (     table_id,      column_name,      column_comment,      column_type,      java_type,      java_field,      is_pk,      is_increment,      is_required,      is_insert,      is_edit,      is_list,      is_query,      query_type,                sort,      create_by,     create_time          )values(     ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,                ?,      ?,     sysdate()          )\r\n### Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'column_type\' at row 1\n; Data truncation: Data too long for column \'column_type\' at row 1; nested exception is com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'column_type\' at row 1',
        '2025-11-30 16:40:20', 455),
       (103, '代码生成', 6, 'com.ehealth.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin',
        '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"t_volunteer_work\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-11-30 16:40:28', 58),
       (104, '代码生成', 6, 'com.ehealth.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin',
        '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"t_volunteer\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-11-30 16:40:32', 34),
       (105, '代码生成', 6, 'com.ehealth.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin',
        '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"t_volunteer_user\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-11-30 16:40:40', 27),
       (106, '代码生成', 6, 'com.ehealth.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin',
        '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"t_user_answer\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-11-30 16:40:45', 92),
       (107, '代码生成', 6, 'com.ehealth.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin',
        '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"t_survey_body_measurement\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-11-30 16:40:48', 20),
       (108, '代码生成', 6, 'com.ehealth.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin',
        '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"t_simple_user\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-11-30 16:40:50', 24),
       (109, '代码生成', 6, 'com.ehealth.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin',
        '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"t_scale_result\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-11-30 16:40:52', 45),
       (110, '代码生成', 6, 'com.ehealth.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin',
        '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"t_survey_health_related\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-11-30 16:40:56', 35),
       (111, '代码生成', 6, 'com.ehealth.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin',
        '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"t_section\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-11-30 16:41:00', 54),
       (112, '代码生成', 6, 'com.ehealth.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin',
        '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"t_survey_lifestyle\"}', NULL, 1,
        '导入失败：\r\n### Error updating database.  Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'column_type\' at row 1\r\n### The error may exist in file [D:\\zxy\\banben\\new1\\ehealth\\ehealth-generator\\target\\classes\\mapper\\generator\\GenTableColumnMapper.xml]\r\n### The error may involve com.ehealth.generator.mapper.GenTableColumnMapper.insertGenTableColumn-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into gen_table_column (     table_id,      column_name,      column_comment,      column_type,      java_type,      java_field,      is_pk,      is_increment,      is_required,      is_insert,      is_edit,      is_list,      is_query,      query_type,                sort,      create_by,     create_time          )values(     ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,                ?,      ?,     sysdate()          )\r\n### Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'column_type\' at row 1\n; Data truncation: Data too long for column \'column_type\' at row 1; nested exception is com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'column_type\' at row 1',
        '2025-11-30 16:41:03', 25),
       (113, '代码生成', 6, 'com.ehealth.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin',
        '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"t_survey_lifestyle\"}', NULL, 1,
        '导入失败：\r\n### Error updating database.  Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'column_type\' at row 1\r\n### The error may exist in file [D:\\zxy\\banben\\new1\\ehealth\\ehealth-generator\\target\\classes\\mapper\\generator\\GenTableColumnMapper.xml]\r\n### The error may involve com.ehealth.generator.mapper.GenTableColumnMapper.insertGenTableColumn-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into gen_table_column (     table_id,      column_name,      column_comment,      column_type,      java_type,      java_field,      is_pk,      is_increment,      is_required,      is_insert,      is_edit,      is_list,      is_query,      query_type,                sort,      create_by,     create_time          )values(     ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,                ?,      ?,     sysdate()          )\r\n### Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'column_type\' at row 1\n; Data truncation: Data too long for column \'column_type\' at row 1; nested exception is com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'column_type\' at row 1',
        '2025-11-30 16:41:08', 63),
       (114, '代码生成', 6, 'com.ehealth.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin',
        '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"t_survey_lifestyle\"}', NULL, 1,
        '导入失败：\r\n### Error updating database.  Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'column_type\' at row 1\r\n### The error may exist in file [D:\\zxy\\banben\\new1\\ehealth\\ehealth-generator\\target\\classes\\mapper\\generator\\GenTableColumnMapper.xml]\r\n### The error may involve com.ehealth.generator.mapper.GenTableColumnMapper.insertGenTableColumn-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into gen_table_column (     table_id,      column_name,      column_comment,      column_type,      java_type,      java_field,      is_pk,      is_increment,      is_required,      is_insert,      is_edit,      is_list,      is_query,      query_type,                sort,      create_by,     create_time          )values(     ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,                ?,      ?,     sysdate()          )\r\n### Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'column_type\' at row 1\n; Data truncation: Data too long for column \'column_type\' at row 1; nested exception is com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'column_type\' at row 1',
        '2025-11-30 16:41:51', 69),
       (115, '代码生成', 6, 'com.ehealth.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin',
        '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"t_survey_user\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-11-30 16:45:29', 46),
       (116, '代码生成', 6, 'com.ehealth.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin',
        '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"t_survey_lifestyle\"}', NULL, 1,
        '导入失败：\r\n### Error updating database.  Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'column_type\' at row 1\r\n### The error may exist in file [D:\\zxy\\banben\\new1\\ehealth\\ehealth-generator\\target\\classes\\mapper\\generator\\GenTableColumnMapper.xml]\r\n### The error may involve com.ehealth.generator.mapper.GenTableColumnMapper.insertGenTableColumn-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into gen_table_column (     table_id,      column_name,      column_comment,      column_type,      java_type,      java_field,      is_pk,      is_increment,      is_required,      is_insert,      is_edit,      is_list,      is_query,      query_type,                sort,      create_by,     create_time          )values(     ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,                ?,      ?,     sysdate()          )\r\n### Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'column_type\' at row 1\n; Data truncation: Data too long for column \'column_type\' at row 1; nested exception is com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'column_type\' at row 1',
        '2025-11-30 16:45:32', 84),
       (117, '代码生成', 6, 'com.ehealth.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin',
        '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"t_survey_medical_history\"}', NULL,
        1,
        '导入失败：\r\n### Error updating database.  Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'column_type\' at row 1\r\n### The error may exist in file [D:\\zxy\\banben\\new1\\ehealth\\ehealth-generator\\target\\classes\\mapper\\generator\\GenTableColumnMapper.xml]\r\n### The error may involve com.ehealth.generator.mapper.GenTableColumnMapper.insertGenTableColumn-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into gen_table_column (     table_id,      column_name,      column_comment,      column_type,      java_type,      java_field,      is_pk,      is_increment,      is_required,      is_insert,      is_edit,      is_list,      is_query,      query_type,                sort,      create_by,     create_time          )values(     ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,                ?,      ?,     sysdate()          )\r\n### Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'column_type\' at row 1\n; Data truncation: Data too long for column \'column_type\' at row 1; nested exception is com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'column_type\' at row 1',
        '2025-11-30 16:45:38', 109),
       (118, '代码生成', 6, 'com.ehealth.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin',
        '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"t_survey_social_relationship\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-11-30 16:45:41', 18),
       (119, '代码生成', 6, 'com.ehealth.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin',
        '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"t_survey_lifestyle\"}', NULL, 1,
        '导入失败：\r\n### Error updating database.  Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'column_type\' at row 1\r\n### The error may exist in file [D:\\zxy\\banben\\new1\\ehealth\\ehealth-generator\\target\\classes\\mapper\\generator\\GenTableColumnMapper.xml]\r\n### The error may involve com.ehealth.generator.mapper.GenTableColumnMapper.insertGenTableColumn-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into gen_table_column (     table_id,      column_name,      column_comment,      column_type,      java_type,      java_field,      is_pk,      is_increment,      is_required,      is_insert,      is_edit,      is_list,      is_query,      query_type,                sort,      create_by,     create_time          )values(     ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,                ?,      ?,     sysdate()          )\r\n### Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'column_type\' at row 1\n; Data truncation: Data too long for column \'column_type\' at row 1; nested exception is com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'column_type\' at row 1',
        '2025-11-30 16:45:45', 84),
       (120, '代码生成', 6, 'com.ehealth.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin',
        '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP',
        '{\"tables\":\"t_intervention_strategy,t_option_score,t_prescription_category,t_prescription_item,t_question,t_questionnaire\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-11-30 16:45:52', 71),
       (121, '代码生成', 6, 'com.ehealth.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin',
        '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP',
        '{\"tables\":\"t_intervention_mode,t_guidance_material,t_scale,t_expert\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-11-30 16:45:56', 63),
       (122, '代码生成', 6, 'com.ehealth.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin',
        '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP',
        '{\"tables\":\"t_admin_division,t_elevation,t_family_relation,t_expert_guidance\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-11-30 16:46:01', 156),
       (123, '代码生成', 6, 'com.ehealth.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin',
        '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP',
        '{\"tables\":\"t_survey_medical_history,t_survey_lifestyle\"}', NULL, 1,
        '导入失败：\r\n### Error updating database.  Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'column_type\' at row 1\r\n### The error may exist in file [D:\\zxy\\banben\\new1\\ehealth\\ehealth-generator\\target\\classes\\mapper\\generator\\GenTableColumnMapper.xml]\r\n### The error may involve com.ehealth.generator.mapper.GenTableColumnMapper.insertGenTableColumn-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into gen_table_column (     table_id,      column_name,      column_comment,      column_type,      java_type,      java_field,      is_pk,      is_increment,      is_required,      is_insert,      is_edit,      is_list,      is_query,      query_type,                sort,      create_by,     create_time          )values(     ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,                ?,      ?,     sysdate()          )\r\n### Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'column_type\' at row 1\n; Data truncation: Data too long for column \'column_type\' at row 1; nested exception is com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'column_type\' at row 1',
        '2025-11-30 16:46:04', 79),
       (124, '代码生成', 6, 'com.ehealth.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin',
        '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"t_survey_lifestyle\"}', NULL, 1,
        '导入失败：\r\n### Error updating database.  Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'column_type\' at row 1\r\n### The error may exist in file [D:\\zxy\\banben\\new1\\ehealth\\ehealth-generator\\target\\classes\\mapper\\generator\\GenTableColumnMapper.xml]\r\n### The error may involve com.ehealth.generator.mapper.GenTableColumnMapper.insertGenTableColumn-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into gen_table_column (     table_id,      column_name,      column_comment,      column_type,      java_type,      java_field,      is_pk,      is_increment,      is_required,      is_insert,      is_edit,      is_list,      is_query,      query_type,                sort,      create_by,     create_time          )values(     ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,                ?,      ?,     sysdate()          )\r\n### Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'column_type\' at row 1\n; Data truncation: Data too long for column \'column_type\' at row 1; nested exception is com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'column_type\' at row 1',
        '2025-11-30 16:46:06', 53),
       (125, '代码生成', 6, 'com.ehealth.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin',
        '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"t_survey_lifestyle\"}', NULL, 1,
        '导入失败：\r\n### Error updating database.  Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'column_type\' at row 1\r\n### The error may exist in file [D:\\zxy\\banben\\new1\\ehealth\\ehealth-generator\\target\\classes\\mapper\\generator\\GenTableColumnMapper.xml]\r\n### The error may involve com.ehealth.generator.mapper.GenTableColumnMapper.insertGenTableColumn-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into gen_table_column (     table_id,      column_name,      column_comment,      column_type,      java_type,      java_field,      is_pk,      is_increment,      is_required,      is_insert,      is_edit,      is_list,      is_query,      query_type,                sort,      create_by,     create_time          )values(     ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,                ?,      ?,     sysdate()          )\r\n### Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'column_type\' at row 1\n; Data truncation: Data too long for column \'column_type\' at row 1; nested exception is com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'column_type\' at row 1',
        '2025-11-30 16:47:08', 27),
       (126, '代码生成', 6, 'com.ehealth.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin',
        '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"t_survey_lifestyle\"}', NULL, 1,
        '导入失败：\r\n### Error updating database.  Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'column_type\' at row 1\r\n### The error may exist in file [D:\\zxy\\banben\\new1\\ehealth\\ehealth-generator\\target\\classes\\mapper\\generator\\GenTableColumnMapper.xml]\r\n### The error may involve com.ehealth.generator.mapper.GenTableColumnMapper.insertGenTableColumn-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into gen_table_column (     table_id,      column_name,      column_comment,      column_type,      java_type,      java_field,      is_pk,      is_increment,      is_required,      is_insert,      is_edit,      is_list,      is_query,      query_type,                sort,      create_by,     create_time          )values(     ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,                ?,      ?,     sysdate()          )\r\n### Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'column_type\' at row 1\n; Data truncation: Data too long for column \'column_type\' at row 1; nested exception is com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'column_type\' at row 1',
        '2025-11-30 16:48:12', 322),
       (127, '代码生成', 6, 'com.ehealth.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin',
        '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"t_survey_lifestyle\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-11-30 16:52:26', 63),
       (128, '代码生成', 6, 'com.ehealth.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin',
        '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"t_survey_medical_history\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-11-30 16:52:29', 52),
       (129, '代码生成', 2, 'com.ehealth.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"scale\",\"className\":\"Scale\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"量表ID（INT）\",\"columnId\":319,\"columnName\":\"id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:56\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isList\":\"1\",\"isPk\":\"1\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":true,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":34,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Title\",\"columnComment\":\"量表标题\",\"columnId\":320,\"columnName\":\"title\",\"columnType\":\"varchar(200)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:56\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"title\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":34,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Description\",\"columnComment\":\"量表描述/说明\",\"columnId\":321,\"columnName\":\"description\",\"columnType\":\"text\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:56\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"textarea\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"0\",\"isRequired\":\"0\",\"javaField\":\"description\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":34,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Weight\",\"columnComment\":\"量表加权权重\",\"columnId\":322,\"columnName\":\"weight\",\"columnType\":\"decimal(4,2)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:56\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"0',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-01 20:34:51', 40),
       (130, '代码生成', 8, 'com.ehealth.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin',
        '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"t_scale\"}', NULL, 0, NULL,
        '2025-12-01 20:35:06', 237),
       (131, '量头管理', 1, 'com.ehealth.scaleManagement.scale.controller.ScaleController.add()', 'POST', 1, 'admin',
        '研发部门', '/scale/scale', '127.0.0.1', '内网IP',
        '{\"description\":\"1\",\"id\":4,\"params\":{},\"title\":\"1\",\"weight\":1}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-01 20:39:00', 207),
       (132, '量头管理', 3, 'com.ehealth.scaleManagement.scale.controller.ScaleController.remove()', 'DELETE', 1,
        'admin', '研发部门', '/scale/scale/4', '127.0.0.1', '内网IP', '[4]', '{\"msg\":\"操作成功\",\"code\":200}', 0,
        NULL, '2025-12-01 20:39:06', 13),
       (133, '量头管理', 1, 'com.ehealth.scaleManagement.scale.controller.ScaleController.add()', 'POST', 1, 'admin',
        '研发部门', '/scale/scale', '127.0.0.1', '内网IP',
        '{\"description\":\"1\",\"id\":5,\"params\":{},\"title\":\"1\",\"weight\":1}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-01 20:39:36', 10),
       (134, '量头管理', 2, 'com.ehealth.scaleManagement.scale.controller.ScaleController.edit()', 'PUT', 1, 'admin',
        '研发部门', '/scale/scale', '127.0.0.1', '内网IP',
        '{\"createdAt\":\"2025-12-01\",\"description\":\"1\",\"id\":5,\"params\":{},\"title\":\"1\",\"weight\":2}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-01 20:39:42', 29),
       (135, '量头管理', 3, 'com.ehealth.scaleManagement.scale.controller.ScaleController.remove()', 'DELETE', 1,
        'admin', '研发部门', '/scale/scale/5', '127.0.0.1', '内网IP', '[5]', '{\"msg\":\"操作成功\",\"code\":200}', 0,
        NULL, '2025-12-01 20:39:44', 10),
       (136, '菜单管理', 1, 'com.ehealth.web.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '研发部门',
        '/system/menu', '127.0.0.1', '内网IP',
        '{\"children\":[],\"createBy\":\"admin\",\"icon\":\"message\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuName\":\"基础信息\",\"menuType\":\"M\",\"orderNum\":0,\"params\":{},\"parentId\":0,\"path\":\"/base\",\"status\":\"0\",\"visible\":\"0\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-02 20:47:03', 80),
       (137, '菜单管理', 1, 'com.ehealth.web.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '研发部门',
        '/system/menu', '127.0.0.1', '内网IP',
        '{\"children\":[],\"createBy\":\"admin\",\"icon\":\"table\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuName\":\"量表管理\",\"menuType\":\"M\",\"orderNum\":1,\"params\":{},\"parentId\":0,\"path\":\"/table\",\"status\":\"0\",\"visible\":\"0\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-02 20:47:50', 17),
       (138, '菜单管理', 1, 'com.ehealth.web.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '研发部门',
        '/system/menu', '127.0.0.1', '内网IP',
        '{\"children\":[],\"createBy\":\"admin\",\"icon\":\"dict\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuName\":\"干预管理\",\"menuType\":\"M\",\"orderNum\":2,\"params\":{},\"parentId\":0,\"path\":\"/intervention\",\"status\":\"0\",\"visible\":\"0\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-02 20:48:55', 41),
       (139, '菜单管理', 2, 'com.ehealth.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门',
        '/system/menu', '127.0.0.1', '内网IP',
        '{\"children\":[],\"createTime\":\"2025-12-02 20:47:03\",\"icon\":\"message\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2006,\"menuName\":\"基础信息\",\"menuType\":\"M\",\"orderNum\":5,\"params\":{},\"parentId\":0,\"path\":\"/base\",\"perms\":\"\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-02 20:49:50', 12),
       (140, '菜单管理', 2, 'com.ehealth.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门',
        '/system/menu', '127.0.0.1', '内网IP',
        '{\"children\":[],\"createTime\":\"2025-12-02 20:47:50\",\"icon\":\"table\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2007,\"menuName\":\"量表管理\",\"menuType\":\"M\",\"orderNum\":6,\"params\":{},\"parentId\":0,\"path\":\"/scale\",\"perms\":\"\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-02 20:50:00', 19),
       (141, '菜单管理', 2, 'com.ehealth.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门',
        '/system/menu', '127.0.0.1', '内网IP',
        '{\"children\":[],\"createTime\":\"2025-12-02 20:48:55\",\"icon\":\"dict\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2008,\"menuName\":\"干预管理\",\"menuType\":\"M\",\"orderNum\":7,\"params\":{},\"parentId\":0,\"path\":\"/intervention\",\"perms\":\"\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-02 20:50:05', 23),
       (142, '菜单管理', 1, 'com.ehealth.web.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '研发部门',
        '/system/menu', '127.0.0.1', '内网IP',
        '{\"children\":[],\"createBy\":\"admin\",\"icon\":\"message\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuName\":\"信息采集\",\"menuType\":\"M\",\"orderNum\":8,\"params\":{},\"parentId\":0,\"path\":\"/collect\",\"status\":\"0\",\"visible\":\"0\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-02 20:51:03', 24),
       (143, '菜单管理', 1, 'com.ehealth.web.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '研发部门',
        '/system/menu', '127.0.0.1', '内网IP',
        '{\"children\":[],\"createBy\":\"admin\",\"icon\":\"chart\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuName\":\"统计分析\",\"menuType\":\"M\",\"orderNum\":9,\"params\":{},\"parentId\":0,\"path\":\"analysis\",\"status\":\"0\",\"visible\":\"0\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-02 20:53:05', 64),
       (144, '菜单管理', 1, 'com.ehealth.web.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '研发部门',
        '/system/menu', '127.0.0.1', '内网IP',
        '{\"children\":[],\"createBy\":\"admin\",\"icon\":\"question\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuName\":\"问卷管理\",\"menuType\":\"M\",\"orderNum\":10,\"params\":{},\"parentId\":0,\"path\":\"/questionnaire\",\"status\":\"0\",\"visible\":\"0\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-02 20:53:45', 19),
       (145, '菜单管理', 2, 'com.ehealth.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门',
        '/system/menu', '127.0.0.1', '内网IP',
        '{\"children\":[],\"component\":\"scale/scale/index\",\"createTime\":\"2025-12-01 20:37:56\",\"icon\":\"#\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2000,\"menuName\":\"量头管理\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2007,\"path\":\"scale\",\"perms\":\"scale:scale:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-02 20:54:19', 2),
       (146, '量头管理', 1, 'com.ehealth.scaleManagement.scale.controller.ScaleController.add()', 'POST', 1, 'admin',
        '研发部门', '/scale/scale', '127.0.0.1', '内网IP',
        '{\"description\":\"1\",\"id\":6,\"params\":{},\"title\":\"1\",\"weight\":1}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-02 20:54:36', 59),
       (147, '量头管理', 3, 'com.ehealth.scaleManagement.scale.controller.ScaleController.remove()', 'DELETE', 1,
        'admin', '研发部门', '/scale/scale/6', '127.0.0.1', '内网IP', '[6]', '{\"msg\":\"操作成功\",\"code\":200}', 0,
        NULL, '2025-12-02 20:54:39', 8),
       (148, '菜单管理', 2, 'com.ehealth.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门',
        '/system/menu', '127.0.0.1', '内网IP',
        '{\"children\":[],\"component\":\"scale/scale/index\",\"createTime\":\"2025-12-01 20:37:56\",\"icon\":\"dict\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2000,\"menuName\":\"量头管理\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2007,\"path\":\"scale\",\"perms\":\"scale:scale:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-02 20:55:05', 14),
       (149, '代码生成', 2, 'com.ehealth.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"section\",\"className\":\"Section\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"板块ID\",\"columnId\":124,\"columnName\":\"id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:59\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isList\":\"1\",\"isPk\":\"1\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":true,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":16,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"ParentId\",\"columnComment\":\"父板块ID（NULL=顶级）\",\"columnId\":125,\"columnName\":\"parent_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:41:00\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"parentId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":true,\"tableId\":16,\"updateBy\":\"\",\"usableColumn\":true},{\"capJavaField\":\"QuestionnaireId\",\"columnComment\":\"所属问卷ID（NULL=属于量表）\",\"columnId\":126,\"columnName\":\"questionnaire_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:41:00\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"questionnaireId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":16,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"ScaleId\",\"columnComment\":\"所属量表ID（NULL=属于问卷）\",\"columnId\":127,\"columnName\":\"scale_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:41:00\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\"',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-02 21:02:43', 70),
       (150, '代码生成', 2, 'com.ehealth.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"section\",\"className\":\"Section\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"板块ID\",\"columnId\":124,\"columnName\":\"id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:59\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isList\":\"1\",\"isPk\":\"1\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":true,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":16,\"updateBy\":\"\",\"updateTime\":\"2025-12-02 21:02:43\",\"usableColumn\":false},{\"capJavaField\":\"ParentId\",\"columnComment\":\"父板块ID（NULL=顶级）\",\"columnId\":125,\"columnName\":\"parent_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:41:00\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"parentId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":true,\"tableId\":16,\"updateBy\":\"\",\"updateTime\":\"2025-12-02 21:02:43\",\"usableColumn\":true},{\"capJavaField\":\"QuestionnaireId\",\"columnComment\":\"所属问卷ID（NULL=属于量表）\",\"columnId\":126,\"columnName\":\"questionnaire_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:41:00\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"questionnaireId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":16,\"updateBy\":\"\",\"updateTime\":\"2025-12-02 21:02:43\",\"usableColumn\":false},{\"capJavaField\":\"ScaleId\",\"columnComment\":\"所属量表ID（NULL=属于问卷）\",\"columnId\":127,\"columnName\":\"scale_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:41:00\",\"dictType\":\"\",\"edit\":true,',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-02 21:03:51', 27),
       (151, '代码生成', 2, 'com.ehealth.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"question\",\"className\":\"TQuestion\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"题目ID\",\"columnId\":289,\"columnName\":\"id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:52\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isList\":\"1\",\"isPk\":\"1\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":true,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":29,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"SectionId\",\"columnComment\":\"所属板块ID\",\"columnId\":290,\"columnName\":\"section_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:52\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"sectionId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":29,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"QType\",\"columnComment\":\"题目类型\",\"columnId\":291,\"columnName\":\"q_type\",\"columnType\":\"enum(\'single\',\'multi\',\'fill\',\'subjective\')\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:52\",\"dictType\":\"q_type\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"qType\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":29,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"QText\",\"columnComment\":\"题干文字\",\"columnId\":292,\"columnName\":\"q_text\",\"columnType\":\"varchar(1000)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:52\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"textarea\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-02 22:27:24', 24),
       (152, '代码生成', 2, 'com.ehealth.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"question\",\"className\":\"Question\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"题目ID\",\"columnId\":289,\"columnName\":\"id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:52\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isList\":\"1\",\"isPk\":\"1\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":true,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":29,\"updateBy\":\"\",\"updateTime\":\"2025-12-02 22:27:24\",\"usableColumn\":false},{\"capJavaField\":\"SectionId\",\"columnComment\":\"所属板块ID\",\"columnId\":290,\"columnName\":\"section_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:52\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"sectionId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":29,\"updateBy\":\"\",\"updateTime\":\"2025-12-02 22:27:24\",\"usableColumn\":false},{\"capJavaField\":\"QType\",\"columnComment\":\"题目类型\",\"columnId\":291,\"columnName\":\"q_type\",\"columnType\":\"enum(\'single\',\'multi\',\'fill\',\'subjective\')\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:52\",\"dictType\":\"q_type\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"qType\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":29,\"updateBy\":\"\",\"updateTime\":\"2025-12-02 22:27:24\",\"usableColumn\":false},{\"capJavaField\":\"QText\",\"columnComment\":\"题干文字\",\"columnId\":292,\"columnName\":\"q_text\",\"columnType\":\"varchar(1000)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:52\",\"dictType\":\"\",\"edit\":true,\"html',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-02 22:28:41', 19),
       (153, '代码生成', 2, 'com.ehealth.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"result\",\"className\":\"TScaleResult\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"结果主键（BIGINT）\",\"columnId\":110,\"columnName\":\"id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:52\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isList\":\"1\",\"isPk\":\"1\",\"isQuery\":\"0\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":14,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"UserId\",\"columnComment\":\"被调查用户ID（来自t_survey_user）\",\"columnId\":111,\"columnName\":\"user_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:52\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"userId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":14,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"ScaleId\",\"columnComment\":\"所属量表ID\",\"columnId\":112,\"columnName\":\"scale_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:52\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"scaleId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":14,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"SessionId\",\"columnComment\":\"一次填写会话ID\",\"columnId\":113,\"columnName\":\"session_id\",\"columnType\":\"char(32)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:52\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\"',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-02 22:30:46', 14),
       (154, '代码生成', 2, 'com.ehealth.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"result\",\"className\":\"ScaleResult\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"结果主键（BIGINT）\",\"columnId\":110,\"columnName\":\"id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:52\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isList\":\"1\",\"isPk\":\"1\",\"isQuery\":\"0\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":14,\"updateBy\":\"\",\"updateTime\":\"2025-12-02 22:30:46\",\"usableColumn\":false},{\"capJavaField\":\"UserId\",\"columnComment\":\"被调查用户ID（来自t_survey_user）\",\"columnId\":111,\"columnName\":\"user_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:52\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"userId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":14,\"updateBy\":\"\",\"updateTime\":\"2025-12-02 22:30:46\",\"usableColumn\":false},{\"capJavaField\":\"ScaleId\",\"columnComment\":\"所属量表ID\",\"columnId\":112,\"columnName\":\"scale_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:52\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"scaleId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":14,\"updateBy\":\"\",\"updateTime\":\"2025-12-02 22:30:46\",\"usableColumn\":false},{\"capJavaField\":\"SessionId\",\"columnComment\":\"一次填写会话ID\",\"columnId\":113,\"columnName\":\"session_id\",\"columnType\":\"char(32)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:52\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"inpu',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-02 22:31:29', 15),
       (155, '代码生成', 2, 'com.ehealth.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"result\",\"className\":\"ScaleResult\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"结果主键（BIGINT）\",\"columnId\":110,\"columnName\":\"id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:52\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isList\":\"1\",\"isPk\":\"1\",\"isQuery\":\"0\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":14,\"updateBy\":\"\",\"updateTime\":\"2025-12-02 22:31:29\",\"usableColumn\":false},{\"capJavaField\":\"UserId\",\"columnComment\":\"被调查用户ID（来自t_survey_user）\",\"columnId\":111,\"columnName\":\"user_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:52\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"userId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":14,\"updateBy\":\"\",\"updateTime\":\"2025-12-02 22:31:29\",\"usableColumn\":false},{\"capJavaField\":\"ScaleId\",\"columnComment\":\"所属量表ID\",\"columnId\":112,\"columnName\":\"scale_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:52\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"scaleId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":14,\"updateBy\":\"\",\"updateTime\":\"2025-12-02 22:31:29\",\"usableColumn\":false},{\"capJavaField\":\"SessionId\",\"columnComment\":\"一次填写会话ID\",\"columnId\":113,\"columnName\":\"session_id\",\"columnType\":\"char(32)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:52\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"inpu',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-02 22:31:40', 19),
       (156, '代码生成', 2, 'com.ehealth.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"result\",\"className\":\"ScaleResult\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"结果主键（BIGINT）\",\"columnId\":110,\"columnName\":\"id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:52\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isList\":\"1\",\"isPk\":\"1\",\"isQuery\":\"0\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":14,\"updateBy\":\"\",\"updateTime\":\"2025-12-02 22:31:40\",\"usableColumn\":false},{\"capJavaField\":\"UserId\",\"columnComment\":\"被调查用户ID（来自t_survey_user）\",\"columnId\":111,\"columnName\":\"user_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:52\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"userId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":14,\"updateBy\":\"\",\"updateTime\":\"2025-12-02 22:31:40\",\"usableColumn\":false},{\"capJavaField\":\"ScaleId\",\"columnComment\":\"所属量表ID\",\"columnId\":112,\"columnName\":\"scale_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:52\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"scaleId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":14,\"updateBy\":\"\",\"updateTime\":\"2025-12-02 22:31:40\",\"usableColumn\":false},{\"capJavaField\":\"SessionId\",\"columnComment\":\"一次填写会话ID\",\"columnId\":113,\"columnName\":\"session_id\",\"columnType\":\"char(32)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:52\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"inpu',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-02 22:33:23', 19),
       (157, '代码生成', 2, 'com.ehealth.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"score\",\"className\":\"OptionScore\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"映射记录ID\",\"columnId\":275,\"columnName\":\"id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:52\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isList\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":26,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"QuestionId\",\"columnComment\":\"所属题目ID\",\"columnId\":276,\"columnName\":\"question_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:52\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"questionId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":26,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"OptKey\",\"columnComment\":\"选项文本（或填空值）\",\"columnId\":277,\"columnName\":\"opt_key\",\"columnType\":\"varchar(200)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:52\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"optKey\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":26,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Score\",\"columnComment\":\"选项得分（可为空）\",\"columnId\":278,\"columnName\":\"score\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:52\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"0\",\"isRequired\":\"0\",',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-02 22:36:21', 12),
       (158, '代码生成', 2, 'com.ehealth.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"score\",\"className\":\"OptionScore\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"映射记录ID\",\"columnId\":275,\"columnName\":\"id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:52\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isList\":\"1\",\"isPk\":\"1\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":true,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":26,\"updateBy\":\"\",\"updateTime\":\"2025-12-02 22:36:21\",\"usableColumn\":false},{\"capJavaField\":\"QuestionId\",\"columnComment\":\"所属题目ID\",\"columnId\":276,\"columnName\":\"question_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:52\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"questionId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":26,\"updateBy\":\"\",\"updateTime\":\"2025-12-02 22:36:21\",\"usableColumn\":false},{\"capJavaField\":\"OptKey\",\"columnComment\":\"选项文本（或填空值）\",\"columnId\":277,\"columnName\":\"opt_key\",\"columnType\":\"varchar(200)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:52\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"optKey\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":26,\"updateBy\":\"\",\"updateTime\":\"2025-12-02 22:36:21\",\"usableColumn\":false},{\"capJavaField\":\"Score\",\"columnComment\":\"选项得分（可为空）\",\"columnId\":278,\"columnName\":\"score\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:52\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":fal',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-02 22:37:13', 16),
       (159, '代码生成', 2, 'com.ehealth.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"score\",\"className\":\"OptionScore\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"映射记录ID\",\"columnId\":275,\"columnName\":\"id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:52\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isList\":\"0\",\"isPk\":\"1\",\"isQuery\":\"0\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":26,\"updateBy\":\"\",\"updateTime\":\"2025-12-02 22:37:13\",\"usableColumn\":false},{\"capJavaField\":\"QuestionId\",\"columnComment\":\"所属题目ID\",\"columnId\":276,\"columnName\":\"question_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:52\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"questionId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":26,\"updateBy\":\"\",\"updateTime\":\"2025-12-02 22:37:13\",\"usableColumn\":false},{\"capJavaField\":\"OptKey\",\"columnComment\":\"选项文本（或填空值）\",\"columnId\":277,\"columnName\":\"opt_key\",\"columnType\":\"varchar(200)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:52\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"optKey\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":26,\"updateBy\":\"\",\"updateTime\":\"2025-12-02 22:37:13\",\"usableColumn\":false},{\"capJavaField\":\"Score\",\"columnComment\":\"选项得分（可为空）\",\"columnId\":278,\"columnName\":\"score\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:52\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":f',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-02 22:48:48', 24),
       (160, '代码生成', 2, 'com.ehealth.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"volunteerUser\",\"className\":\"VolunteerUser\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"关系记录主键\",\"columnId\":82,\"columnName\":\"id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:40\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":10,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"VolunteerId\",\"columnComment\":\"志愿者ID（来自t_simple_user，角色=volunteer）\",\"columnId\":83,\"columnName\":\"volunteer_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:40\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"volunteerId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":10,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"SurveyUserId\",\"columnComment\":\"被服务用户ID（来自t_survey_user）\",\"columnId\":84,\"columnName\":\"survey_user_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:40\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"surveyUserId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":10,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"CreatedAt\",\"columnComment\":\"关系建立时间\",\"columnId\":85,\"columnName\":\"created_at\",\"columnType\":\"datetime\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:40\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"datetime\",\"increment\":false,\"insert\":false,\"isEdit\":\"0\",\"isIncrement\":\"0\",\"isIns',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-02 22:54:15', 12),
       (161, '代码生成', 2, 'com.ehealth.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"answer\",\"className\":\"UserAnswer\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"答题记录主键（BIGINT）\",\"columnId\":86,\"columnName\":\"id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:45\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isList\":\"1\",\"isPk\":\"1\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":true,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":11,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"SurveyUserId\",\"columnComment\":\"被调查用户ID（来自t_survey_user）\",\"columnId\":87,\"columnName\":\"survey_user_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:45\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"surveyUserId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":11,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"QuestionnaireId\",\"columnComment\":\"所属问卷ID（NULL=属于量表）\",\"columnId\":88,\"columnName\":\"questionnaire_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:45\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"questionnaireId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":11,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"ScaleId\",\"columnComment\":\"所属量表ID（NULL=属于问卷）\",\"columnId\":89,\"columnName\":\"scale_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:45\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isInc',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-02 22:58:00', 20),
       (162, '代码生成', 2, 'com.ehealth.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"scaleResult\",\"className\":\"ScaleResult\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"结果主键（BIGINT）\",\"columnId\":110,\"columnName\":\"id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:52\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isList\":\"1\",\"isPk\":\"1\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":true,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":14,\"updateBy\":\"\",\"updateTime\":\"2025-12-02 22:33:23\",\"usableColumn\":false},{\"capJavaField\":\"UserId\",\"columnComment\":\"被调查用户ID（来自t_survey_user）\",\"columnId\":111,\"columnName\":\"user_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:52\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"userId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":14,\"updateBy\":\"\",\"updateTime\":\"2025-12-02 22:33:23\",\"usableColumn\":false},{\"capJavaField\":\"ScaleId\",\"columnComment\":\"所属量表ID\",\"columnId\":112,\"columnName\":\"scale_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:52\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"scaleId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":14,\"updateBy\":\"\",\"updateTime\":\"2025-12-02 22:33:23\",\"usableColumn\":false},{\"capJavaField\":\"SessionId\",\"columnComment\":\"一次填写会话ID\",\"columnId\":113,\"columnName\":\"session_id\",\"columnType\":\"char(32)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:52\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-02 23:00:11', 24),
       (163, '代码生成', 2, 'com.ehealth.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"section\",\"className\":\"Section\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"板块ID\",\"columnId\":124,\"columnName\":\"id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:59\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isList\":\"1\",\"isPk\":\"1\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":true,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":16,\"updateBy\":\"\",\"updateTime\":\"2025-12-02 21:03:51\",\"usableColumn\":false},{\"capJavaField\":\"ParentId\",\"columnComment\":\"父板块ID（NULL=顶级）\",\"columnId\":125,\"columnName\":\"parent_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:41:00\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"parentId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":true,\"tableId\":16,\"updateBy\":\"\",\"updateTime\":\"2025-12-02 21:03:51\",\"usableColumn\":true},{\"capJavaField\":\"QuestionnaireId\",\"columnComment\":\"所属问卷ID（NULL=属于量表）\",\"columnId\":126,\"columnName\":\"questionnaire_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:41:00\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"questionnaireId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":16,\"updateBy\":\"\",\"updateTime\":\"2025-12-02 21:03:51\",\"usableColumn\":false},{\"capJavaField\":\"ScaleId\",\"columnComment\":\"所属量表ID（NULL=属于问卷）\",\"columnId\":127,\"columnName\":\"scale_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:41:00\",\"dictType\":\"\",\"edit\":true,',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-02 23:01:43', 27),
       (164, '代码生成', 2, 'com.ehealth.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"questionnaire\",\"className\":\"Questionnaire\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"调查问卷ID（INT）\",\"columnId\":295,\"columnName\":\"id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:52\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isList\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":30,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Title\",\"columnComment\":\"问卷标题\",\"columnId\":296,\"columnName\":\"title\",\"columnType\":\"varchar(200)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:52\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"title\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":30,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Description\",\"columnComment\":\"问卷描述/说明\",\"columnId\":297,\"columnName\":\"description\",\"columnType\":\"text\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:52\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"textarea\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"description\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":30,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"CreatedAt\",\"columnComment\":\"创建时间\",\"columnId\":298,\"columnName\":\"created_at\",\"columnType\":\"datetime\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:52\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"datetime\",\"increment\":false,\"insert\":false,\"isEdit\":\"0\",\"isIncrement\":\"0\",\"isInsert\":\"0\",\"isList\":\"1\",\"isPk\":\"0\",\"i',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-02 23:03:48', 14),
       (165, '代码生成', 2, 'com.ehealth.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"answer\",\"className\":\"UserAnswer\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"答题记录主键（BIGINT）\",\"columnId\":86,\"columnName\":\"id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:45\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isList\":\"1\",\"isPk\":\"1\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":true,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":11,\"updateBy\":\"\",\"updateTime\":\"2025-12-02 22:58:00\",\"usableColumn\":false},{\"capJavaField\":\"SurveyUserId\",\"columnComment\":\"被调查用户ID（来自t_survey_user）\",\"columnId\":87,\"columnName\":\"survey_user_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:45\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"surveyUserId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":11,\"updateBy\":\"\",\"updateTime\":\"2025-12-02 22:58:00\",\"usableColumn\":false},{\"capJavaField\":\"QuestionnaireId\",\"columnComment\":\"所属问卷ID（NULL=属于量表）\",\"columnId\":88,\"columnName\":\"questionnaire_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:45\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"questionnaireId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":11,\"updateBy\":\"\",\"updateTime\":\"2025-12-02 22:58:00\",\"usableColumn\":false},{\"capJavaField\":\"ScaleId\",\"columnComment\":\"所属量表ID（NULL=属于问卷）\",\"columnId\":89,\"columnName\":\"scale_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 1',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-02 23:05:05', 33),
       (166, '菜单管理', 1, 'com.ehealth.web.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '研发部门',
        '/system/menu', '127.0.0.1', '内网IP',
        '{\"children\":[],\"createBy\":\"admin\",\"icon\":\"example\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuName\":\"干预方案\",\"menuType\":\"M\",\"orderNum\":0,\"params\":{},\"parentId\":2008,\"path\":\"/plan\",\"status\":\"0\",\"visible\":\"0\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-02 23:08:16', 20),
       (167, '菜单管理', 1, 'com.ehealth.web.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '研发部门',
        '/system/menu', '127.0.0.1', '内网IP',
        '{\"children\":[],\"createBy\":\"admin\",\"icon\":\"redis-list\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuName\":\"干预记录\",\"menuType\":\"M\",\"orderNum\":1,\"params\":{},\"parentId\":2008,\"path\":\"/record\",\"status\":\"0\",\"visible\":\"0\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-02 23:09:03', 7),
       (168, '菜单管理', 1, 'com.ehealth.web.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '研发部门',
        '/system/menu', '127.0.0.1', '内网IP',
        '{\"children\":[],\"createBy\":\"admin\",\"icon\":\"clipboard\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuName\":\"运功处方\",\"menuType\":\"M\",\"orderNum\":2,\"params\":{},\"parentId\":2008,\"path\":\"/prescription\",\"status\":\"0\",\"visible\":\"0\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-02 23:09:50', 8),
       (169, '菜单管理', 1, 'com.ehealth.web.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '研发部门',
        '/system/menu', '127.0.0.1', '内网IP',
        '{\"children\":[],\"createBy\":\"admin\",\"icon\":\"peoples\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuName\":\"老人信息\",\"menuType\":\"M\",\"orderNum\":0,\"params\":{},\"parentId\":2006,\"path\":\"/olderinfo\",\"status\":\"0\",\"visible\":\"0\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-02 23:26:33', 26),
       (170, '代码生成', 2, 'com.ehealth.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"strategy\",\"className\":\"InterventionStrategy\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"策略ID\",\"columnId\":269,\"columnName\":\"id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:52\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":25,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Name\",\"columnComment\":\"策略名称\",\"columnId\":270,\"columnName\":\"name\",\"columnType\":\"varchar(200)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:52\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"name\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":25,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Description\",\"columnComment\":\"策略描述/说明\",\"columnId\":271,\"columnName\":\"description\",\"columnType\":\"text\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:52\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"textarea\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"description\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":25,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"MinScore\",\"columnComment\":\"最小得分阈值\",\"columnId\":272,\"columnName\":\"min_score\",\"columnType\":\"decimal(6,2)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:52\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequ',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-03 16:00:01', 129),
       (171, '代码生成', 8, 'com.ehealth.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin',
        '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"t_intervention_strategy\"}', NULL,
        0, NULL, '2025-12-03 16:00:03', 300),
       (172, '代码生成', 2, 'com.ehealth.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"strategy\",\"className\":\"InterventionStrategy\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"策略ID\",\"columnId\":269,\"columnName\":\"id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:52\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":25,\"updateBy\":\"\",\"updateTime\":\"2025-12-03 16:00:01\",\"usableColumn\":false},{\"capJavaField\":\"Name\",\"columnComment\":\"策略名称\",\"columnId\":270,\"columnName\":\"name\",\"columnType\":\"varchar(200)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:52\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"name\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":25,\"updateBy\":\"\",\"updateTime\":\"2025-12-03 16:00:01\",\"usableColumn\":false},{\"capJavaField\":\"Description\",\"columnComment\":\"策略描述/说明\",\"columnId\":271,\"columnName\":\"description\",\"columnType\":\"text\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:52\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"textarea\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"description\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":25,\"updateBy\":\"\",\"updateTime\":\"2025-12-03 16:00:01\",\"usableColumn\":false},{\"capJavaField\":\"MinScore\",\"columnComment\":\"最小得分阈值\",\"columnId\":272,\"columnName\":\"min_score\",\"columnType\":\"decimal(6,2)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:52\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-03 16:00:56', 33),
       (173, '代码生成', 2, 'com.ehealth.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"strategy\",\"className\":\"InterventionStrategy\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"策略ID\",\"columnId\":269,\"columnName\":\"id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:52\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isList\":\"1\",\"isPk\":\"1\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":true,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":25,\"updateBy\":\"\",\"updateTime\":\"2025-12-03 16:00:56\",\"usableColumn\":false},{\"capJavaField\":\"Name\",\"columnComment\":\"策略名称\",\"columnId\":270,\"columnName\":\"name\",\"columnType\":\"varchar(200)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:52\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"name\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":25,\"updateBy\":\"\",\"updateTime\":\"2025-12-03 16:00:56\",\"usableColumn\":false},{\"capJavaField\":\"Description\",\"columnComment\":\"策略描述/说明\",\"columnId\":271,\"columnName\":\"description\",\"columnType\":\"text\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:52\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"textarea\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"description\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":25,\"updateBy\":\"\",\"updateTime\":\"2025-12-03 16:00:56\",\"usableColumn\":false},{\"capJavaField\":\"MinScore\",\"columnComment\":\"最小得分阈值\",\"columnId\":272,\"columnName\":\"min_score\",\"columnType\":\"decimal(6,2)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:52\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-03 16:01:32', 36),
       (174, '代码生成', 2, 'com.ehealth.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"material\",\"className\":\"GuidanceMaterial\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"资料ID\",\"columnId\":309,\"columnName\":\"id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:56\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isList\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":32,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"StrategyId\",\"columnComment\":\"所属策略ID\",\"columnId\":310,\"columnName\":\"strategy_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:56\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"strategyId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":32,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Title\",\"columnComment\":\"资料标题\",\"columnId\":311,\"columnName\":\"title\",\"columnType\":\"varchar(200)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:56\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"title\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":32,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"FileUrl\",\"columnComment\":\"文件URL（可选）\",\"columnId\":312,\"columnName\":\"file_url\",\"columnType\":\"varchar(500)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:56\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"0\",\"isRequ',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-03 16:03:15', 20),
       (175, '代码生成', 2, 'com.ehealth.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"mode\",\"className\":\"InterventionMode\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"模式ID\",\"columnId\":314,\"columnName\":\"id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:56\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isList\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":33,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"StrategyId\",\"columnComment\":\"所属策略ID\",\"columnId\":315,\"columnName\":\"strategy_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:56\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"strategyId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":33,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"ModeName\",\"columnComment\":\"模式名称\",\"columnId\":316,\"columnName\":\"mode_name\",\"columnType\":\"varchar(200)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:56\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"modeName\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":33,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Description\",\"columnComment\":\"模式描述/说明\",\"columnId\":317,\"columnName\":\"description\",\"columnType\":\"text\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:56\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"textarea\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\"',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-03 16:04:31', 57),
       (176, '代码生成', 2, 'com.ehealth.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"work\",\"className\":\"VolunteerWork\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"工作量记录ID\",\"columnId\":67,\"columnName\":\"id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:28\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isList\":\"1\",\"isPk\":\"1\",\"isQuery\":\"0\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":8,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"VolunteerId\",\"columnComment\":\"志愿者ID（来自t_simple_user，角色=volunteer）\",\"columnId\":68,\"columnName\":\"volunteer_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:28\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"volunteerId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":8,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"SessionId\",\"columnComment\":\"服务会话ID（对应一次服务）\",\"columnId\":69,\"columnName\":\"session_id\",\"columnType\":\"char(32)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:28\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"sessionId\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":8,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"ServedCount\",\"columnComment\":\"服务人次（被调查用户数）\",\"columnId\":70,\"columnName\":\"served_count\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:28\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isI',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-03 16:08:23', 48),
       (177, '代码生成', 2, 'com.ehealth.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"guidance\",\"className\":\"ExpertGuidance\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"指导记录ID（BIGINT）\",\"columnId\":343,\"columnName\":\"id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:46:01\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isList\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":37,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"UserId\",\"columnComment\":\"被指导用户ID（来自t_survey_user）\",\"columnId\":344,\"columnName\":\"user_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:46:01\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"userId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":37,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"ModeId\",\"columnComment\":\"所属干预模式ID\",\"columnId\":345,\"columnName\":\"mode_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:46:01\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"modeId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":37,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"GuidanceText\",\"columnComment\":\"专家指导文字内容\",\"columnId\":346,\"columnName\":\"guidance_text\",\"columnType\":\"text\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:46:01\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"textarea\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"is',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-03 16:10:13', 36),
       (178, '代码生成', 2, 'com.ehealth.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"category\",\"className\":\"PrescriptionCategory\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"处方类别ID\",\"columnId\":279,\"columnName\":\"id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:52\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isList\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":27,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Name\",\"columnComment\":\"处方类别名称\",\"columnId\":280,\"columnName\":\"name\",\"columnType\":\"varchar(100)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:52\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"name\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":27,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Description\",\"columnComment\":\"处方描述/说明\",\"columnId\":281,\"columnName\":\"description\",\"columnType\":\"text\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:52\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"textarea\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"description\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":27,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"CreateTime\",\"columnComment\":\"创建时间\",\"columnId\":282,\"columnName\":\"create_time\",\"columnType\":\"datetime\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:52\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"datetime\",\"increment\":false,\"insert\":false,\"isIncrement\":\"0\",\"isInsert\":\"0\",\"isList\":\"1\",\"isPk\":\"0\",\"isRequired\":',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-03 16:11:54', 38),
       (179, '代码生成', 2, 'com.ehealth.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"item\",\"className\":\"PrescriptionItem\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"内容ID\",\"columnId\":283,\"columnName\":\"id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:52\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isList\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":28,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"CategoryId\",\"columnComment\":\"所属处方类别ID\",\"columnId\":284,\"columnName\":\"category_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:52\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"categoryId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":28,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"ExerciseType\",\"columnComment\":\"运动类型\",\"columnId\":285,\"columnName\":\"exercise_type\",\"columnType\":\"varchar(50)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:52\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"exerciseType\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":28,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"ContentKey\",\"columnComment\":\"内容项标识（如“运动频率”）\",\"columnId\":286,\"columnName\":\"content_key\",\"columnType\":\"varchar(100)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:52\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-03 16:14:33', 40),
       (180, '代码生成', 2, 'com.ehealth.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"elevation\",\"className\":\"Elevation\",\"columns\":[{\"capJavaField\":\"Id\",\"columnId\":337,\"columnName\":\"id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:46:01\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isList\":\"0\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":36,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Province\",\"columnComment\":\"省份\",\"columnId\":338,\"columnName\":\"province\",\"columnType\":\"varchar(50)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:46:01\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"province\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":36,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"City\",\"columnComment\":\"市/自治州\",\"columnId\":339,\"columnName\":\"city\",\"columnType\":\"varchar(50)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:46:01\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"city\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":36,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"CityElevation\",\"columnComment\":\"市海拔高度\",\"columnId\":340,\"columnName\":\"city_elevation\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:46:01\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"cityElevat',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-03 16:19:59', 49),
       (181, '代码生成', 2, 'com.ehealth.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"division\",\"className\":\"AdminDivision\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"主键ID\",\"columnId\":324,\"columnName\":\"id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:46:00\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":35,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"DivisionCode\",\"columnComment\":\"行政区划代码（身份证前6位）\",\"columnId\":325,\"columnName\":\"division_code\",\"columnType\":\"char(6)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:46:00\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"divisionCode\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":35,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"ProvinceCode\",\"columnComment\":\"省级代码\",\"columnId\":326,\"columnName\":\"province_code\",\"columnType\":\"char(2)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:46:00\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"provinceCode\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":35,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"CityCode\",\"columnComment\":\"地级市代码\",\"columnId\":327,\"columnName\":\"city_code\",\"columnType\":\"char(2)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:46:00\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQue',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-03 16:21:58', 26),
       (182, '代码生成', 2, 'com.ehealth.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"simpleUser\",\"className\":\"SimpleUser\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"用户主键（志愿者/非被调查者）\",\"columnId\":103,\"columnName\":\"id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:50\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isList\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":13,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Username\",\"columnComment\":\"登录用户名\",\"columnId\":104,\"columnName\":\"username\",\"columnType\":\"varchar(50)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:50\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"username\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":13,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"PasswordHash\",\"columnComment\":\"登录密码哈希\",\"columnId\":105,\"columnName\":\"password_hash\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:50\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"0\",\"isRequired\":\"1\",\"javaField\":\"passwordHash\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":false,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":13,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"RealName\",\"columnComment\":\"真实姓名\",\"columnId\":106,\"columnName\":\"real_name\",\"columnType\":\"varchar(100)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:50\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\"',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-03 16:23:52', 35),
       (183, '代码生成', 2, 'com.ehealth.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"familyRelation\",\"className\":\"FamilyRelation\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"关系记录主键\",\"columnId\":348,\"columnName\":\"id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:46:01\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isList\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":38,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"SurveyUserId\",\"columnComment\":\"被调查用户ID\",\"columnId\":349,\"columnName\":\"survey_user_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:46:01\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"surveyUserId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":38,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"FamilyUserId\",\"columnComment\":\"家属用户ID（来自t_simple_user）\",\"columnId\":350,\"columnName\":\"family_user_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:46:01\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"familyUserId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":38,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Relationship\",\"columnComment\":\"关系描述（如：母子、夫妻等）\",\"columnId\":351,\"columnName\":\"relationship\",\"columnType\":\"varchar(50)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:46:01\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"i',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-03 16:26:35', 14),
       (184, '代码生成', 2, 'com.ehealth.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"surveyUser\",\"className\":\"SurveyUser\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"被调查用户主键\",\"columnId\":179,\"columnName\":\"id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:29\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isList\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":20,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"RealName\",\"columnComment\":\"真实姓名\",\"columnId\":180,\"columnName\":\"real_name\",\"columnType\":\"varchar(100)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:29\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"realName\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":20,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"BirthDate\",\"columnComment\":\"出生年月\",\"columnId\":181,\"columnName\":\"birth_date\",\"columnType\":\"date\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:29\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"datetime\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"0\",\"isRequired\":\"1\",\"javaField\":\"birthDate\",\"javaType\":\"Date\",\"list\":true,\"params\":{},\"pk\":false,\"query\":false,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":20,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Gender\",\"columnComment\":\"性别（M男 F女 O其他）\",\"columnId\":182,\"columnName\":\"gender\",\"columnType\":\"enum(\'M\',\'F\',\'O\')\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:29\",\"dictType\":\"gender\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-03 16:32:15', 60),
       (185, '代码生成', 2, 'com.ehealth.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"socialRelationship\",\"className\":\"SurveySocialRelationship\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"主键\",\"columnId\":241,\"columnName\":\"id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:41\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isList\":\"0\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":23,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"UserId\",\"columnComment\":\"关联用户ID\",\"columnId\":242,\"columnName\":\"user_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:41\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"userId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":23,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"FatherStatus\",\"columnComment\":\"父亲是否健在\",\"columnId\":243,\"columnName\":\"father_status\",\"columnType\":\"enum(\'健在\',\'已故\')\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:41\",\"dictType\":\"parent_status\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"0\",\"isRequired\":\"1\",\"javaField\":\"fatherStatus\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":false,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":23,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"FatherAliveAge\",\"columnComment\":\"父亲健在时的年龄（岁）\",\"columnId\":244,\"columnName\":\"father_alive_age\",\"columnType\":\"int unsigned\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:41\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-03 16:39:24', 33),
       (186, '代码生成', 3, 'com.ehealth.generator.controller.GenController.remove()', 'DELETE', 1, 'admin', '研发部门',
        '/tool/gen/12', '127.0.0.1', '内网IP', '[12]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL,
        '2025-12-03 18:15:06', 18),
       (187, '代码生成', 6, 'com.ehealth.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin',
        '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"t_survey_body_measurement\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-03 18:15:09', 47),
       (188, '代码生成', 2, 'com.ehealth.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"measurement\",\"className\":\"SurveyBodyMeasurement\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"主键\",\"columnId\":479,\"columnName\":\"id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-12-03 18:15:09\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":45,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"UserId\",\"columnComment\":\"关联用户ID\",\"columnId\":480,\"columnName\":\"user_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-12-03 18:15:09\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"userId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":45,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"HeightM\",\"columnComment\":\"身高（米）\",\"columnId\":481,\"columnName\":\"height_m\",\"columnType\":\"decimal(3,2)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-03 18:15:09\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"0\",\"isRequired\":\"1\",\"javaField\":\"heightM\",\"javaType\":\"BigDecimal\",\"list\":true,\"params\":{},\"pk\":false,\"query\":false,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":45,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"WeightKg\",\"columnComment\":\"体重（公斤）\",\"columnId\":482,\"columnName\":\"weight_kg\",\"columnType\":\"decimal(5,2)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-03 18:15:09\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"0\",\"isRequired\":',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-03 18:16:39', 25),
       (189, '代码生成', 2, 'com.ehealth.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"healthRelated\",\"className\":\"SurveyHealthRelated\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"主键\",\"columnId\":116,\"columnName\":\"id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:56\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":15,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"UserId\",\"columnComment\":\"关联用户ID\",\"columnId\":117,\"columnName\":\"user_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:56\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"userId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":15,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"PensionInsurance\",\"columnComment\":\"养老保险\",\"columnId\":118,\"columnName\":\"pension_insurance\",\"columnType\":\"varchar(100)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:56\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"pensionInsurance\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":15,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"MedicalInsurance\",\"columnComment\":\"医疗保险\",\"columnId\":119,\"columnName\":\"medical_insurance\",\"columnType\":\"varchar(100)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:56\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"i',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-03 19:23:33', 18),
       (190, '代码生成', 2, 'com.ehealth.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"healthRelated\",\"className\":\"SurveyHealthRelated\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"主键\",\"columnId\":116,\"columnName\":\"id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:56\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":15,\"updateBy\":\"\",\"updateTime\":\"2025-12-03 19:23:33\",\"usableColumn\":false},{\"capJavaField\":\"UserId\",\"columnComment\":\"关联用户ID\",\"columnId\":117,\"columnName\":\"user_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:56\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"userId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":15,\"updateBy\":\"\",\"updateTime\":\"2025-12-03 19:23:33\",\"usableColumn\":false},{\"capJavaField\":\"PensionInsurance\",\"columnComment\":\"养老保险\",\"columnId\":118,\"columnName\":\"pension_insurance\",\"columnType\":\"varchar(100)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:56\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"0\",\"isRequired\":\"0\",\"javaField\":\"pensionInsurance\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":15,\"updateBy\":\"\",\"updateTime\":\"2025-12-03 19:23:33\",\"usableColumn\":false},{\"capJavaField\":\"MedicalInsurance\",\"columnComment\":\"医疗保险\",\"columnId\":119,\"columnName\":\"medical_insurance\",\"columnType\":\"varchar(100)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:56\",\"dictType\":\"\",\"edit\":true,\"htmlT',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-03 19:26:40', 17),
       (191, '代码生成', 2, 'com.ehealth.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"healthRelated\",\"className\":\"SurveyHealthRelated\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"主键\",\"columnId\":116,\"columnName\":\"id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:56\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":15,\"updateBy\":\"\",\"updateTime\":\"2025-12-03 19:26:40\",\"usableColumn\":false},{\"capJavaField\":\"UserId\",\"columnComment\":\"关联用户ID\",\"columnId\":117,\"columnName\":\"user_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:56\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"userId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":15,\"updateBy\":\"\",\"updateTime\":\"2025-12-03 19:26:40\",\"usableColumn\":false},{\"capJavaField\":\"PensionInsurance\",\"columnComment\":\"养老保险\",\"columnId\":118,\"columnName\":\"pension_insurance\",\"columnType\":\"varchar(100)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:56\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"0\",\"isRequired\":\"0\",\"javaField\":\"pensionInsurance\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":15,\"updateBy\":\"\",\"updateTime\":\"2025-12-03 19:26:40\",\"usableColumn\":false},{\"capJavaField\":\"MedicalInsurance\",\"columnComment\":\"医疗保险\",\"columnId\":119,\"columnName\":\"medical_insurance\",\"columnType\":\"varchar(100)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:56\",\"dictType\":\"\",\"edit\":true,\"htmlT',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-03 19:29:49', 23),
       (192, '字典类型', 1, 'com.ehealth.web.controller.system.SysDictTypeController.add()', 'POST', 1, 'admin',
        '研发部门', '/system/dict/type', '127.0.0.1', '内网IP',
        '{\"createBy\":\"admin\",\"dictName\":\"现住地类型\",\"dictType\":\"residence_type\",\"params\":{},\"status\":\"0\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-03 19:31:04', 13),
       (193, '字典数据', 1, 'com.ehealth.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin',
        '研发部门', '/system/dict/data', '127.0.0.1', '内网IP',
        '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"城或镇中心区\",\"dictSort\":0,\"dictType\":\"residence_type\",\"dictValue\":\"城或镇中心区\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-03 19:31:43', 22),
       (194, '字典数据', 1, 'com.ehealth.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin',
        '研发部门', '/system/dict/data', '127.0.0.1', '内网IP',
        '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"城乡或镇乡结合区\",\"dictSort\":1,\"dictType\":\"residence_type\",\"dictValue\":\"城乡或镇乡结合区\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-03 19:31:59', 14),
       (195, '字典数据', 1, 'com.ehealth.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin',
        '研发部门', '/system/dict/data', '127.0.0.1', '内网IP',
        '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"农村\",\"dictSort\":2,\"dictType\":\"residence_type\",\"dictValue\":\"农村\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-03 19:32:12', 13),
       (196, '字典数据', 1, 'com.ehealth.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin',
        '研发部门', '/system/dict/data', '127.0.0.1', '内网IP',
        '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"特殊区域\",\"dictSort\":4,\"dictType\":\"residence_type\",\"dictValue\":\"特殊区域\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-03 19:32:23', 23),
       (197, '字典数据', 2, 'com.ehealth.web.controller.system.SysDictDataController.edit()', 'PUT', 1, 'admin',
        '研发部门', '/system/dict/data', '127.0.0.1', '内网IP',
        '{\"createBy\":\"admin\",\"createTime\":\"2025-12-03 19:32:23\",\"default\":false,\"dictCode\":306,\"dictLabel\":\"特殊区域\",\"dictSort\":3,\"dictType\":\"residence_type\",\"dictValue\":\"特殊区域\",\"isDefault\":\"N\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-03 19:32:27', 11),
       (198, '代码生成', 2, 'com.ehealth.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"healthRelated\",\"className\":\"SurveyHealthRelated\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"主键\",\"columnId\":116,\"columnName\":\"id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:56\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":15,\"updateBy\":\"\",\"updateTime\":\"2025-12-03 19:29:49\",\"usableColumn\":false},{\"capJavaField\":\"UserId\",\"columnComment\":\"关联用户ID\",\"columnId\":117,\"columnName\":\"user_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:56\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"userId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":15,\"updateBy\":\"\",\"updateTime\":\"2025-12-03 19:29:49\",\"usableColumn\":false},{\"capJavaField\":\"PensionInsurance\",\"columnComment\":\"养老保险\",\"columnId\":118,\"columnName\":\"pension_insurance\",\"columnType\":\"varchar(100)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:56\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"0\",\"isRequired\":\"0\",\"javaField\":\"pensionInsurance\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":15,\"updateBy\":\"\",\"updateTime\":\"2025-12-03 19:29:49\",\"usableColumn\":false},{\"capJavaField\":\"MedicalInsurance\",\"columnComment\":\"医疗保险\",\"columnId\":119,\"columnName\":\"medical_insurance\",\"columnType\":\"varchar(100)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:56\",\"dictType\":\"\",\"edit\":true,\"htmlT',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-03 19:32:41', 25),
       (199, '代码生成', 2, 'com.ehealth.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"healthRelated\",\"className\":\"SurveyHealthRelated\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"主键\",\"columnId\":116,\"columnName\":\"id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:56\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":15,\"updateBy\":\"\",\"updateTime\":\"2025-12-03 19:32:41\",\"usableColumn\":false},{\"capJavaField\":\"UserId\",\"columnComment\":\"关联用户ID\",\"columnId\":117,\"columnName\":\"user_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:56\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"userId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":15,\"updateBy\":\"\",\"updateTime\":\"2025-12-03 19:32:41\",\"usableColumn\":false},{\"capJavaField\":\"PensionInsurance\",\"columnComment\":\"养老保险\",\"columnId\":118,\"columnName\":\"pension_insurance\",\"columnType\":\"varchar(100)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:56\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"0\",\"isRequired\":\"0\",\"javaField\":\"pensionInsurance\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":15,\"updateBy\":\"\",\"updateTime\":\"2025-12-03 19:32:41\",\"usableColumn\":false},{\"capJavaField\":\"MedicalInsurance\",\"columnComment\":\"医疗保险\",\"columnId\":119,\"columnName\":\"medical_insurance\",\"columnType\":\"varchar(100)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:56\",\"dictType\":\"\",\"edit\":true,\"htmlT',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-03 19:33:05', 29),
       (200, '代码生成', 2, 'com.ehealth.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"medicalHistory\",\"className\":\"SurveyMedicalHistory\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"主键\",\"columnId\":443,\"columnName\":\"id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:52:29\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":44,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"UserId\",\"columnComment\":\"关联用户ID\",\"columnId\":444,\"columnName\":\"user_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:52:29\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"userId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":44,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"HasHypertension\",\"columnComment\":\"是否有高血压\",\"columnId\":445,\"columnName\":\"has_hypertension\",\"columnType\":\"enum(\'是\',\'否/不清楚\')\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:52:29\",\"dictType\":\"has_hypertension\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"hasHypertension\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":44,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"HypertensionYears\",\"columnComment\":\"高血压确诊几年\",\"columnId\":446,\"columnName\":\"hypertension_years\",\"columnType\":\"int unsigned\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:52:29\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"i',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-03 19:41:38', 41),
       (201, '代码生成', 2, 'com.ehealth.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"expert\",\"className\":\"Expert\",\"columns\":[{\"capJavaField\":\"Id\",\"columnId\":299,\"columnName\":\"id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:56\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":31,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Name\",\"columnComment\":\"姓名\",\"columnId\":300,\"columnName\":\"name\",\"columnType\":\"varchar(50)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:56\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"name\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":31,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Gender\",\"columnComment\":\"性别（M男 F女 O其他）\",\"columnId\":301,\"columnName\":\"gender\",\"columnType\":\"enum(\'M\',\'F\',\'O\')\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:56\",\"dictType\":\"gender\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"0\",\"isRequired\":\"1\",\"javaField\":\"gender\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":false,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":31,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"IdCard\",\"columnComment\":\"身份证号\",\"columnId\":302,\"columnName\":\"id_card\",\"columnType\":\"varchar(18)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:56\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"idCard\",\"javaTy',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-03 19:43:17', 16),
       (202, '代码生成', 2, 'com.ehealth.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"volunteer\",\"className\":\"Volunteer\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"ID\",\"columnId\":75,\"columnName\":\"id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:32\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":9,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Name\",\"columnComment\":\"姓名\",\"columnId\":76,\"columnName\":\"name\",\"columnType\":\"varchar(50)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:32\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"name\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":9,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Gender\",\"columnComment\":\"性别（M男 F女 O其他）\",\"columnId\":77,\"columnName\":\"gender\",\"columnType\":\"enum(\'M\',\'F\',\'O\')\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:32\",\"dictType\":\"gender\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"0\",\"isRequired\":\"1\",\"javaField\":\"gender\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":false,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":9,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"IdCard\",\"columnComment\":\"身份证号\",\"columnId\":78,\"columnName\":\"id_card\",\"columnType\":\"varchar(18)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:32\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaFie',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-03 19:46:38', 23),
       (203, '代码生成', 2, 'com.ehealth.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"volunteer\",\"className\":\"Volunteer\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"ID\",\"columnId\":75,\"columnName\":\"id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:32\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":9,\"updateBy\":\"\",\"updateTime\":\"2025-12-03 19:46:37\",\"usableColumn\":false},{\"capJavaField\":\"Name\",\"columnComment\":\"姓名\",\"columnId\":76,\"columnName\":\"name\",\"columnType\":\"varchar(50)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:32\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"name\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":9,\"updateBy\":\"\",\"updateTime\":\"2025-12-03 19:46:37\",\"usableColumn\":false},{\"capJavaField\":\"Gender\",\"columnComment\":\"性别（M男 F女 O其他）\",\"columnId\":77,\"columnName\":\"gender\",\"columnType\":\"enum(\'M\',\'F\',\'O\')\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:32\",\"dictType\":\"gender\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"0\",\"isRequired\":\"1\",\"javaField\":\"gender\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":false,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":9,\"updateBy\":\"\",\"updateTime\":\"2025-12-03 19:46:37\",\"usableColumn\":false},{\"capJavaField\":\"IdCard\",\"columnComment\":\"身份证号\",\"columnId\":78,\"columnName\":\"id_card\",\"columnType\":\"varchar(18)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:40:32\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isE',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-03 19:48:01', 12),
       (204, '代码生成', 2, 'com.ehealth.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"expert\",\"className\":\"Expert\",\"columns\":[{\"capJavaField\":\"Id\",\"columnId\":299,\"columnName\":\"id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:56\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":31,\"updateBy\":\"\",\"updateTime\":\"2025-12-03 19:43:17\",\"usableColumn\":false},{\"capJavaField\":\"Name\",\"columnComment\":\"姓名\",\"columnId\":300,\"columnName\":\"name\",\"columnType\":\"varchar(50)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:56\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"name\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":31,\"updateBy\":\"\",\"updateTime\":\"2025-12-03 19:43:17\",\"usableColumn\":false},{\"capJavaField\":\"Gender\",\"columnComment\":\"性别（M男 F女 O其他）\",\"columnId\":301,\"columnName\":\"gender\",\"columnType\":\"enum(\'M\',\'F\',\'O\')\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:56\",\"dictType\":\"gender\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"0\",\"isRequired\":\"1\",\"javaField\":\"gender\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":false,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":31,\"updateBy\":\"\",\"updateTime\":\"2025-12-03 19:43:17\",\"usableColumn\":false},{\"capJavaField\":\"IdCard\",\"columnComment\":\"身份证号\",\"columnId\":302,\"columnName\":\"id_card\",\"columnType\":\"varchar(18)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:56\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncremen',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-03 19:48:17', 15),
       (205, '代码生成', 2, 'com.ehealth.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"lifestyle\",\"className\":\"TSurveyLifestyle\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"主键\",\"columnId\":419,\"columnName\":\"id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:52:26\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":43,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"UserId\",\"columnComment\":\"关联用户ID\",\"columnId\":420,\"columnName\":\"user_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:52:26\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"userId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":43,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"SmokingStatus\",\"columnComment\":\"吸烟状态\",\"columnId\":421,\"columnName\":\"smoking_status\",\"columnType\":\"enum(\'从不吸烟\',\'既往吸烟\',\'被动吸烟\',\'当前吸烟\')\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:52:26\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"radio\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"smokingStatus\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":43,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"SmokingStartAge\",\"columnComment\":\"开始吸烟年龄（岁）\",\"columnId\":422,\"columnName\":\"smoking_start_age\",\"columnType\":\"int unsigned\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:52:26\",\"dictType\":\"\",\"edit\":true,\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-03 19:50:29', 36),
       (206, '代码生成', 2, 'com.ehealth.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"lifestyle\",\"className\":\"SurveyLifestyle\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"主键\",\"columnId\":419,\"columnName\":\"id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:52:26\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":43,\"updateBy\":\"\",\"updateTime\":\"2025-12-03 19:50:29\",\"usableColumn\":false},{\"capJavaField\":\"UserId\",\"columnComment\":\"关联用户ID\",\"columnId\":420,\"columnName\":\"user_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:52:26\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"userId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":43,\"updateBy\":\"\",\"updateTime\":\"2025-12-03 19:50:29\",\"usableColumn\":false},{\"capJavaField\":\"SmokingStatus\",\"columnComment\":\"吸烟状态\",\"columnId\":421,\"columnName\":\"smoking_status\",\"columnType\":\"enum(\'从不吸烟\',\'既往吸烟\',\'被动吸烟\',\'当前吸烟\')\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:52:26\",\"dictType\":\"smoking_status\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"0\",\"isRequired\":\"0\",\"javaField\":\"smokingStatus\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":43,\"updateBy\":\"\",\"updateTime\":\"2025-12-03 19:50:29\",\"usableColumn\":false},{\"capJavaField\":\"SmokingStartAge\",\"columnComment\":\"开始吸烟年龄（岁）\",\"columnId\":422,\"columnName\":\"smoking_start_age\",\"columnType\":\"int unsigned\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:52:26\",\"dictType',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-03 19:53:32', 27),
       (207, '代码生成', 8, 'com.ehealth.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin',
        '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"t_section,t_question\"}', NULL, 0,
        NULL, '2025-12-03 20:22:45', 342),
       (208, '代码生成', 8, 'com.ehealth.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin',
        '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP',
        '{\"tables\":\"t_option_score,t_question,t_section\"}', NULL, 0, NULL, '2025-12-03 20:23:20', 263),
       (209, '代码生成', 2, 'com.ehealth.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"mode\",\"className\":\"InterventionMode\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"模式ID\",\"columnId\":314,\"columnName\":\"id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:56\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isList\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":33,\"updateBy\":\"\",\"updateTime\":\"2025-12-03 16:04:31\",\"usableColumn\":false},{\"capJavaField\":\"StrategyId\",\"columnComment\":\"所属策略ID\",\"columnId\":315,\"columnName\":\"strategy_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:56\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"strategyId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":33,\"updateBy\":\"\",\"updateTime\":\"2025-12-03 16:04:31\",\"usableColumn\":false},{\"capJavaField\":\"ModeName\",\"columnComment\":\"模式名称\",\"columnId\":316,\"columnName\":\"mode_name\",\"columnType\":\"varchar(200)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:56\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"modeName\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":33,\"updateBy\":\"\",\"updateTime\":\"2025-12-03 16:04:31\",\"usableColumn\":false},{\"capJavaField\":\"Description\",\"columnComment\":\"模式描述/说明\",\"columnId\":317,\"columnName\":\"description\",\"columnType\":\"text\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:45:56\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"textarea\",\"increment',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-03 20:48:03', 20),
       (210, '代码生成', 8, 'com.ehealth.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin',
        '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP',
        '{\"tables\":\"t_intervention_mode,t_guidance_material\"}', NULL, 0, NULL, '2025-12-03 20:52:04', 187),
       (211, '菜单管理', 2, 'com.ehealth.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门',
        '/system/menu', '127.0.0.1', '内网IP',
        '{\"children\":[],\"createTime\":\"2025-12-02 20:47:50\",\"icon\":\"table\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2007,\"menuName\":\"量表管理\",\"menuType\":\"M\",\"orderNum\":6,\"params\":{},\"parentId\":0,\"path\":\"scale\",\"perms\":\"\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-03 21:00:07', 42),
       (212, '菜单管理', 2, 'com.ehealth.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门',
        '/system/menu', '127.0.0.1', '内网IP',
        '{\"children\":[],\"createTime\":\"2025-12-02 20:47:50\",\"icon\":\"table\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2007,\"menuName\":\"量表管理\",\"menuType\":\"M\",\"orderNum\":6,\"params\":{},\"parentId\":0,\"path\":\"/scale\",\"perms\":\"\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-03 21:00:30', 16),
       (213, '代码生成', 8, 'com.ehealth.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin',
        '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"t_volunteer_work\"}', NULL, 0, NULL,
        '2025-12-03 21:03:39', 321),
       (214, '代码生成', 8, 'com.ehealth.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin',
        '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"t_expert_guidance\"}', NULL, 0,
        NULL, '2025-12-03 21:03:50', 110),
       (215, '代码生成', 8, 'com.ehealth.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin',
        '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP',
        '{\"tables\":\"t_prescription_category,t_prescription_item\"}', NULL, 0, NULL, '2025-12-03 21:08:00', 243),
       (216, '代码生成', 8, 'com.ehealth.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin',
        '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"t_elevation\"}', NULL, 0, NULL,
        '2025-12-03 21:10:23', 167),
       (217, '代码生成', 8, 'com.ehealth.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin',
        '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"t_admin_division\"}', NULL, 0, NULL,
        '2025-12-03 21:14:58', 64),
       (218, '代码生成', 8, 'com.ehealth.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin',
        '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"t_simple_user\"}', NULL, 0, NULL,
        '2025-12-03 21:25:15', 312),
       (219, '代码生成', 8, 'com.ehealth.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin',
        '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"t_survey_user\"}', NULL, 0, NULL,
        '2025-12-03 21:27:23', 249),
       (220, '代码生成', 2, 'com.ehealth.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"familyRelation\",\"className\":\"FamilyRelation\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"关系记录主键\",\"columnId\":348,\"columnName\":\"id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:46:01\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isList\":\"0\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":38,\"updateBy\":\"\",\"updateTime\":\"2025-12-03 16:26:35\",\"usableColumn\":false},{\"capJavaField\":\"SurveyUserId\",\"columnComment\":\"被调查用户ID\",\"columnId\":349,\"columnName\":\"survey_user_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:46:01\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"surveyUserId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":38,\"updateBy\":\"\",\"updateTime\":\"2025-12-03 16:26:35\",\"usableColumn\":false},{\"capJavaField\":\"FamilyUserId\",\"columnComment\":\"家属用户ID（来自t_simple_user）\",\"columnId\":350,\"columnName\":\"family_user_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:46:01\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"familyUserId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":38,\"updateBy\":\"\",\"updateTime\":\"2025-12-03 16:26:35\",\"usableColumn\":false},{\"capJavaField\":\"Relationship\",\"columnComment\":\"关系描述（如：母子、夫妻等）\",\"columnId\":351,\"columnName\":\"relationship\",\"columnType\":\"varchar(50)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-30 16:46:01\",\"dic',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-03 21:29:55', 160),
       (221, '代码生成', 8, 'com.ehealth.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin',
        '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"t_family_relation\"}', NULL, 0,
        NULL, '2025-12-03 21:30:17', 186),
       (222, '代码生成', 8, 'com.ehealth.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin',
        '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"t_survey_social_relationship\"}',
        NULL, 0, NULL, '2025-12-03 21:31:59', 127),
       (223, '代码生成', 8, 'com.ehealth.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin',
        '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"t_survey_body_measurement\"}', NULL,
        0, NULL, '2025-12-03 21:33:52', 183),
       (224, '代码生成', 8, 'com.ehealth.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin',
        '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"t_survey_health_related\"}', NULL,
        0, NULL, '2025-12-03 21:35:07', 75),
       (225, '代码生成', 8, 'com.ehealth.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin',
        '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"t_survey_lifestyle\"}', NULL, 0,
        NULL, '2025-12-03 21:37:55', 239),
       (226, '代码生成', 8, 'com.ehealth.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin',
        '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"t_survey_medical_history\"}', NULL,
        0, NULL, '2025-12-03 21:39:23', 327),
       (227, '代码生成', 8, 'com.ehealth.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin',
        '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"t_expert\"}', NULL, 0, NULL,
        '2025-12-03 21:40:54', 147),
       (228, '代码生成', 8, 'com.ehealth.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin',
        '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"t_volunteer\"}', NULL, 0, NULL,
        '2025-12-03 21:43:19', 127);
/*!40000 ALTER TABLE `sys_oper_log` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `sys_post`
--

DROP TABLE IF EXISTS `sys_post`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_post`
(
    `post_id`     bigint      NOT NULL AUTO_INCREMENT COMMENT '岗位ID',
    `post_code`   varchar(64) NOT NULL COMMENT '岗位编码',
    `post_name`   varchar(50) NOT NULL COMMENT '岗位名称',
    `post_sort`   int         NOT NULL COMMENT '显示顺序',
    `status`      char(1)     NOT NULL COMMENT '状态（0正常 1停用）',
    `create_by`   varchar(64)  DEFAULT '' COMMENT '创建者',
    `create_time` datetime     DEFAULT NULL COMMENT '创建时间',
    `update_by`   varchar(64)  DEFAULT '' COMMENT '更新者',
    `update_time` datetime     DEFAULT NULL COMMENT '更新时间',
    `remark`      varchar(500) DEFAULT NULL COMMENT '备注',
    PRIMARY KEY (`post_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='岗位信息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_post`
--

LOCK
TABLES `sys_post` WRITE;
/*!40000 ALTER TABLE `sys_post` DISABLE KEYS */;
INSERT INTO `sys_post`
VALUES (1, 'ceo', '董事长', 1, '0', 'admin', '2025-11-30 14:50:30', '', NULL, ''),
       (2, 'se', '项目经理', 2, '0', 'admin', '2025-11-30 14:50:30', '', NULL, ''),
       (3, 'hr', '人力资源', 3, '0', 'admin', '2025-11-30 14:50:30', '', NULL, ''),
       (4, 'user', '普通员工', 4, '0', 'admin', '2025-11-30 14:50:30', '', NULL, '');
/*!40000 ALTER TABLE `sys_post` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `sys_role`
--

DROP TABLE IF EXISTS `sys_role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_role`
(
    `role_id`             bigint       NOT NULL AUTO_INCREMENT COMMENT '角色ID',
    `role_name`           varchar(30)  NOT NULL COMMENT '角色名称',
    `role_key`            varchar(100) NOT NULL COMMENT '角色权限字符串',
    `role_sort`           int          NOT NULL COMMENT '显示顺序',
    `data_scope`          char(1)      DEFAULT '1' COMMENT '数据范围（1：全部数据权限 2：自定数据权限 3：本部门数据权限 4：本部门及以下数据权限）',
    `menu_check_strictly` tinyint(1) DEFAULT '1' COMMENT '菜单树选择项是否关联显示',
    `dept_check_strictly` tinyint(1) DEFAULT '1' COMMENT '部门树选择项是否关联显示',
    `status`              char(1)      NOT NULL COMMENT '角色状态（0正常 1停用）',
    `del_flag`            char(1)      DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
    `create_by`           varchar(64)  DEFAULT '' COMMENT '创建者',
    `create_time`         datetime     DEFAULT NULL COMMENT '创建时间',
    `update_by`           varchar(64)  DEFAULT '' COMMENT '更新者',
    `update_time`         datetime     DEFAULT NULL COMMENT '更新时间',
    `remark`              varchar(500) DEFAULT NULL COMMENT '备注',
    PRIMARY KEY (`role_id`)
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='角色信息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_role`
--

LOCK
TABLES `sys_role` WRITE;
/*!40000 ALTER TABLE `sys_role` DISABLE KEYS */;
INSERT INTO `sys_role`
VALUES (1, '超级管理员', 'admin', 1, '1', 1, 1, '0', '0', 'admin', '2025-11-30 14:50:30', '', NULL, '超级管理员'),
       (2, '普通角色', 'common', 2, '2', 1, 1, '0', '0', 'admin', '2025-11-30 14:50:30', '', NULL, '普通角色');
/*!40000 ALTER TABLE `sys_role` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `sys_role_dept`
--

DROP TABLE IF EXISTS `sys_role_dept`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_role_dept`
(
    `role_id` bigint NOT NULL COMMENT '角色ID',
    `dept_id` bigint NOT NULL COMMENT '部门ID',
    PRIMARY KEY (`role_id`, `dept_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='角色和部门关联表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_role_dept`
--

LOCK
TABLES `sys_role_dept` WRITE;
/*!40000 ALTER TABLE `sys_role_dept` DISABLE KEYS */;
INSERT INTO `sys_role_dept`
VALUES (2, 100),
       (2, 101),
       (2, 105);
/*!40000 ALTER TABLE `sys_role_dept` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `sys_role_menu`
--

DROP TABLE IF EXISTS `sys_role_menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_role_menu`
(
    `role_id` bigint NOT NULL COMMENT '角色ID',
    `menu_id` bigint NOT NULL COMMENT '菜单ID',
    PRIMARY KEY (`role_id`, `menu_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='角色和菜单关联表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_role_menu`
--

LOCK
TABLES `sys_role_menu` WRITE;
/*!40000 ALTER TABLE `sys_role_menu` DISABLE KEYS */;
INSERT INTO `sys_role_menu`
VALUES (2, 1),
       (2, 2),
       (2, 3),
       (2, 4),
       (2, 100),
       (2, 101),
       (2, 102),
       (2, 103),
       (2, 104),
       (2, 105),
       (2, 106),
       (2, 107),
       (2, 108),
       (2, 109),
       (2, 110),
       (2, 111),
       (2, 112),
       (2, 113),
       (2, 114),
       (2, 115),
       (2, 116),
       (2, 117),
       (2, 500),
       (2, 501),
       (2, 1000),
       (2, 1001),
       (2, 1002),
       (2, 1003),
       (2, 1004),
       (2, 1005),
       (2, 1006),
       (2, 1007),
       (2, 1008),
       (2, 1009),
       (2, 1010),
       (2, 1011),
       (2, 1012),
       (2, 1013),
       (2, 1014),
       (2, 1015),
       (2, 1016),
       (2, 1017),
       (2, 1018),
       (2, 1019),
       (2, 1020),
       (2, 1021),
       (2, 1022),
       (2, 1023),
       (2, 1024),
       (2, 1025),
       (2, 1026),
       (2, 1027),
       (2, 1028),
       (2, 1029),
       (2, 1030),
       (2, 1031),
       (2, 1032),
       (2, 1033),
       (2, 1034),
       (2, 1035),
       (2, 1036),
       (2, 1037),
       (2, 1038),
       (2, 1039),
       (2, 1040),
       (2, 1041),
       (2, 1042),
       (2, 1043),
       (2, 1044),
       (2, 1045),
       (2, 1046),
       (2, 1047),
       (2, 1048),
       (2, 1049),
       (2, 1050),
       (2, 1051),
       (2, 1052),
       (2, 1053),
       (2, 1054),
       (2, 1055),
       (2, 1056),
       (2, 1057),
       (2, 1058),
       (2, 1059),
       (2, 1060);
/*!40000 ALTER TABLE `sys_role_menu` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `sys_user`
--

DROP TABLE IF EXISTS `sys_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_user`
(
    `user_id`         bigint      NOT NULL AUTO_INCREMENT COMMENT '用户ID',
    `dept_id`         bigint       DEFAULT NULL COMMENT '部门ID',
    `user_name`       varchar(30) NOT NULL COMMENT '用户账号',
    `nick_name`       varchar(30) NOT NULL COMMENT '用户昵称',
    `user_type`       varchar(2)   DEFAULT '00' COMMENT '用户类型（00系统用户）',
    `email`           varchar(50)  DEFAULT '' COMMENT '用户邮箱',
    `phonenumber`     varchar(11)  DEFAULT '' COMMENT '手机号码',
    `sex`             char(1)      DEFAULT '0' COMMENT '用户性别（0男 1女 2未知）',
    `avatar`          varchar(100) DEFAULT '' COMMENT '头像地址',
    `password`        varchar(100) DEFAULT '' COMMENT '密码',
    `status`          char(1)      DEFAULT '0' COMMENT '账号状态（0正常 1停用）',
    `del_flag`        char(1)      DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
    `login_ip`        varchar(128) DEFAULT '' COMMENT '最后登录IP',
    `login_date`      datetime     DEFAULT NULL COMMENT '最后登录时间',
    `pwd_update_date` datetime     DEFAULT NULL COMMENT '密码最后更新时间',
    `create_by`       varchar(64)  DEFAULT '' COMMENT '创建者',
    `create_time`     datetime     DEFAULT NULL COMMENT '创建时间',
    `update_by`       varchar(64)  DEFAULT '' COMMENT '更新者',
    `update_time`     datetime     DEFAULT NULL COMMENT '更新时间',
    `remark`          varchar(500) DEFAULT NULL COMMENT '备注',
    PRIMARY KEY (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='用户信息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_user`
--

LOCK
TABLES `sys_user` WRITE;
/*!40000 ALTER TABLE `sys_user` DISABLE KEYS */;
INSERT INTO `sys_user`
VALUES (1, 103, 'admin', '若依', '00', 'ry@163.com', '15888888888', '1', '',
        '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '127.0.0.1', '2025-12-03 21:02:16',
        '2025-11-30 14:50:30', 'admin', '2025-11-30 14:50:30', '', NULL, '管理员'),
       (2, 105, 'ry', '若依', '00', 'ry@qq.com', '15666666666', '1', '',
        '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '127.0.0.1', '2025-11-30 14:50:30',
        '2025-11-30 14:50:30', 'admin', '2025-11-30 14:50:30', '', NULL, '测试员');
/*!40000 ALTER TABLE `sys_user` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `sys_user_post`
--

DROP TABLE IF EXISTS `sys_user_post`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_user_post`
(
    `user_id` bigint NOT NULL COMMENT '用户ID',
    `post_id` bigint NOT NULL COMMENT '岗位ID',
    PRIMARY KEY (`user_id`, `post_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='用户与岗位关联表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_user_post`
--

LOCK
TABLES `sys_user_post` WRITE;
/*!40000 ALTER TABLE `sys_user_post` DISABLE KEYS */;
INSERT INTO `sys_user_post`
VALUES (1, 1),
       (2, 2);
/*!40000 ALTER TABLE `sys_user_post` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `sys_user_role`
--

DROP TABLE IF EXISTS `sys_user_role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_user_role`
(
    `user_id` bigint NOT NULL COMMENT '用户ID',
    `role_id` bigint NOT NULL COMMENT '角色ID',
    PRIMARY KEY (`user_id`, `role_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='用户和角色关联表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_user_role`
--

LOCK
TABLES `sys_user_role` WRITE;
/*!40000 ALTER TABLE `sys_user_role` DISABLE KEYS */;
INSERT INTO `sys_user_role`
VALUES (1, 1),
       (2, 2);
/*!40000 ALTER TABLE `sys_user_role` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `t_admin_division`
--

DROP TABLE IF EXISTS `t_admin_division`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_admin_division`
(
    `id`             int                                                           NOT NULL AUTO_INCREMENT COMMENT '主键ID',
    `division_code`  char(6) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci      NOT NULL COMMENT '行政区划代码（身份证前6位）',
    `province_code`  char(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci      NOT NULL COMMENT '省级代码',
    `city_code`      char(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci      NOT NULL COMMENT '地级市代码',
    `district_code`  char(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci      NOT NULL COMMENT '区县级代码',
    `province_name`  varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci  NOT NULL COMMENT '省份名称',
    `city_name`      varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci  NOT NULL COMMENT '地级市名称',
    `district_name`  varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci  NOT NULL COMMENT '区县名称',
    `full_name`      varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '完整名称',
    `admin_level`    tinyint                                                       NOT NULL COMMENT '行政级别：1-省级，2-地级，3-县级',
    `is_direct_city` tinyint(1) DEFAULT '0' COMMENT '是否直辖市辖区',
    `create_time`    timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time`    timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`) USING BTREE,
    UNIQUE KEY `uk_division_code` (`division_code`) USING BTREE,
    KEY              `idx_province` (`province_code`) USING BTREE,
    KEY              `idx_city` (`province_code`,`city_code`) USING BTREE,
    KEY              `idx_full_name` (`full_name`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='全国行政区划表（含身份证编码）';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_admin_division`
--

LOCK
TABLES `t_admin_division` WRITE;
/*!40000 ALTER TABLE `t_admin_division` DISABLE KEYS */;
INSERT INTO `t_admin_division`
VALUES (1, '110101', '11', '01', '01', '北京市', '北京市', '东城区', '北京市东城区', 3, 1, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (2, '110102', '11', '01', '02', '北京市', '北京市', '西城区', '北京市西城区', 3, 1, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (3, '110105', '11', '01', '05', '北京市', '北京市', '朝阳区', '北京市朝阳区', 3, 1, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (4, '110106', '11', '01', '06', '北京市', '北京市', '丰台区', '北京市丰台区', 3, 1, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (5, '110107', '11', '01', '07', '北京市', '北京市', '石景山区', '北京市石景山区', 3, 1, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (6, '110108', '11', '01', '08', '北京市', '北京市', '海淀区', '北京市海淀区', 3, 1, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (7, '110109', '11', '01', '09', '北京市', '北京市', '门头沟区', '北京市门头沟区', 3, 1, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (8, '110111', '11', '01', '11', '北京市', '北京市', '房山区', '北京市房山区', 3, 1, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (9, '110112', '11', '01', '12', '北京市', '北京市', '通州区', '北京市通州区', 3, 1, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (10, '110113', '11', '01', '13', '北京市', '北京市', '顺义区', '北京市顺义区', 3, 1, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (11, '110114', '11', '01', '14', '北京市', '北京市', '昌平区', '北京市昌平区', 3, 1, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (12, '110115', '11', '01', '15', '北京市', '北京市', '大兴区', '北京市大兴区', 3, 1, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (13, '110116', '11', '01', '16', '北京市', '北京市', '怀柔区', '北京市怀柔区', 3, 1, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (14, '110117', '11', '01', '17', '北京市', '北京市', '平谷区', '北京市平谷区', 3, 1, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (15, '110118', '11', '01', '18', '北京市', '北京市', '密云区', '北京市密云区', 3, 1, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (16, '110119', '11', '01', '19', '北京市', '北京市', '延庆区', '北京市延庆区', 3, 1, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (17, '310101', '31', '01', '01', '上海市', '上海市', '黄浦区', '上海市黄浦区', 3, 1, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (18, '310104', '31', '01', '04', '上海市', '上海市', '徐汇区', '上海市徐汇区', 3, 1, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (19, '310105', '31', '01', '05', '上海市', '上海市', '长宁区', '上海市长宁区', 3, 1, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (20, '310106', '31', '01', '06', '上海市', '上海市', '静安区', '上海市静安区', 3, 1, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (21, '310107', '31', '01', '07', '上海市', '上海市', '普陀区', '上海市普陀区', 3, 1, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (22, '310109', '31', '01', '09', '上海市', '上海市', '虹口区', '上海市虹口区', 3, 1, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (23, '310110', '31', '01', '10', '上海市', '上海市', '杨浦区', '上海市杨浦区', 3, 1, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (24, '310112', '31', '01', '12', '上海市', '上海市', '闵行区', '上海市闵行区', 3, 1, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (25, '310113', '31', '01', '13', '上海市', '上海市', '宝山区', '上海市宝山区', 3, 1, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (26, '310114', '31', '01', '14', '上海市', '上海市', '嘉定区', '上海市嘉定区', 3, 1, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (27, '310115', '31', '01', '15', '上海市', '上海市', '浦东新区', '上海市浦东新区', 3, 1, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (28, '310116', '31', '01', '16', '上海市', '上海市', '金山区', '上海市金山区', 3, 1, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (29, '310117', '31', '01', '17', '上海市', '上海市', '松江区', '上海市松江区', 3, 1, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (30, '310118', '31', '01', '18', '上海市', '上海市', '青浦区', '上海市青浦区', 3, 1, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (31, '310120', '31', '01', '20', '上海市', '上海市', '奉贤区', '上海市奉贤区', 3, 1, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (32, '310151', '31', '01', '51', '上海市', '上海市', '崇明区', '上海市崇明区', 3, 1, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (33, '440103', '44', '01', '03', '广东省', '广州市', '荔湾区', '广东省广州市荔湾区', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (34, '440104', '44', '01', '04', '广东省', '广州市', '越秀区', '广东省广州市越秀区', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (35, '440105', '44', '01', '05', '广东省', '广州市', '海珠区', '广东省广州市海珠区', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (36, '440106', '44', '01', '06', '广东省', '广州市', '天河区', '广东省广州市天河区', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (37, '440111', '44', '01', '11', '广东省', '广州市', '白云区', '广东省广州市白云区', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (38, '440112', '44', '01', '12', '广东省', '广州市', '黄埔区', '广东省广州市黄埔区', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (39, '440113', '44', '01', '13', '广东省', '广州市', '番禺区', '广东省广州市番禺区', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (40, '440114', '44', '01', '14', '广东省', '广州市', '花都区', '广东省广州市花都区', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (41, '440115', '44', '01', '15', '广东省', '广州市', '南沙区', '广东省广州市南沙区', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (42, '440117', '44', '01', '17', '广东省', '广州市', '从化区', '广东省广州市从化区', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (43, '440118', '44', '01', '18', '广东省', '广州市', '增城区', '广东省广州市增城区', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (44, '510104', '51', '01', '04', '四川省', '成都市', '锦江区', '四川省成都市锦江区', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (45, '510105', '51', '01', '05', '四川省', '成都市', '青羊区', '四川省成都市青羊区', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (46, '510106', '51', '01', '06', '四川省', '成都市', '金牛区', '四川省成都市金牛区', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (47, '510107', '51', '01', '07', '四川省', '成都市', '武侯区', '四川省成都市武侯区', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (48, '510108', '51', '01', '08', '四川省', '成都市', '成华区', '四川省成都市成华区', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (49, '510112', '51', '01', '12', '四川省', '成都市', '龙泉驿区', '四川省成都市龙泉驿区', 3, 0,
        '2025-09-19 11:04:40', '2025-09-19 11:04:40'),
       (50, '510113', '51', '01', '13', '四川省', '成都市', '青白江区', '四川省成都市青白江区', 3, 0,
        '2025-09-19 11:04:40', '2025-09-19 11:04:40'),
       (51, '510114', '51', '01', '14', '四川省', '成都市', '新都区', '四川省成都市新都区', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (52, '510115', '51', '01', '15', '四川省', '成都市', '温江区', '四川省成都市温江区', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (53, '510116', '51', '01', '16', '四川省', '成都市', '双流区', '四川省成都市双流区', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (54, '510117', '51', '01', '17', '四川省', '成都市', '郫都区', '四川省成都市郫都区', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (55, '510121', '51', '01', '21', '四川省', '成都市', '金堂县', '四川省成都市金堂县', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (56, '510129', '51', '01', '29', '四川省', '成都市', '大邑县', '四川省成都市大邑县', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (57, '510131', '51', '01', '31', '四川省', '成都市', '蒲江县', '四川省成都市蒲江县', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (58, '510132', '51', '01', '32', '四川省', '成都市', '新津县', '四川省成都市新津县', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (59, '510181', '51', '01', '81', '四川省', '成都市', '都江堰市', '四川省成都市都江堰市', 3, 0,
        '2025-09-19 11:04:40', '2025-09-19 11:04:40'),
       (60, '510182', '51', '01', '82', '四川省', '成都市', '彭州市', '四川省成都市彭州市', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (61, '510183', '51', '01', '83', '四川省', '成都市', '邛崃市', '四川省成都市邛崃市', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (62, '510184', '51', '01', '84', '四川省', '成都市', '崇州市', '四川省成都市崇州市', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (63, '510185', '51', '01', '85', '四川省', '成都市', '简阳市', '四川省成都市简阳市', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (64, '320102', '32', '01', '02', '江苏省', '南京市', '玄武区', '江苏省南京市玄武区', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (65, '320104', '32', '01', '04', '江苏省', '南京市', '秦淮区', '江苏省南京市秦淮区', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (66, '320105', '32', '01', '05', '江苏省', '南京市', '建邺区', '江苏省南京市建邺区', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (67, '320106', '32', '01', '06', '江苏省', '南京市', '鼓楼区', '江苏省南京市鼓楼区', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (68, '320111', '32', '01', '11', '江苏省', '南京市', '浦口区', '江苏省南京市浦口区', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (69, '320113', '32', '01', '13', '江苏省', '南京市', '栖霞区', '江苏省南京市栖霞区', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (70, '320114', '32', '01', '14', '江苏省', '南京市', '雨花台区', '江苏省南京市雨花台区', 3, 0,
        '2025-09-19 11:04:40', '2025-09-19 11:04:40'),
       (71, '320115', '32', '01', '15', '江苏省', '南京市', '江宁区', '江苏省南京市江宁区', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (72, '320116', '32', '01', '16', '江苏省', '南京市', '六合区', '江苏省南京市六合区', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (73, '320117', '32', '01', '17', '江苏省', '南京市', '溧水区', '江苏省南京市溧水区', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (74, '320118', '32', '01', '18', '江苏省', '南京市', '高淳区', '江苏省南京市高淳区', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (75, '330102', '33', '01', '02', '浙江省', '杭州市', '上城区', '浙江省杭州市上城区', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (76, '330103', '33', '01', '03', '浙江省', '杭州市', '下城区', '浙江省杭州市下城区', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (77, '330104', '33', '01', '04', '浙江省', '杭州市', '江干区', '浙江省杭州市江干区', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (78, '330105', '33', '01', '05', '浙江省', '杭州市', '拱墅区', '浙江省杭州市拱墅区', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (79, '330106', '33', '01', '06', '浙江省', '杭州市', '西湖区', '浙江省杭州市西湖区', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (80, '330108', '33', '01', '08', '浙江省', '杭州市', '滨江区', '浙江省杭州市滨江区', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (81, '330109', '33', '01', '09', '浙江省', '杭州市', '萧山区', '浙江省杭州市萧山区', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (82, '330110', '33', '01', '10', '浙江省', '杭州市', '余杭区', '浙江省杭州市余杭区', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (83, '330111', '33', '01', '11', '浙江省', '杭州市', '富阳区', '浙江省杭州市富阳区', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (84, '330112', '33', '01', '12', '浙江省', '杭州市', '临安区', '浙江省杭州市临安区', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (85, '330122', '33', '01', '22', '浙江省', '杭州市', '桐庐县', '浙江省杭州市桐庐县', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (86, '330127', '33', '01', '27', '浙江省', '杭州市', '淳安县', '浙江省杭州市淳安县', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (87, '330182', '33', '01', '82', '浙江省', '杭州市', '建德市', '浙江省杭州市建德市', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (88, '420102', '42', '01', '02', '湖北省', '武汉市', '江岸区', '湖北省武汉市江岸区', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (89, '420103', '42', '01', '03', '湖北省', '武汉市', '江汉区', '湖北省武汉市江汉区', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (90, '420104', '42', '01', '04', '湖北省', '武汉市', '硚口区', '湖北省武汉市硚口区', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (91, '420105', '42', '01', '05', '湖北省', '武汉市', '汉阳区', '湖北省武汉市汉阳区', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (92, '420106', '42', '01', '06', '湖北省', '武汉市', '武昌区', '湖北省武汉市武昌区', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (93, '420107', '42', '01', '07', '湖北省', '武汉市', '青山区', '湖北省武汉市青山区', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (94, '420111', '42', '01', '11', '湖北省', '武汉市', '洪山区', '湖北省武汉市洪山区', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (95, '420112', '42', '01', '12', '湖北省', '武汉市', '东西湖区', '湖北省武汉市东西湖区', 3, 0,
        '2025-09-19 11:04:40', '2025-09-19 11:04:40'),
       (96, '420113', '42', '01', '13', '湖北省', '武汉市', '汉南区', '湖北省武汉市汉南区', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (97, '420114', '42', '01', '14', '湖北省', '武汉市', '蔡甸区', '湖北省武汉市蔡甸区', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (98, '420115', '42', '01', '15', '湖北省', '武汉市', '江夏区', '湖北省武汉市江夏区', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (99, '420116', '42', '01', '16', '湖北省', '武汉市', '黄陂区', '湖北省武汉市黄陂区', 3, 0, '2025-09-19 11:04:40',
        '2025-09-19 11:04:40'),
       (100, '420117', '42', '01', '17', '湖北省', '武汉市', '新洲区', '湖北省武汉市新洲区', 3, 0,
        '2025-09-19 11:04:40', '2025-09-19 11:04:40');
/*!40000 ALTER TABLE `t_admin_division` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `t_elevation`
--

DROP TABLE IF EXISTS `t_elevation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_elevation`
(
    `id`                 int                                                          NOT NULL AUTO_INCREMENT,
    `province`           varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '省份',
    `city`               varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '市/自治州',
    `city_elevation`     int DEFAULT NULL COMMENT '市海拔高度',
    `district`           varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '区县',
    `district_elevation` int DEFAULT NULL COMMENT '区县海拔高度',
    PRIMARY KEY (`id`) USING BTREE,
    KEY                  `idx_province` (`province`) USING BTREE,
    KEY                  `idx_city` (`city`) USING BTREE,
    KEY                  `idx_district` (`district`) USING BTREE,
    KEY                  `idx_elevation` (`district_elevation`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=357 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='全国四省海拔高度数据表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_elevation`
--

LOCK
TABLES `t_elevation` WRITE;
/*!40000 ALTER TABLE `t_elevation` DISABLE KEYS */;
INSERT INTO `t_elevation`
VALUES (1, '贵州省', '六盘水市', 1800, '钟山区', 1800),
       (2, '贵州省', '六盘水市', 1800, '水城区', 1800),
       (3, '贵州省', '六盘水市', 1800, '盘州市', 1700),
       (4, '贵州省', '六盘水市', 1800, '六枝特区', 1300),
       (5, '贵州省', '毕节市', 1510, '威宁彝族回族苗族自治县', 2230),
       (6, '贵州省', '毕节市', 1510, '大方县', 1700),
       (7, '贵州省', '毕节市', 1510, '百里杜鹃管理区', 1600),
       (8, '贵州省', '毕节市', 1510, '七星关区', 1510),
       (9, '贵州省', '毕节市', 1510, '赫章县', 1500),
       (10, '贵州省', '毕节市', 1510, '纳雍县', 1470),
       (11, '贵州省', '毕节市', 1510, '织金县', 1310),
       (12, '贵州省', '毕节市', 1510, '黔西市', 1250),
       (13, '贵州省', '毕节市', 1510, '金沙县', 900),
       (14, '贵州省', '安顺市', 1400, '西秀区', 1400),
       (15, '贵州省', '安顺市', 1400, '平坝区', 1300),
       (16, '贵州省', '安顺市', 1400, '普定县', 1250),
       (17, '贵州省', '安顺市', 1400, '镇宁布衣族苗族自治县', 1250),
       (18, '贵州省', '安顺市', 1400, '紫云苗族布依族自治县', 1100),
       (19, '贵州省', '安顺市', 1400, '关岭布衣族苗族自治县', 1000),
       (20, '贵州省', '黔西南布依族苗族自治州', 1200, '晴隆县', 1550),
       (21, '贵州省', '黔西南布依族苗族自治州', 1200, '普安县', 1400),
       (22, '贵州省', '黔西南布依族苗族自治州', 1200, '安龙县', 1370),
       (23, '贵州省', '黔西南布依族苗族自治州', 1200, '兴仁市', 1300),
       (24, '贵州省', '黔西南布依族苗族自治州', 1200, '兴义市', 1200),
       (25, '贵州省', '黔西南布依族苗族自治州', 1200, '贞丰县', 1000),
       (26, '贵州省', '黔西南布依族苗族自治州', 1200, '望谟县', 550),
       (27, '贵州省', '黔西南布依族苗族自治州', 1200, '册亨县', 540),
       (28, '贵州省', '贵阳市', 1070, '开阳县', 1350),
       (29, '贵州省', '贵阳市', 1070, '白云区', 1250),
       (30, '贵州省', '贵阳市', 1070, '观山湖区', 1250),
       (31, '贵州省', '贵阳市', 1070, '清镇市', 1250),
       (32, '贵州省', '贵阳市', 1070, '修文县', 1250),
       (33, '贵州省', '贵阳市', 1070, '云岩区', 1100),
       (34, '贵州省', '贵阳市', 1070, '花溪区', 1100),
       (35, '贵州省', '贵阳市', 1070, '南明区', 1060),
       (36, '贵州省', '贵阳市', 1070, '乌当区', 1050),
       (37, '贵州省', '贵阳市', 1070, '息烽县', 1050),
       (38, '贵州省', '遵义市', 850, '习水县', 1100),
       (39, '贵州省', '遵义市', 850, '桐梓县', 970),
       (40, '贵州省', '遵义市', 850, '播州区', 900),
       (41, '贵州省', '遵义市', 850, '仁怀市', 880),
       (42, '贵州省', '遵义市', 850, '新蒲新区', 870),
       (43, '贵州省', '遵义市', 850, '汇川区', 860),
       (44, '贵州省', '遵义市', 850, '绥阳县', 860),
       (45, '贵州省', '遵义市', 850, '红花岗区', 850),
       (46, '贵州省', '遵义市', 850, '湄潭县', 760),
       (47, '贵州省', '遵义市', 850, '凤冈县', 720),
       (48, '贵州省', '遵义市', 850, '正安县', 680),
       (49, '贵州省', '遵义市', 850, '道真仡佬族苗族自治县', 680),
       (50, '贵州省', '遵义市', 850, '务川仡佬族苗族自治县', 660),
       (51, '贵州省', '遵义市', 850, '余庆县', 600),
       (52, '贵州省', '遵义市', 850, '赤水市', 240),
       (53, '贵州省', '黔南布依族苗族自治州', 800, '长顺县', 1140),
       (54, '贵州省', '黔南布依族苗族自治州', 800, '瓮安县', 1100),
       (55, '贵州省', '黔南布依族苗族自治州', 800, '龙里县', 1080),
       (56, '贵州省', '黔南布依族苗族自治州', 800, '独山县', 1010),
       (57, '贵州省', '黔南布依族苗族自治州', 800, '贵定县', 1000),
       (58, '贵州省', '黔南布依族苗族自治州', 800, '惠水县', 990),
       (59, '贵州省', '黔南布依族苗族自治州', 800, '福泉市', 920),
       (60, '贵州省', '黔南布依族苗族自治州', 800, '都匀市', 785),
       (61, '贵州省', '黔南布依族苗族自治州', 800, '平塘县', 710),
       (62, '贵州省', '黔南布依族苗族自治州', 800, '罗甸县', 440),
       (63, '贵州省', '黔南布依族苗族自治州', 800, '荔波县', 430),
       (64, '贵州省', '黔南布依族苗族自治州', 800, '三都水族自治县', 400),
       (65, '贵州省', '黔东南苗族侗族自治州', 700, '丹寨县', 960),
       (66, '贵州省', '黔东南苗族侗族自治州', 700, '麻江县', 930),
       (67, '贵州省', '黔东南苗族侗族自治州', 700, '黄平县', 900),
       (68, '贵州省', '黔东南苗族侗族自治州', 700, '雷山县', 840),
       (69, '贵州省', '黔东南苗族侗族自治州', 700, '凯里市', 700),
       (70, '贵州省', '黔东南苗族侗族自治州', 700, '台江县', 680),
       (71, '贵州省', '黔东南苗族侗族自治州', 700, '三穗县', 600),
       (72, '贵州省', '黔东南苗族侗族自治州', 700, '黎平县', 550),
       (73, '贵州省', '黔东南苗族侗族自治州', 700, '施秉县', 520),
       (74, '贵州省', '黔东南苗族侗族自治州', 700, '剑河县', 470),
       (75, '贵州省', '黔东南苗族侗族自治州', 700, '镇远县', 460),
       (76, '贵州省', '黔东南苗族侗族自治州', 700, '岑巩县', 400),
       (77, '贵州省', '黔东南苗族侗族自治州', 700, '天柱县', 400),
       (78, '贵州省', '黔东南苗族侗族自治州', 700, '锦屏县', 300),
       (79, '贵州省', '黔东南苗族侗族自治州', 700, '榕江县', 250),
       (80, '贵州省', '黔东南苗族侗族自治州', 700, '从江县', 200),
       (81, '贵州省', '铜仁市', 250, '万山区', 500),
       (82, '贵州省', '铜仁市', 250, '德江县', 500),
       (83, '贵州省', '铜仁市', 250, '石阡县', 460),
       (84, '贵州省', '铜仁市', 250, '印江土家族苗族自治县', 450),
       (85, '贵州省', '铜仁市', 250, '思南县', 420),
       (86, '贵州省', '铜仁市', 250, '江口县', 400),
       (87, '贵州省', '铜仁市', 250, '松桃苗族自治县', 400),
       (88, '贵州省', '铜仁市', 250, '玉屏侗族自治县', 350),
       (89, '贵州省', '铜仁市', 250, '沿河土家族自治县', 300),
       (90, '贵州省', '铜仁市', 250, '碧江区', 250),
       (91, '青海省', '果洛藏族自治州', 3730, '玛多县', 4272),
       (92, '青海省', '果洛藏族自治州', 3730, '甘德县', 4050),
       (93, '青海省', '果洛藏族自治州', 3730, '达日县', 3967),
       (94, '青海省', '果洛藏族自治州', 3730, '玛沁县', 3720),
       (95, '青海省', '果洛藏族自治州', 3730, '久治县', 3620),
       (96, '青海省', '果洛藏族自治州', 3730, '班玛县', 3530),
       (97, '青海省', '玉树藏族自治州', 3680, '治多县', 4300),
       (98, '青海省', '玉树藏族自治州', 3680, '杂多县', 4200),
       (99, '青海省', '玉树藏族自治州', 3680, '曲麻莱县', 4200),
       (100, '青海省', '玉树藏族自治州', 3680, '称多县', 3800),
       (101, '青海省', '玉树藏族自治州', 3680, '玉树市', 3700),
       (102, '青海省', '玉树藏族自治州', 3680, '囊谦县', 3650),
       (103, '青海省', '海北藏族自治州', 3080, '刚察县', 3300),
       (104, '青海省', '海北藏族自治州', 3080, '海晏县', 3010),
       (105, '青海省', '海北藏族自治州', 3080, '门源回族自治县', 2800),
       (106, '青海省', '海北藏族自治州', 3080, '祁连县', 2780),
       (107, '青海省', '海西蒙古族藏族自治州', 2980, '天峻县', 3400),
       (108, '青海省', '海西蒙古族藏族自治州', 2980, '都兰县', 3180),
       (109, '青海省', '海西蒙古族藏族自治州', 2980, '德令哈市', 2980),
       (110, '青海省', '海西蒙古族藏族自治州', 2980, '乌兰县', 2950),
       (111, '青海省', '海西蒙古族藏族自治州', 2980, '茫崖市', 2940),
       (112, '青海省', '海西蒙古族藏族自治州', 2980, '大柴旦行政委员会', 2900),
       (113, '青海省', '海西蒙古族藏族自治州', 2980, '格尔木市', 2800),
       (114, '青海省', '海南藏族自治州', 2835, '同德县', 3300),
       (115, '青海省', '海南藏族自治州', 2835, '兴海县', 3300),
       (116, '青海省', '海南藏族自治州', 2835, '贵南县', 3100),
       (117, '青海省', '海南藏族自治州', 2835, '共和县', 2800),
       (118, '青海省', '海南藏族自治州', 2835, '贵德县', 2200),
       (119, '青海省', '黄南藏族自治州', 2490, '泽库县', 3700),
       (120, '青海省', '黄南藏族自治州', 2490, '河南蒙古族自治县', 3500),
       (121, '青海省', '黄南藏族自治州', 2490, '同仁市', 2480),
       (122, '青海省', '黄南藏族自治州', 2490, '尖扎县', 1960),
       (123, '青海省', '西宁市', 2275, '城东区', 2250),
       (124, '青海省', '西宁市', 2275, '城中区', 2275),
       (125, '青海省', '西宁市', 2275, '城西区', 2290),
       (126, '青海省', '西宁市', 2275, '城北区', 2260),
       (127, '青海省', '西宁市', 2275, '湟中区', 2670),
       (128, '青海省', '西宁市', 2275, '湟源县', 2630),
       (129, '青海省', '西宁市', 2275, '大通回族土族自治县', 2450),
       (130, '青海省', '海东市', 1980, '互助土族自治县', 2500),
       (131, '青海省', '海东市', 1980, '平安区', 2100),
       (132, '青海省', '海东市', 1980, '乐都区', 1900),
       (133, '青海省', '海东市', 1980, '民和回族土族自治县', 1700),
       (134, '新疆省', '和田地区', 1400, '策勒县', 1450),
       (135, '新疆省', '和田地区', 1400, '于田县', 1420),
       (136, '新疆省', '和田地区', 1400, '民丰县', 1420),
       (137, '新疆省', '和田地区', 1400, '和田市', 1400),
       (138, '新疆省', '和田地区', 1400, '和田县', 1400),
       (139, '新疆省', '和田地区', 1400, '皮山县', 1370),
       (140, '新疆省', '和田地区', 1400, '洛浦县', 1350),
       (141, '新疆省', '和田地区', 1400, '墨玉县', 1320),
       (142, '新疆省', '喀什地区', 1300, '喀什库尔干塔吉克自治县', 3100),
       (143, '新疆省', '喀什地区', 1300, '叶城县', 1350),
       (144, '新疆省', '喀什地区', 1300, '喀什市', 1300),
       (145, '新疆省', '喀什地区', 1300, '疏附县', 1300),
       (146, '新疆省', '喀什地区', 1300, '英吉沙县', 1300),
       (147, '新疆省', '喀什地区', 1300, '疏勒县', 1250),
       (148, '新疆省', '喀什地区', 1300, '莎车县', 1230),
       (149, '新疆省', '喀什地区', 1300, '泽普县', 1200),
       (150, '新疆省', '喀什地区', 1300, '岳普湖县', 1200),
       (151, '新疆省', '喀什地区', 1300, '麦盖提县', 1180),
       (152, '新疆省', '喀什地区', 1300, '巴楚县', 1100),
       (153, '新疆省', '克孜勒苏柯尔克孜自治州', 1300, '乌恰县', 2100),
       (154, '新疆省', '克孜勒苏柯尔克孜自治州', 1300, '阿合奇县', 2000),
       (155, '新疆省', '克孜勒苏柯尔克孜自治州', 1300, '阿克陶县', 1320),
       (156, '新疆省', '克孜勒苏柯尔克孜自治州', 1300, '阿图什市', 1300),
       (157, '新疆省', '阿克苏地区', 1100, '乌什县', 1350),
       (158, '新疆省', '阿克苏地区', 1100, '拜城县', 1250),
       (159, '新疆省', '阿克苏地区', 1100, '温宿县', 1200),
       (160, '新疆省', '阿克苏地区', 1100, '柯坪县', 1150),
       (161, '新疆省', '阿克苏地区', 1100, '阿克苏市', 1100),
       (162, '新疆省', '阿克苏地区', 1100, '阿瓦提县', 1050),
       (163, '新疆省', '阿克苏地区', 1100, '新和县', 1010),
       (164, '新疆省', '阿克苏地区', 1100, '库车县', 1000),
       (165, '新疆省', '阿克苏地区', 1100, '沙雅县', 980),
       (166, '新疆省', '巴音郭楞蒙古自治州', 930, '且末县', 1250),
       (167, '新疆省', '巴音郭楞蒙古自治州', 930, '和静县', 1100),
       (168, '新疆省', '巴音郭楞蒙古自治州', 930, '和硕县', 1100),
       (169, '新疆省', '巴音郭楞蒙古自治州', 930, '焉者回族自治州', 1060),
       (170, '新疆省', '巴音郭楞蒙古自治州', 930, '博湖县', 1050),
       (171, '新疆省', '巴音郭楞蒙古自治州', 930, '轮台县', 980),
       (172, '新疆省', '巴音郭楞蒙古自治州', 930, '库尔勒市', 930),
       (173, '新疆省', '巴音郭楞蒙古自治州', 930, '尉犁县', 900),
       (174, '新疆省', '巴音郭楞蒙古自治州', 930, '若羌县', 890),
       (175, '新疆省', '乌鲁木齐市', 800, '乌鲁木齐县', 1600),
       (176, '新疆省', '乌鲁木齐市', 800, '达坂城区', 1100),
       (177, '新疆省', '乌鲁木齐市', 800, '水磨沟区', 850),
       (178, '新疆省', '乌鲁木齐市', 800, '天山区', 800),
       (179, '新疆省', '乌鲁木齐市', 800, '沙依巴克区', 800),
       (180, '新疆省', '乌鲁木齐市', 800, '新市区', 700),
       (181, '新疆省', '乌鲁木齐市', 800, '头屯河区', 600),
       (182, '新疆省', '乌鲁木齐市', 800, '米东区', 550),
       (183, '新疆省', '哈密市', 760, '伊吾县', 1700),
       (184, '新疆省', '哈密市', 760, '巴里坤哈萨克自治州', 1650),
       (185, '新疆省', '哈密市', 760, '伊州区', 760),
       (186, '新疆省', '阿勒泰地区', 735, '青河县', 1200),
       (187, '新疆省', '阿勒泰地区', 735, '吉木乃县', 1000),
       (188, '新疆省', '阿勒泰地区', 735, '阿勒泰市', 800),
       (189, '新疆省', '阿勒泰地区', 735, '富蕴县', 800),
       (190, '新疆省', '阿勒泰地区', 735, '布尔津县', 500),
       (191, '新疆省', '阿勒泰地区', 735, '哈巴河县', 500),
       (192, '新疆省', '阿勒泰地区', 735, '福海县', 500),
       (193, '新疆省', '昌吉回族自治州', 580, '木垒哈萨克自治县', 1250),
       (194, '新疆省', '昌吉回族自治州', 580, '阜康市', 800),
       (195, '新疆省', '昌吉回族自治州', 580, '奇台县', 800),
       (196, '新疆省', '昌吉回族自治州', 580, '吉木萨尔县', 700),
       (197, '新疆省', '昌吉回族自治州', 580, '昌吉市', 580),
       (198, '新疆省', '昌吉回族自治州', 580, '呼图壁县', 520),
       (199, '新疆省', '昌吉回族自治州', 580, '玛纳斯县', 460),
       (200, '新疆省', '塔城地区', 550, '和布克赛尔蒙古自治县', 1300),
       (201, '新疆省', '塔城地区', 550, '托里县', 1100),
       (202, '新疆省', '塔城地区', 550, '裕民县', 600),
       (203, '新疆省', '塔城地区', 550, '塔城市', 550),
       (204, '新疆省', '塔城地区', 550, '额敏县', 520),
       (205, '新疆省', '塔城地区', 550, '沙湾县', 460),
       (206, '新疆省', '博乐塔拉蒙古自治州', 530, '温泉县', 1300),
       (207, '新疆省', '博乐塔拉蒙古自治州', 530, '博乐市', 530),
       (208, '新疆省', '博乐塔拉蒙古自治州', 530, '精河县', 320),
       (209, '新疆省', '博乐塔拉蒙古自治州', 530, '阿拉山口市', 200),
       (210, '新疆省', '伊犁哈萨克自治州', 450, '昭苏县', 1850),
       (211, '新疆省', '伊犁哈萨克自治州', 450, '尼勒克县', 1100),
       (212, '新疆省', '伊犁哈萨克自治州', 450, '新源县', 930),
       (213, '新疆省', '伊犁哈萨克自治州', 450, '巩留县', 800),
       (214, '新疆省', '伊犁哈萨克自治州', 450, '霍尔果斯市', 750),
       (215, '新疆省', '伊犁哈萨克自治州', 450, '伊宁县', 750),
       (216, '新疆省', '伊犁哈萨克自治州', 450, '霍城县', 640),
       (217, '新疆省', '伊犁哈萨克自治州', 450, '伊宁市', 630),
       (218, '新疆省', '伊犁哈萨克自治州', 450, '察布查尔县', 600),
       (219, '新疆省', '伊犁哈萨克自治州', 450, '奎屯市', 450),
       (220, '新疆省', '伊犁哈萨克自治州', 450, '特克斯县', 120),
       (221, '新疆省', '克拉玛依市', 400, '独山子区', 700),
       (222, '新疆省', '克拉玛依市', 400, '克拉玛依区', 400),
       (223, '新疆省', '克拉玛依市', 400, '白碱滩区', 350),
       (224, '新疆省', '克拉玛依市', 400, '乌尔禾区', 300),
       (225, '新疆省', '吐鲁番市', 30, '鄯善县', 380),
       (226, '新疆省', '吐鲁番市', 30, '高昌区', 30),
       (227, '新疆省', '吐鲁番市', 30, '托克逊县', 10),
       (228, '云南省', '迪庆州', 3300, '德钦县', 3400),
       (229, '云南省', '迪庆州', 3300, '香格里拉市', 3300),
       (230, '云南省', '迪庆州', 3300, '维西傈僳族自治县', 2320),
       (231, '云南省', '丽江市', 2400, '古城区', 2400),
       (232, '云南省', '丽江市', 2400, '玉龙纳西族自治县', 2400),
       (233, '云南省', '丽江市', 2400, '宁蒗彝族自治县', 2240),
       (234, '云南省', '丽江市', 2400, '永胜县', 2140),
       (235, '云南省', '丽江市', 2400, '华坪县', 1240),
       (236, '云南省', '大理州', 1976, '剑川县', 2200),
       (237, '云南省', '大理州', 1976, '鹤庆县', 2200),
       (238, '云南省', '大理州', 1976, '洱源县', 2060),
       (239, '云南省', '大理州', 1976, '大理市', 1976),
       (240, '云南省', '大理州', 1976, '祥云县', 1960),
       (241, '云南省', '大理州', 1976, '巍山彝族自治州', 1720),
       (242, '云南省', '大理州', 1976, '弥渡县', 1670),
       (243, '云南省', '大理州', 1976, '云龙县', 1640),
       (244, '云南省', '大理州', 1976, '永平县', 1620),
       (245, '云南省', '大理州', 1976, '漾濞彝族自治县', 1600),
       (246, '云南省', '大理州', 1976, '宾川县', 1430),
       (247, '云南省', '大理州', 1976, '南涧彝族自治州', 1380),
       (248, '云南省', '昭通市', 1920, '鲁甸县', 1910),
       (249, '云南省', '昭通市', 1920, '昭阳区', 1890),
       (250, '云南省', '昭通市', 1920, '镇雄县', 1680),
       (251, '云南省', '昭通市', 1920, '威信县', 1170),
       (252, '云南省', '昭通市', 1920, '大关县', 1160),
       (253, '云南省', '昭通市', 1920, '彝良县', 880),
       (254, '云南省', '昭通市', 1920, '巧家县', 840),
       (255, '云南省', '昭通市', 1920, '永善县', 820),
       (256, '云南省', '昭通市', 1920, '延津县', 460),
       (257, '云南省', '昭通市', 1920, '绥江县', 410),
       (258, '云南省', '昭通市', 1920, '水富市', 280),
       (259, '云南省', '昆明市', 1890, '嵩明县', 1920),
       (260, '云南省', '昆明市', 1890, '盘龙区', 1900),
       (261, '云南省', '昆明市', 1890, '呈贡区', 1900),
       (262, '云南省', '昆明市', 1890, '五华区', 1890),
       (263, '云南省', '昆明市', 1890, '官渡区', 1890),
       (264, '云南省', '昆明市', 1890, '西山区', 1890),
       (265, '云南省', '昆明市', 1890, '晋宁区', 1890),
       (266, '云南省', '昆明市', 1890, '寻甸回族彝族自治县', 1870),
       (267, '云南省', '昆明市', 1890, '安宁市', 1800),
       (268, '云南省', '昆明市', 1890, '富民县', 1680),
       (269, '云南省', '昆明市', 1890, '石林彝族自治县', 1680),
       (270, '云南省', '昆明市', 1890, '禄劝彝族苗族自治县', 1670),
       (271, '云南省', '昆明市', 1890, '宜良县', 1530),
       (272, '云南省', '昆明市', 1890, '东川区', 1250),
       (273, '云南省', '曲靖市', 1870, '会泽县', 2120),
       (274, '云南省', '曲靖市', 1870, '马龙区', 2030),
       (275, '云南省', '曲靖市', 1870, '宣威市', 1980),
       (276, '云南省', '曲靖市', 1870, '沾益区', 1900),
       (277, '云南省', '曲靖市', 1870, '麒麟区', 1870),
       (278, '云南省', '曲靖市', 1870, '富源县', 1850),
       (279, '云南省', '曲靖市', 1870, '师宗县', 1850),
       (280, '云南省', '曲靖市', 1870, '陆良县', 1840),
       (281, '云南省', '曲靖市', 1870, '罗平县', 1480),
       (282, '云南省', '楚雄州', 1770, '双柏县', 1960),
       (283, '云南省', '楚雄州', 1770, '姚安县', 1870),
       (284, '云南省', '楚雄州', 1770, '南华县', 1850),
       (285, '云南省', '楚雄州', 1770, '大姚县', 1850),
       (286, '云南省', '楚雄州', 1770, '楚雄市', 1770),
       (287, '云南省', '楚雄州', 1770, '牟定县', 1770),
       (288, '云南省', '楚雄州', 1770, '武定县', 1740),
       (289, '云南省', '楚雄州', 1770, '禄丰县', 1560),
       (290, '云南省', '楚雄州', 1770, '永仁县', 1530),
       (291, '云南省', '楚雄州', 1770, '元谋县', 1120),
       (292, '云南省', '保山市', 1650, '昌宁县', 1660),
       (293, '云南省', '保山市', 1650, '隆阳区', 1650),
       (294, '云南省', '保山市', 1650, '腾冲市', 1650),
       (295, '云南省', '保山市', 1650, '龙陵县', 1520),
       (296, '云南省', '保山市', 1650, '施甸县', 1470),
       (297, '云南省', '玉溪市', 1630, '通海县', 1800),
       (298, '云南省', '玉溪市', 1630, '澄江市', 1750),
       (299, '云南省', '玉溪市', 1630, '江川区', 1730),
       (300, '云南省', '玉溪市', 1630, '红塔区', 1630),
       (301, '云南省', '玉溪市', 1630, '华宁县', 1610),
       (302, '云南省', '玉溪市', 1630, '易门县', 1580),
       (303, '云南省', '玉溪市', 1630, '峨山彝族自治州', 1530),
       (304, '云南省', '玉溪市', 1630, '新平彝族傣族自治县', 1480),
       (305, '云南省', '玉溪市', 1630, '元江哈尼族彝族自治县', 380),
       (306, '云南省', '临沧市', 1450, '永德县', 1600),
       (307, '云南省', '临沧市', 1450, '凤庆县', 1570),
       (308, '云南省', '临沧市', 1450, '临翔区', 1450),
       (309, '云南省', '临沧市', 1450, '沧源县（沧源佤族自治县）', 1280),
       (310, '云南省', '临沧市', 1450, '云县', 1100),
       (311, '云南省', '临沧市', 1450, '耿马县（耿马傣族佤族自治县）', 1100),
       (312, '云南省', '临沧市', 1450, '双江县（双江拉祜族佤族布朗族傣族自治县）', 1050),
       (313, '云南省', '临沧市', 1450, '镇康县', 1000),
       (314, '云南省', '普洱市', 1300, '西盟佤族自治县', 1900),
       (315, '云南省', '普洱市', 1300, '宁洱哈尼族彝族自治县', 1320),
       (316, '云南省', '普洱市', 1300, '思茅区', 1302),
       (317, '云南省', '普洱市', 1300, '墨江哈尼族自治县', 1300),
       (318, '云南省', '普洱市', 1300, '镇沅彝族哈尼族拉祜族自治县', 1240),
       (319, '云南省', '普洱市', 1300, '景东彝族自治县', 1160),
       (320, '云南省', '普洱市', 1300, '江城哈尼族彝族自治县', 1120),
       (321, '云南省', '普洱市', 1300, '澜沧拉祜族自治县', 1054),
       (322, '云南省', '普洱市', 1300, '孟连傣族拉祜族佤族自治县', 950),
       (323, '云南省', '普洱市', 1300, '景谷傣族彝族自治县', 913),
       (324, '云南省', '红河州', 1300, '泸西县', 1700),
       (325, '云南省', '红河州', 1300, '个旧市', 1680),
       (326, '云南省', '红河州', 1300, '绿春县', 1640),
       (327, '云南省', '红河州', 1300, '弥勒市', 1430),
       (328, '云南省', '红河州', 1300, '石屏县', 1420),
       (329, '云南省', '红河州', 1300, '屏边苗族自治县', 1400),
       (330, '云南省', '红河州', 1300, '建水县', 1310),
       (331, '云南省', '红河州', 1300, '蒙自市', 1300),
       (332, '云南省', '红河州', 1300, '金平苗族瑶族傣族自治县', 1260),
       (333, '云南省', '红河州', 1300, '开远市', 1050),
       (334, '云南省', '红河州', 1300, '红河县', 920),
       (335, '云南省', '红河州', 1300, '元阳县', 240),
       (336, '云南省', '红河州', 1300, '河口瑶族自治县', 76),
       (337, '云南省', '文山州', 1250, '砚山县', 1550),
       (338, '云南省', '文山州', 1250, '西畴县', 1480),
       (339, '云南省', '文山州', 1250, '丘北县', 1450),
       (340, '云南省', '文山州', 1250, '马关县', 1330),
       (341, '云南省', '文山州', 1250, '文山市', 1250),
       (342, '云南省', '文山州', 1250, '广南县', 1250),
       (343, '云南省', '文山州', 1250, '麻栗坡县', 1080),
       (344, '云南省', '文山州', 1250, '富宁县', 685),
       (345, '云南省', '德宏州', 900, '梁河县', 1040),
       (346, '云南省', '德宏州', 900, '陇川县', 960),
       (347, '云南省', '德宏州', 900, '芒市', 900),
       (348, '云南省', '德宏州', 900, '盈江县', 820),
       (349, '云南省', '德宏州', 900, '瑞丽市', 780),
       (350, '云南省', '怒江州', 800, '兰坪白族普米族自治县', 2400),
       (351, '云南省', '怒江州', 800, '贡山独龙族怒族自治县', 1600),
       (352, '云南省', '怒江州', 800, '福贡县', 1100),
       (353, '云南省', '怒江州', 800, '泸水市', 800),
       (354, '云南省', '西双版纳州', 500, '勐海县', 1176),
       (355, '云南省', '西双版纳州', 500, '勐腊县', 640),
       (356, '云南省', '西双版纳州', 500, '景洪市', 500);
/*!40000 ALTER TABLE `t_elevation` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `t_expert`
--

DROP TABLE IF EXISTS `t_expert`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_expert`
(
    `id`           bigint       NOT NULL AUTO_INCREMENT,
    `name`         varchar(50)  NOT NULL COMMENT '姓名',
    `gender`       enum('M','F','O') NOT NULL COMMENT '性别（M男 F女 O其他）',
    `id_card`      varchar(18)  NOT NULL COMMENT '身份证号',
    `phone`        varchar(20)  NOT NULL COMMENT '手机号',
    `title`        varchar(50)  NOT NULL COMMENT '职称/职务',
    `organization` varchar(100) NOT NULL COMMENT '所属机构',
    `specialty`    varchar(100) NOT NULL COMMENT '专业领域',
    `work_years`   tinyint unsigned DEFAULT NULL COMMENT '从业年限（年）',
    `create_time`  datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='专家基本信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_expert`
--

LOCK
TABLES `t_expert` WRITE;
/*!40000 ALTER TABLE `t_expert` DISABLE KEYS */;
/*!40000 ALTER TABLE `t_expert` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `t_expert_guidance`
--

DROP TABLE IF EXISTS `t_expert_guidance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_expert_guidance`
(
    `id`            bigint NOT NULL AUTO_INCREMENT COMMENT '指导记录ID（BIGINT）',
    `user_id`       int    NOT NULL COMMENT '被指导用户ID（来自t_survey_user）',
    `mode_id`       int    NOT NULL COMMENT '所属干预模式ID',
    `guidance_text` text   NOT NULL COMMENT '专家指导文字内容',
    `created_at`    datetime DEFAULT CURRENT_TIMESTAMP COMMENT '指导时间',
    PRIMARY KEY (`id`),
    KEY             `fk_eg_user` (`user_id`),
    KEY             `fk_eg_mode` (`mode_id`),
    CONSTRAINT `fk_eg_mode` FOREIGN KEY (`mode_id`) REFERENCES `t_intervention_mode` (`id`) ON DELETE CASCADE,
    CONSTRAINT `fk_eg_user` FOREIGN KEY (`user_id`) REFERENCES `t_survey_user` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='专家指导记录表（BIGINT保留）';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_expert_guidance`
--

LOCK
TABLES `t_expert_guidance` WRITE;
/*!40000 ALTER TABLE `t_expert_guidance` DISABLE KEYS */;
/*!40000 ALTER TABLE `t_expert_guidance` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `t_family_relation`
--

DROP TABLE IF EXISTS `t_family_relation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_family_relation`
(
    `id`             int         NOT NULL AUTO_INCREMENT COMMENT '关系记录主键',
    `survey_user_id` int         NOT NULL COMMENT '被调查用户ID',
    `family_user_id` int         NOT NULL COMMENT '家属用户ID（来自t_simple_user）',
    `relationship`   varchar(50) NOT NULL COMMENT '关系描述（如：母子、夫妻等）',
    `is_cohabiting`  enum('Y','N') DEFAULT 'N' COMMENT '是否与被调查人同住（Y是 N否）',
    `remark`         text COMMENT '备注（可选，自由文本）',
    `created_at`     datetime DEFAULT CURRENT_TIMESTAMP COMMENT '关系建立时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_survey_family` (`survey_user_id`,`family_user_id`),
    KEY              `fk_fr_family` (`family_user_id`),
    CONSTRAINT `fk_fr_family` FOREIGN KEY (`family_user_id`) REFERENCES `t_simple_user` (`id`) ON DELETE CASCADE,
    CONSTRAINT `fk_fr_survey` FOREIGN KEY (`survey_user_id`) REFERENCES `t_survey_user` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='家属与被调查用户关系表（含同住+备注）';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_family_relation`
--

LOCK
TABLES `t_family_relation` WRITE;
/*!40000 ALTER TABLE `t_family_relation` DISABLE KEYS */;
/*!40000 ALTER TABLE `t_family_relation` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `t_guidance_material`
--

DROP TABLE IF EXISTS `t_guidance_material`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_guidance_material`
(
    `id`          int          NOT NULL AUTO_INCREMENT COMMENT '资料ID',
    `strategy_id` int          NOT NULL COMMENT '所属策略ID',
    `title`       varchar(200) NOT NULL COMMENT '资料标题',
    `file_url`    varchar(500) DEFAULT NULL COMMENT '文件URL（可选）',
    `created_at`  datetime     DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (`id`),
    KEY           `fk_gm_s` (`strategy_id`),
    CONSTRAINT `fk_gm_s` FOREIGN KEY (`strategy_id`) REFERENCES `t_intervention_strategy` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='指导资料表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_guidance_material`
--

LOCK
TABLES `t_guidance_material` WRITE;
/*!40000 ALTER TABLE `t_guidance_material` DISABLE KEYS */;
/*!40000 ALTER TABLE `t_guidance_material` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `t_intervention_mode`
--

DROP TABLE IF EXISTS `t_intervention_mode`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_intervention_mode`
(
    `id`          int          NOT NULL AUTO_INCREMENT COMMENT '模式ID',
    `strategy_id` int          NOT NULL COMMENT '所属策略ID',
    `mode_name`   varchar(200) NOT NULL COMMENT '模式名称',
    `description` text COMMENT '模式描述/说明',
    `created_at`  datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (`id`),
    KEY           `fk_im_s` (`strategy_id`),
    CONSTRAINT `fk_im_s` FOREIGN KEY (`strategy_id`) REFERENCES `t_intervention_strategy` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='干预模式表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_intervention_mode`
--

LOCK
TABLES `t_intervention_mode` WRITE;
/*!40000 ALTER TABLE `t_intervention_mode` DISABLE KEYS */;
/*!40000 ALTER TABLE `t_intervention_mode` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `t_intervention_strategy`
--

DROP TABLE IF EXISTS `t_intervention_strategy`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_intervention_strategy`
(
    `id`          int           NOT NULL AUTO_INCREMENT COMMENT '策略ID',
    `name`        varchar(200)  NOT NULL COMMENT '策略名称',
    `description` text COMMENT '策略描述/说明',
    `min_score`   decimal(6, 2) NOT NULL COMMENT '最小得分阈值',
    `max_score`   decimal(6, 2) NOT NULL COMMENT '最大得分阈值',
    `created_at`  datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='干预策略表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_intervention_strategy`
--

LOCK
TABLES `t_intervention_strategy` WRITE;
/*!40000 ALTER TABLE `t_intervention_strategy` DISABLE KEYS */;
/*!40000 ALTER TABLE `t_intervention_strategy` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `t_option_score`
--

DROP TABLE IF EXISTS `t_option_score`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_option_score`
(
    `id`          int          NOT NULL AUTO_INCREMENT COMMENT '映射记录ID',
    `question_id` int          NOT NULL COMMENT '所属题目ID',
    `opt_key`     varchar(200) NOT NULL COMMENT '选项文本（或填空值）',
    `score`       int DEFAULT NULL COMMENT '选项得分（可为空）',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_qs_opt` (`question_id`,`opt_key`),
    CONSTRAINT `fk_os_q` FOREIGN KEY (`question_id`) REFERENCES `t_question` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=171 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='量表选项得分映射表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_option_score`
--

LOCK
TABLES `t_option_score` WRITE;
/*!40000 ALTER TABLE `t_option_score` DISABLE KEYS */;
INSERT INTO `t_option_score`
VALUES (85, 1, '独立完成（无辅助工具或帮助）', 10),
       (86, 1, '需部分帮助（如切食物、摆盘）', 5),
       (87, 1, '完全依赖他人', 0),
       (88, 2, '独立完成（包括进出浴缸、擦洗身体）', 5),
       (89, 2, '需他人帮助', 0),
       (90, 3, '独立完成洗脸、刷牙、梳头等', 5),
       (91, 3, '需他人帮助', 0),
       (92, 4, '独立完成（包括系扣子、拉拉链）', 10),
       (93, 4, '需部分帮助（穿鞋袜）', 5),
       (94, 4, '完全依赖他人', 0),
       (95, 5, '完全自主控制，无失禁', 10),
       (96, 5, '偶有失禁（每周<1次）', 5),
       (97, 5, '完全失禁或需他人处理', 0),
       (98, 6, '完全自主控制，无失禁', 10),
       (99, 6, '偶有失禁（每周<1次）', 5),
       (100, 6, '完全失禁或需他人处理', 0),
       (101, 7, '独立完成（包括擦拭、穿脱衣裤、使用便盆）', 10),
       (102, 7, '需部分帮助', 5),
       (103, 7, '完全依赖他人', 0),
       (104, 8, '独立完成（包括使用轮椅或助行器）', 15),
       (105, 8, '需部分帮助（如摔扶或口头指导）', 10),
       (106, 8, '需两人帮助或使用机械辅助', 5),
       (107, 8, '完全无法移动', 0),
       (108, 9, '独立完成（可使用助行器）', 15),
       (109, 9, '需部分帮助（如擦扶）', 10),
       (110, 9, '仅能轮椅移动', 5),
       (111, 9, '完全无法行走', 0),
       (112, 10, '独立完成(可使用扶手或辅助工具)', 10),
       (113, 10, '需部分帮助（如扶或口头指导）', 5),
       (114, 10, '无法完成', 0),
       (115, 11, '否', 1),
       (116, 11, '是', 0),
       (117, 12, '是', 1),
       (118, 12, '否', 0),
       (119, 13, '是', 1),
       (120, 13, '否', 0),
       (121, 14, '是', 1),
       (122, 14, '否', 0),
       (123, 15, '否', 1),
       (124, 15, '是', 0),
       (125, 16, '是', 1),
       (126, 16, '否', 0),
       (127, 17, '否', 1),
       (128, 17, '是', 0),
       (129, 18, '是', 1),
       (130, 18, '否', 0),
       (131, 19, '否', 1),
       (132, 19, '是', 0),
       (133, 20, '是', 1),
       (134, 20, '否', 0),
       (135, 21, '是', 1),
       (136, 21, '否', 0),
       (137, 22, '是', 1),
       (138, 22, '否', 0),
       (139, 23, '是', 1),
       (140, 23, '否', 0),
       (141, 24, '是', 1),
       (142, 24, '否', 0),
       (143, 25, '否', 1),
       (144, 25, '是', 0),
       (145, 26, '文本回答', NULL),
       (146, 27, '文本回答', NULL),
       (147, 28, '文本回答', NULL),
       (148, 29, '文本回答', NULL),
       (149, 30, '文本回答', NULL),
       (150, 31, '文本回答', NULL),
       (151, 32, '文本回答', NULL),
       (152, 33, '文本回答', NULL),
       (153, 34, '文本回答', NULL),
       (154, 35, '文本回答', NULL),
       (155, 36, '文本回答', NULL),
       (156, 37, '文本回答', NULL),
       (157, 38, '文本回答', NULL),
       (158, 39, '文本回答', NULL),
       (159, 40, '文本回答', NULL),
       (160, 41, '文本回答', NULL),
       (161, 42, '文本回答', NULL),
       (162, 43, '文本回答', NULL),
       (163, 44, '文本回答', NULL),
       (164, 45, '文本回答', NULL),
       (165, 46, '文本回答', NULL),
       (166, 47, '文本回答', NULL),
       (167, 48, '文本回答', NULL),
       (168, 49, '文本回答', NULL);
/*!40000 ALTER TABLE `t_option_score` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `t_prescription_category`
--

DROP TABLE IF EXISTS `t_prescription_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_prescription_category`
(
    `id`          int          NOT NULL AUTO_INCREMENT COMMENT '处方类别ID',
    `name`        varchar(100) NOT NULL COMMENT '处方类别名称',
    `description` text COMMENT '处方描述/说明',
    `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='处方类别表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_prescription_category`
--

LOCK
TABLES `t_prescription_category` WRITE;
/*!40000 ALTER TABLE `t_prescription_category` DISABLE KEYS */;
INSERT INTO `t_prescription_category`
VALUES (1, '高原地区老年人的运动处方', '适用于高原地区老年人的综合运动指导方案', '2025-11-23 11:58:22'),
       (2, '高原地区高血压患者的运动处方', '适用于高原高血压患者的运动干预方案', '2025-11-23 11:58:22'),
       (3, '高原地区冠心病患者的运动处方', '适用于高原冠心病患者的低强度运动方案', '2025-11-23 11:58:22'),
       (4, '高原糖尿病患者的运动处方', '适用于高原糖尿病患者的有氧与抗阻结合方案', '2025-11-23 11:58:22'),
       (5, '高原慢性阻塞性肺部疾病患者的运动处方', '适用于高原慢性阻塞性肺部疾病患者的呼吸与肌力训练方案',
        '2025-11-23 11:58:22'),
       (6, '高原骨质疏松症患者的运动处方', '适用于骨质疏松患者的负重与柔韧训练', '2025-11-23 11:58:22'),
       (7, '高原平衡能力训练的运动处方', '提升高原居民平衡能力的专项训练方案', '2025-11-23 11:58:22'),
       (8, '高原肥胖者的运动处方', '针对高原肥胖人群的减脂运动方案', '2025-11-23 11:58:22'),
       (9, '高原癌症患者的运动处方', '适用于高原癌症康复期患者的温和运动方案', '2025-11-23 11:58:22');
/*!40000 ALTER TABLE `t_prescription_category` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `t_prescription_item`
--

DROP TABLE IF EXISTS `t_prescription_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_prescription_item`
(
    `id`               int          NOT NULL AUTO_INCREMENT,
    `category_id`      int          NOT NULL COMMENT '所属处方类别ID',
    `exercise_type`    varchar(50)  NOT NULL COMMENT '运动类型',
    `content_key`      varchar(100) NOT NULL COMMENT '内容项标识（如“运动频率”）',
    `load_arrangement` text         NOT NULL COMMENT '负荷安排',
    `create_time`      datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_cat_type_key` (`category_id`,`exercise_type`,`content_key`),
    CONSTRAINT `t_prescription_item_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `t_prescription_category` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=89 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='处方内容表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_prescription_item`
--

LOCK
TABLES `t_prescription_item` WRITE;
/*!40000 ALTER TABLE `t_prescription_item` DISABLE KEYS */;
INSERT INTO `t_prescription_item`
VALUES (1, 1, '有氧运动', '运动频率',
        '中等强度运动每周 5天，较大强度运动每周 3天，或者中等强度和较大强度结合运动每周3-5天', '2025-11-23 11:58:22'),
       (2, 1, '有氧运动', '运动强度',
        '中小强度(最大运动心率的30%~70%)，或者主观运动疲劳感觉RPE量表在12~14左右(自我感觉稍有点累)比较适宜',
        '2025-11-23 11:58:22'),
       (3, 1, '有氧运动', '运动时间', '每次20-30分钟；中等强度运动每天≧30~60分钟', '2025-11-23 11:58:22'),
       (4, 1, '有氧运动', '运动方式', '步行、太极拳、水上项目等', '2025-11-23 11:58:22'),
       (5, 1, '力量训练', '运动频率', '每周≥2天', '2025-11-23 11:58:22'),
       (6, 1, '力量训练', '运动强度', '低强度（40%~50%的最大重复次数），中等强度（60%~70%的最大重复次数）',
        '2025-11-23 11:58:22'),
       (7, 1, '力量训练', '运动时间', '每天≧30~60分钟', '2025-11-23 11:58:22'),
       (8, 1, '力量训练', '运动方式', '渐进式负重运动项目或爬楼梯等大肌群参与的力量训炼', '2025-11-23 11:58:22'),
       (9, 1, '柔韧性训练', '运动频率', '每周≧2天', '2025-11-23 11:58:22'),
       (10, 1, '柔韧性训练', '运动强度', '拉伸至感觉到拉紧或轻微不适', '2025-11-23 11:58:22'),
       (11, 1, '柔韧性训练', '运动时间', '每次拉伸保持30~60秒', '2025-11-23 11:58:22'),
       (12, 1, '柔韧性训练', '运动方式', '采用静力性拉伸身体的各大肌群，参与提高身体柔韧性运动项目',
        '2025-11-23 11:58:22'),
       (13, 2, '有氧运动', '运动频率', '每周≥5~7天', '2025-11-23 11:58:22'),
       (14, 2, '有氧运动', '运动强度', '中小强度（最大运动心率的30%—70%)', '2025-11-23 11:58:22'),
       (15, 2, '有氧运动', '运动时间', '每次30-60分钟', '2025-11-23 11:58:22'),
       (16, 2, '有氧运动', '运动方式', '常见的有快走、慢跑，爬楼梯以及骑自行车等项目', '2025-11-23 11:58:22'),
       (17, 2, '力量训练', '运动频率', '每周2-3天', '2025-11-23 11:58:22'),
       (18, 2, '力量训练', '运动强度', '中等强度（60%~70%的最大重复次数）', '2025-11-23 11:58:22'),
       (19, 2, '力量训练', '运动时间', '每次≥30~60分钟', '2025-11-23 11:58:22'),
       (20, 2, '力量训练', '运动方式', '大肌群参与的力量训练，如哑铃推举、坐姿/站姿划船、扶案蹲起、行进式箭步蹲等',
        '2025-11-23 11:58:22'),
       (21, 3, '有氧运动', '运动频率', '每周3-5天', '2025-11-23 11:58:22'),
       (22, 3, '有氧运动', '运动强度', '小负荷强度为主，运动心率100~110次/分钟', '2025-11-23 11:58:22'),
       (23, 3, '有氧运动', '运动时间', '每次30-60分钟', '2025-11-23 11:58:22'),
       (24, 3, '有氧运动', '运动方式', '有氧运动，如步行（快慢走）、慢跑、骑车、爬山、舞蹈等', '2025-11-23 11:58:22'),
       (25, 3, '力量训练', '运动频率', '每周3次', '2025-11-23 11:58:22'),
       (26, 3, '力量训练', '运动强度', '小负荷强度（40%-50%)', '2025-11-23 11:58:22'),
       (27, 3, '力量训练', '运动时间', '每次≥30-60分钟', '2025-11-23 11:58:22'),
       (28, 3, '力量训练', '运动方式', '大肌群的力量运动，比如哑铃推举、墙壁俯卧撑等', '2025-11-23 11:58:22'),
       (29, 4, '有氧运动', '运动频率', '每周3~5天', '2025-11-23 11:58:22'),
       (30, 4, '有氧运动', '运动强度', '中等强度负荷（50%-80%）', '2025-11-23 11:58:22'),
       (31, 4, '有氧运动', '运动时间', '每周持续运动时间累计达到150分钟以上', '2025-11-23 11:58:22'),
       (32, 4, '有氧运动', '运动方式', '大肌肉群、有节奏、持续性的有氧运动，包括散步、太极拳等', '2025-11-23 11:58:22'),
       (33, 4, '力量训练', '运动频率', '每周2~3次', '2025-11-23 11:58:22'),
       (34, 4, '力量训练', '运动强度', '小负荷强度（最大力量40%~50%)', '2025-11-23 11:58:22'),
       (35, 4, '力量训练', '运动时间', '每次15~20分钟', '2025-11-23 11:58:22'),
       (36, 4, '力量训练', '运动方式', '全身性的大肌肉群抗阻训练，如练习哑铃、哑铃划船等', '2025-11-23 11:58:22'),
       (37, 5, '有氧运动', '运动频率', '每周2~5天', '2025-11-23 11:58:22'),
       (38, 5, '有氧运动', '运动强度', '30%~40%低强度与60%~80%的中等强度相结合', '2025-11-23 11:58:22'),
       (39, 5, '有氧运动', '运动时间', '每次20-30分钟', '2025-11-23 11:58:22'),
       (40, 5, '有氧运动', '运动方式', '有氧运动，包括跑步、骑自行车、登楼/登山以及游泳等', '2025-11-23 11:58:22'),
       (41, 5, '力量训练', '运动频率', '每周≥2天', '2025-11-23 11:58:22'),
       (42, 5, '力量训练', '运动强度', '采用50%-80%的最大力量训练', '2025-11-23 11:58:22'),
       (43, 5, '力量训练', '运动时间', '每次≥15-30分钟', '2025-11-23 11:58:22'),
       (44, 5, '力量训练', '运动方式', '抗阻性器械训练，多采用上肢、下肢肌肉以及呼吸肌联合训练', '2025-11-23 11:58:22'),
       (45, 6, '有氧运动', '运动频率', '每周3~5天', '2025-11-23 11:58:22'),
       (46, 6, '有氧运动', '运动强度', '最大心率的65%~85%，心率维持在110--140次/分左右', '2025-11-23 11:58:22'),
       (47, 6, '有氧运动', '运动时间', '每次15~30分钟', '2025-11-23 11:58:22'),
       (48, 6, '有氧运动', '运动方式', '有氧运动，包括步行、慢跑、太极拳等养生操', '2025-11-23 11:58:22'),
       (49, 6, '力量训练', '运动频率', '每周≥2天', '2025-11-23 11:58:22'),
       (50, 6, '力量训练', '运动强度', '低强度（40%~50%的重复次数)', '2025-11-23 11:58:22'),
       (51, 6, '力量训练', '运动时间', '每次≥15-30分钟', '2025-11-23 11:58:22'),
       (52, 6, '力量训练', '运动方式', '自重力量练习或者哑铃、弹力绳等抗阻力训练', '2025-11-23 11:58:22'),
       (53, 6, '柔韧性训练', '运动频率', '每周≧5天', '2025-11-23 11:58:22'),
       (54, 6, '柔韧性训练', '运动强度', '拉伸至感觉到拉紧或轻微不适', '2025-11-23 11:58:22'),
       (55, 6, '柔韧性训练', '运动时间', '每个动作每次拉伸保持30~60秒', '2025-11-23 11:58:22'),
       (56, 6, '柔韧性训练', '运动方式', '参与提高身体柔韧性的全身性伸展运动', '2025-11-23 11:58:22'),
       (57, 7, '平衡能力训练', '运动频率', '每天一次', '2025-11-23 11:58:22'),
       (58, 7, '平衡能力训练', '运动强度', '初期以简单、组合动作2~3个', '2025-11-23 11:58:22'),
       (59, 7, '平衡能力训练', '运动时间', '每次15~20分钟左右', '2025-11-23 11:58:22'),
       (60, 7, '平衡能力训练', '运动方式',
        '采用坐姿平衡练习、单脚站立双手侧平举、BOSU球平衡练习，动态式平衡练习等专门练习，以及跆拳道、太极拳和篮球、足球、羽毛球、乒乓球等多种球类运动项目',
        '2025-11-23 11:58:22'),
       (61, 8, '有氧运动', '运动频率', '每周3~5天', '2025-11-23 11:58:22'),
       (62, 8, '有氧运动', '运动强度',
        '一般强度控制在最大心率的65%~85%或50%~80%最大摄氧量，即心率维持在110--140次/分左右', '2025-11-23 11:58:22'),
       (63, 8, '有氧运动', '运动时间', '每次30-60分钟', '2025-11-23 11:58:22'),
       (64, 8, '有氧运动', '运动方式', '有氧运动，包括步行、慢跑、太极拳等养生操', '2025-11-23 11:58:22'),
       (65, 8, '力量训练', '运动频率', '每周≥2天', '2025-11-23 11:58:22'),
       (66, 8, '力量训练', '运动强度', '低强度（40%~50%的重复次数)', '2025-11-23 11:58:22'),
       (67, 8, '力量训练', '运动时间', '每次≥15-30分钟', '2025-11-23 11:58:22'),
       (68, 8, '力量训练', '运动方式', '以大肌肉群的力量练习为主，如哑铃、仰卧起坐、自重力量练习以及弹力绳等抗阻力训练',
        '2025-11-23 11:58:22'),
       (69, 8, '柔韧性训练', '运动频率', '每周≧5天', '2025-11-23 11:58:22'),
       (70, 8, '柔韧性训练', '运动强度', '拉伸至感觉到拉紧或轻微不适', '2025-11-23 11:58:22'),
       (71, 8, '柔韧性训练', '运动时间', '每个动作每次拉伸保持30~60秒，每次≧15~30分钟', '2025-11-23 11:58:22'),
       (72, 8, '柔韧性训练', '运动方式', '参与提高身体柔韧性运动项目', '2025-11-23 11:58:22'),
       (73, 9, '有氧运动', '运动频率', '每周3~5天', '2025-11-23 11:58:22'),
       (74, 9, '有氧运动', '运动强度', '中等强度（最大心率的65%~85%），心率维持在110--140次/分左右',
        '2025-11-23 11:58:22'),
       (75, 9, '有氧运动', '运动时间', '每次的运动时间为15~30分钟', '2025-11-23 11:58:22'),
       (76, 9, '有氧运动', '运动方式', '有氧运动，包括步行、慢跑、太极拳等养生操', '2025-11-23 11:58:22'),
       (77, 9, '力量训练', '运动频率', '每周≥2天', '2025-11-23 11:58:22'),
       (78, 9, '力量训练', '运动强度', '低强度（40%~50%的重复次数)', '2025-11-23 11:58:22'),
       (79, 9, '力量训练', '运动时间', '每次≥15-30分钟', '2025-11-23 11:58:22'),
       (80, 9, '力量训练', '运动方式', '自重力量练习或者哑铃、弹力绳等抗阻力训练', '2025-11-23 11:58:22'),
       (81, 9, '柔韧性训练', '运动频率', '每周≧5天', '2025-11-23 11:58:22'),
       (82, 9, '柔韧性训练', '运动强度', '拉伸至感觉到拉紧或轻微不适', '2025-11-23 11:58:22'),
       (83, 9, '柔韧性训练', '运动时间', '每次拉伸保持30~60秒', '2025-11-23 11:58:22'),
       (84, 9, '柔韧性训练', '运动方式', '参与提高身体柔韧性运动项目', '2025-11-23 11:58:22'),
       (85, 9, '平衡能力训练', '运动频率', '每周≧5天', '2025-11-23 11:58:22'),
       (86, 9, '平衡能力训练', '运动强度', '拉伸至感觉到拉紧或轻微不适', '2025-11-23 11:58:22'),
       (87, 9, '平衡能力训练', '运动时间', '每次拉伸保持30~60秒', '2025-11-23 11:58:22'),
       (88, 9, '平衡能力训练', '运动方式', '参与动态性和静态性的柔韧性项目', '2025-11-23 11:58:22');
/*!40000 ALTER TABLE `t_prescription_item` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `t_question`
--

DROP TABLE IF EXISTS `t_question`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_question`
(
    `id`         int           NOT NULL AUTO_INCREMENT COMMENT '题目ID',
    `section_id` int           NOT NULL COMMENT '所属板块ID',
    `q_type`     enum('single','multi','fill','subjective') NOT NULL,
    `q_text`     varchar(1000) NOT NULL COMMENT '题干文字',
    `sort_order` int      DEFAULT '0' COMMENT '板块内排序',
    `created_at` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (`id`),
    KEY          `fk_q_sec` (`section_id`),
    CONSTRAINT `fk_q_sec` FOREIGN KEY (`section_id`) REFERENCES `t_section` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=53 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='题目表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_question`
--

LOCK
TABLES `t_question` WRITE;
/*!40000 ALTER TABLE `t_question` DISABLE KEYS */;
INSERT INTO `t_question`
VALUES (1, 1, 'single', '1. 进食', 1, '2025-10-12 08:02:22'),
       (2, 1, 'single', '2. 洗澡', 2, '2025-10-12 08:02:22'),
       (3, 1, 'single', '3. 个人卫生', 3, '2025-10-12 08:02:22'),
       (4, 1, 'single', '4. 穿衣', 4, '2025-10-12 08:02:22'),
       (5, 1, 'single', '5. 大便控制', 5, '2025-10-12 08:02:22'),
       (6, 1, 'single', '6. 小便控制', 6, '2025-10-12 08:02:22'),
       (7, 1, 'single', '7. 如厕', 7, '2025-10-12 08:02:22'),
       (8, 1, 'single', '8. 床椅转移', 8, '2025-10-12 08:02:22'),
       (9, 1, 'single', '9. 平地行走（≥45 米）', 9, '2025-10-12 08:02:22'),
       (10, 1, 'single', '10. 上下楼梯', 10, '2025-10-12 08:02:22'),
       (11, 2, 'single', '1. 对生活满意', 1, '2025-10-12 08:02:22'),
       (12, 2, 'single', '2. 放弃活动和兴趣', 2, '2025-10-12 08:02:22'),
       (13, 2, 'single', '3. 感觉生活空虚', 3, '2025-10-12 08:02:22'),
       (14, 2, 'single', '4. 经常感到无聊', 4, '2025-10-12 08:02:22'),
       (15, 2, 'single', '5. 对未来充满希望', 5, '2025-10-12 08:02:22'),
       (16, 2, 'single', '6. 被烦恼困扰', 6, '2025-10-12 08:02:22'),
       (17, 2, 'single', '7. 感到快乐', 7, '2025-10-12 08:02:22'),
       (18, 2, 'single', '8. 害怕不好的事情发生', 8, '2025-10-12 08:02:22'),
       (19, 2, 'single', '9. 感到幸福', 9, '2025-10-12 08:02:22'),
       (20, 2, 'single', '10. 感到无助', 10, '2025-10-12 08:02:22'),
       (21, 2, 'single', '11. 容易坐立不安', 11, '2025-10-12 08:02:22'),
       (22, 2, 'single', '12. 宁愿待在家里不愿外出', 12, '2025-10-12 08:02:22'),
       (23, 2, 'single', '13. 对未来担忧', 13, '2025-10-12 08:02:22'),
       (24, 2, 'single', '14. 记忆力明显变差', 14, '2025-10-12 08:02:22'),
       (25, 2, 'single', '15. 活着很有意义', 15, '2025-10-12 08:02:22'),
       (26, 7, 'subjective', '现在是哪一年？', 1, '2025-10-12 08:02:23'),
       (27, 7, 'subjective', '哪个季节？', 2, '2025-10-12 08:02:23'),
       (28, 7, 'subjective', '几月份？', 3, '2025-10-12 08:02:23'),
       (29, 7, 'subjective', '今天是几号？', 4, '2025-10-12 08:02:23'),
       (30, 7, 'subjective', '星期几？', 5, '2025-10-12 08:02:23'),
       (31, 8, 'subjective', '我们现在在哪个国家或地区？', 6, '2025-10-12 08:02:23'),
       (32, 8, 'subjective', '哪个省份？', 7, '2025-10-12 08:02:23'),
       (33, 8, 'subjective', '哪个城市？', 8, '2025-10-12 08:02:23'),
       (34, 8, 'subjective', '这里是哪条街道/社区？', 9, '2025-10-12 08:02:23'),
       (35, 8, 'subjective', '这是几楼/什么医院？', 10, '2025-10-12 08:02:23'),
       (36, 9, 'subjective', '复述3个词', 11, '2025-10-12 08:02:23'),
       (37, 10, 'subjective', '5分钟后再次回忆上述3个词', 12, '2025-10-12 08:02:23'),
       (38, 11, 'subjective', '第1次（100→93）', 13, '2025-10-12 08:02:23'),
       (39, 11, 'subjective', '第2次（93→86）', 14, '2025-10-12 08:02:23'),
       (40, 11, 'subjective', '第3次（86→79）', 15, '2025-10-12 08:02:23'),
       (41, 11, 'subjective', '第4次（79→72）', 16, '2025-10-12 08:02:23'),
       (42, 11, 'subjective', '第5次（72→65）', 17, '2025-10-12 08:02:23'),
       (43, 12, 'subjective', '这是什么？（展示铅笔）', 18, '2025-10-12 08:02:23'),
       (44, 12, 'subjective', '这是什么？（展示手表）', 19, '2025-10-12 08:02:23'),
       (45, 13, 'subjective', '请复述：“如果而且但是”', 20, '2025-10-12 08:02:23'),
       (46, 14, 'subjective', '请按卡片指示做：“闭上你的眼晴”', 21, '2025-10-12 08:02:23'),
       (47, 15, 'subjective', '请写一句完整的句子', 22, '2025-10-12 08:02:23'),
       (48, 16, 'subjective', '请画一个闭合五边形', 25, '2025-10-12 08:02:23'),
       (49, 17, 'subjective', '请画一个钟表，标出时间“11点10分”', 23, '2025-10-12 08:02:23');
/*!40000 ALTER TABLE `t_question` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `t_questionnaire`
--

DROP TABLE IF EXISTS `t_questionnaire`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_questionnaire`
(
    `id`          int          NOT NULL AUTO_INCREMENT COMMENT '调查问卷ID（INT）',
    `title`       varchar(200) NOT NULL COMMENT '问卷标题',
    `description` text COMMENT '问卷描述/说明',
    `created_at`  datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='调查问卷头表（INT主键）';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_questionnaire`
--

LOCK
TABLES `t_questionnaire` WRITE;
/*!40000 ALTER TABLE `t_questionnaire` DISABLE KEYS */;
/*!40000 ALTER TABLE `t_questionnaire` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `t_scale`
--

DROP TABLE IF EXISTS `t_scale`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_scale`
(
    `id`          int          NOT NULL AUTO_INCREMENT COMMENT '量表ID（INT）',
    `title`       varchar(200) NOT NULL COMMENT '量表标题',
    `description` text COMMENT '量表描述/说明',
    `weight`      decimal(4, 2) DEFAULT '1.00' COMMENT '量表加权权重',
    `created_at`  datetime      DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='量表头表（INT主键）';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_scale`
--

LOCK
TABLES `t_scale` WRITE;
/*!40000 ALTER TABLE `t_scale` DISABLE KEYS */;
INSERT INTO `t_scale`
VALUES (1, '老年人生活自主能力评估（修订版）', 'Activities of Daily Living 自主能力评分', 1.00, '2025-10-12 08:02:22'),
       (2, 'GDS-15 老年人抑郁量表', 'Geriatric Depression Scale - 15 Item', 1.00, '2025-10-12 08:02:22'),
       (3, 'MMSE-30 简易智力状态检查', 'Mini-Mental State Examination - 30 Item（无选项得分，仅总分归类）', 1.00,
        '2025-10-12 08:02:23');
/*!40000 ALTER TABLE `t_scale` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `t_scale_result`
--

DROP TABLE IF EXISTS `t_scale_result`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_scale_result`
(
    `id`          bigint        NOT NULL AUTO_INCREMENT COMMENT '结果主键（BIGINT）',
    `user_id`     int           NOT NULL COMMENT '被调查用户ID（来自t_survey_user）',
    `scale_id`    int           NOT NULL COMMENT '所属量表ID',
    `session_id`  char(32)      NOT NULL COMMENT '一次填写会话ID',
    `total_score` decimal(6, 2) NOT NULL COMMENT '该量表加权后总分',
    `created_at`  datetime DEFAULT CURRENT_TIMESTAMP COMMENT '结果生成时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_user_scale_sess` (`user_id`,`scale_id`,`session_id`),
    KEY           `fk_sr_scale` (`scale_id`),
    CONSTRAINT `fk_sr_scale` FOREIGN KEY (`scale_id`) REFERENCES `t_scale` (`id`) ON DELETE CASCADE,
    CONSTRAINT `fk_sr_user` FOREIGN KEY (`user_id`) REFERENCES `t_survey_user` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='量表加权得分结果表（BIGINT保留）';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_scale_result`
--

LOCK
TABLES `t_scale_result` WRITE;
/*!40000 ALTER TABLE `t_scale_result` DISABLE KEYS */;
/*!40000 ALTER TABLE `t_scale_result` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `t_section`
--

DROP TABLE IF EXISTS `t_section`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_section`
(
    `id`               int          NOT NULL AUTO_INCREMENT COMMENT '板块ID',
    `parent_id`        int      DEFAULT NULL COMMENT '父板块ID（NULL=顶级）',
    `questionnaire_id` int      DEFAULT NULL COMMENT '所属问卷ID（NULL=属于量表）',
    `scale_id`         int      DEFAULT NULL COMMENT '所属量表ID（NULL=属于问卷）',
    `title`            varchar(200) NOT NULL COMMENT '板块标题',
    `sort_order`       int      DEFAULT '0' COMMENT '板块内排序',
    `created_at`       datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (`id`),
    KEY                `fk_sec_parent` (`parent_id`),
    KEY                `fk_sec_q` (`questionnaire_id`),
    KEY                `fk_sec_s` (`scale_id`),
    CONSTRAINT `fk_sec_parent` FOREIGN KEY (`parent_id`) REFERENCES `t_section` (`id`) ON DELETE CASCADE,
    CONSTRAINT `fk_sec_q` FOREIGN KEY (`questionnaire_id`) REFERENCES `t_questionnaire` (`id`) ON DELETE CASCADE,
    CONSTRAINT `fk_sec_s` FOREIGN KEY (`scale_id`) REFERENCES `t_scale` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='板块表（支持嵌套，问卷/量表共用）';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_section`
--

LOCK
TABLES `t_section` WRITE;
/*!40000 ALTER TABLE `t_section` DISABLE KEYS */;
INSERT INTO `t_section`
VALUES (1, NULL, NULL, 1, 'ADL自主能力评分', 0, '2025-10-12 08:02:22'),
       (2, NULL, NULL, 2, 'GDS-15 抑郁自评', 1, '2025-10-12 08:02:22'),
       (3, NULL, NULL, 3, '第一部分：定向力（10分）', 1, '2025-10-12 08:02:23'),
       (4, NULL, NULL, 3, '第二部分：记忆力（6分）', 2, '2025-10-12 08:02:23'),
       (5, NULL, NULL, 3, '第三部分：注意力与计算力（5分）', 3, '2025-10-12 08:02:23'),
       (6, NULL, NULL, 3, '第四部分：语言能力（9分）', 4, '2025-10-12 08:02:23'),
       (7, 3, NULL, 3, '1. 时间定向', 1, '2025-10-12 08:02:23'),
       (8, 3, NULL, 3, '2. 地点定向', 2, '2025-10-12 08:02:23'),
       (9, 4, NULL, 3, '3. 即刻记忆', 3, '2025-10-12 08:02:23'),
       (10, 4, NULL, 3, '4. 延迟记忆', 4, '2025-10-12 08:02:23'),
       (11, 5, NULL, 3, '5. 连续减7', 5, '2025-10-12 08:02:23'),
       (12, 6, NULL, 3, '6. 命名', 6, '2025-10-12 08:02:23'),
       (13, 6, NULL, 3, '7. 复述句子', 7, '2025-10-12 08:02:23'),
       (14, 6, NULL, 3, '8. 阅读理解', 8, '2025-10-12 08:02:23'),
       (15, 6, NULL, 3, '9. 书写能力', 9, '2025-10-12 08:02:23'),
       (16, 6, NULL, 3, '10. 图形模仿', 10, '2025-10-12 08:02:23'),
       (17, 6, NULL, 3, '11. 画钟试验', 11, '2025-10-12 08:02:23');
/*!40000 ALTER TABLE `t_section` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `t_simple_user`
--

DROP TABLE IF EXISTS `t_simple_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_simple_user`
(
    `id`            int          NOT NULL AUTO_INCREMENT COMMENT '用户主键（志愿者/非被调查者）',
    `username`      varchar(50)  NOT NULL COMMENT '登录用户名',
    `password_hash` varchar(255) NOT NULL COMMENT '登录密码哈希',
    `real_name`     varchar(100) DEFAULT NULL COMMENT '真实姓名',
    `phone`         varchar(20)  DEFAULT NULL COMMENT '手机号（可选）',
    `role`          enum('volunteer','other') NOT NULL COMMENT '角色：志愿者或其他非被调查者',
    `created_at`    datetime     DEFAULT CURRENT_TIMESTAMP COMMENT '记录创建时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='极简用户表（志愿者 + 非被调查者）';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_simple_user`
--

LOCK
TABLES `t_simple_user` WRITE;
/*!40000 ALTER TABLE `t_simple_user` DISABLE KEYS */;
/*!40000 ALTER TABLE `t_simple_user` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `t_survey_body_measurement`
--

DROP TABLE IF EXISTS `t_survey_body_measurement`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_survey_body_measurement`
(
    `id`                int           NOT NULL AUTO_INCREMENT COMMENT '主键',
    `user_id`           int           NOT NULL COMMENT '关联用户ID',
    `height_m`          decimal(3, 2) NOT NULL COMMENT '身高（米）',
    `weight_kg`         decimal(5, 2) NOT NULL COMMENT '体重（公斤）',
    `bmi`               decimal(4, 2) GENERATED ALWAYS AS ((`weight_kg` / (`height_m` * `height_m`))) STORED COMMENT 'BMI=体重/(身高*身高)',
    `obesity_screening` varchar(10) GENERATED ALWAYS AS ((case
                                                              when (`bmi` < 18.5) then _utf8mb4'<18.5'
                                                              when ((`bmi` >= 18.5) and (`bmi` <= 21.9))
                                                                  then _utf8mb4'18.5-21.9'
                                                              when ((`bmi` >= 22) and (`bmi` <= 23.9))
                                                                  then _utf8mb4'22-23.9'
                                                              when ((`bmi` >= 24) and (`bmi` <= 27.9))
                                                                  then _utf8mb4'24-27.9'
                                                              when (`bmi` >= 28)
                                                                  then _utf8mb4'≥28' end)) VIRTUAL COMMENT '自动筛查肥胖(kg/m²)',
    `created_at`        datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `updated_at`        datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_user_id` (`user_id`),
    CONSTRAINT `t_survey_body_measurement_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `t_survey_user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='用户身高体重及BMI信息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_survey_body_measurement`
--

LOCK
TABLES `t_survey_body_measurement` WRITE;
/*!40000 ALTER TABLE `t_survey_body_measurement` DISABLE KEYS */;
/*!40000 ALTER TABLE `t_survey_body_measurement` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `t_survey_health_related`
--

DROP TABLE IF EXISTS `t_survey_health_related`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_survey_health_related`
(
    `id`                  int NOT NULL AUTO_INCREMENT COMMENT '主键',
    `user_id`             int NOT NULL COMMENT '关联用户ID',
    `pension_insurance`   varchar(100) DEFAULT NULL COMMENT '养老保险',
    `medical_insurance`   varchar(100) DEFAULT NULL COMMENT '医疗保险',
    `residence_type`      enum('城或镇中心区','城乡或镇乡结合区','农村','特殊区域') DEFAULT NULL COMMENT '现在居住地的类型',
    `long_term_residence` varchar(100) DEFAULT NULL COMMENT '长期居住地',
    `created_at`          datetime     DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `updated_at`          datetime     DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_user_id` (`user_id`),
    CONSTRAINT `t_survey_health_related_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `t_survey_user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='健康相关社会信息表（保险、居住地）';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_survey_health_related`
--

LOCK
TABLES `t_survey_health_related` WRITE;
/*!40000 ALTER TABLE `t_survey_health_related` DISABLE KEYS */;
/*!40000 ALTER TABLE `t_survey_health_related` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `t_survey_lifestyle`
--

DROP TABLE IF EXISTS `t_survey_lifestyle`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_survey_lifestyle`
(
    `id`                         int NOT NULL AUTO_INCREMENT COMMENT '主键',
    `user_id`                    int NOT NULL COMMENT '关联用户ID',
    `smoking_status`             enum('从不吸烟','既往吸烟','被动吸烟','当前吸烟') DEFAULT NULL COMMENT '吸烟状态',
    `smoking_start_age`          int unsigned DEFAULT NULL COMMENT '开始吸烟年龄（岁）',
    `daily_cigarettes`           int unsigned DEFAULT NULL COMMENT '每日吸烟量（根）',
    `smoking_duration`           int unsigned DEFAULT NULL COMMENT '吸烟年限（年）',
    `quit_smoking_attempt`       enum('有','无') DEFAULT NULL COMMENT '是否有戒烟尝试',
    `passive_smoking_duration`   int unsigned DEFAULT NULL COMMENT '被动吸烟暴露年限（年）',
    `drinking_frequency`         enum('从不饮酒','偶尔饮酒','每天饮酒') DEFAULT NULL COMMENT '饮酒频率',
    `occasional_drinking_amount` decimal(4, 2) DEFAULT NULL COMMENT '偶尔饮酒每次饮酒量（两）',
    `daily_drinking_amount`      decimal(4, 2) DEFAULT NULL COMMENT '每天饮酒每次饮酒量（两）',
    `drinking_history_years`     int unsigned DEFAULT NULL COMMENT '饮酒史（年）',
    `sleep_duration`             enum('8小时及以上','6-8小时','4-6小时','不到4小时') DEFAULT NULL COMMENT '睡眠时长',
    `sleep_satisfaction`         enum('满意','不满意') DEFAULT NULL COMMENT '对睡眠质量是否满意',
    `sleep_issues` set('高原缺氧','环境噪音','夜间排尿频繁','身体疼痛','焦虑/抑郁','很难入睡','容易惊醒','睡眠表浅','生物节律紊乱','其他') DEFAULT NULL COMMENT '影响睡眠的主要因素',
    `sleep_issues_other`         varchar(100)  DEFAULT NULL COMMENT '影响睡眠因素-其他',
    `exercise_types` set('散步/快走（低强度）','家务（中强度）','广场舞/健身操（中强度）','柔韧性拉伸（如拉筋、瑜伽）（中强度）','骑自行车（中强度）','太极拳/八段锦/气功（中强度）','骑马（高强度）','器械训练（高强度）','游泳（高强度）','其他') DEFAULT NULL COMMENT '常进行的身体活动类型',
    `exercise_types_other`       varchar(100)  DEFAULT NULL COMMENT '身体活动类型-其他',
    `exercise_frequency` set('每天≥30分钟，每周≥5次身体活动','每天＜30分钟','每周＜5次身体活动','久坐') DEFAULT NULL COMMENT '每周身体活动情况',
    `sedentary_duration`         enum('＜4小时','4-8小时','＞8小时') DEFAULT NULL COMMENT '每天久坐或卧躺累计时间',
    `sedentary_activities` set('看电视/听广播','玩手机（看小说/刷视频/打游戏）','静躺/坐聊天','做手工','打麻将/打牌','其他') DEFAULT NULL COMMENT '久坐时常做的事情',
    `sedentary_activities_other` varchar(100)  DEFAULT NULL COMMENT '久坐活动-其他',
    `created_at`                 datetime      DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `updated_at`                 datetime      DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_user_id` (`user_id`),
    CONSTRAINT `t_survey_lifestyle_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `t_survey_user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='用户生活习惯信息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_survey_lifestyle`
--

LOCK
TABLES `t_survey_lifestyle` WRITE;
/*!40000 ALTER TABLE `t_survey_lifestyle` DISABLE KEYS */;
/*!40000 ALTER TABLE `t_survey_lifestyle` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `t_survey_medical_history`
--

DROP TABLE IF EXISTS `t_survey_medical_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_survey_medical_history`
(
    `id`                                int NOT NULL AUTO_INCREMENT COMMENT '主键',
    `user_id`                           int NOT NULL COMMENT '关联用户ID',
    `has_hypertension`                  enum('是','否/不清楚') DEFAULT NULL COMMENT '是否有高血压',
    `hypertension_years`                int unsigned DEFAULT NULL COMMENT '高血压确诊几年',
    `hypertension_complication`         enum('有','无','不清楚') DEFAULT NULL COMMENT '高血压有无并发症',
    `hypertension_complication_types` set('心血管并发症','脑血管并发症','肾血管并发症','眼部并发症','其他') DEFAULT NULL COMMENT '高血压并发症类型',
    `hypertension_complication_other`   varchar(100) DEFAULT NULL COMMENT '高血压并发症-其他',
    `has_diabetes`                      enum('是','否/不清楚') DEFAULT NULL COMMENT '是否有糖尿病',
    `diabetes_years`                    int unsigned DEFAULT NULL COMMENT '糖尿病确诊几年',
    `diabetes_complication`             enum('有','无') DEFAULT NULL COMMENT '糖尿病有无并发症',
    `diabetes_complication_types` set('糖尿病足并发症','酮症酸中毒并发症','低血糖并发症','眼部并发症','心脑血管并发症','肾血管并发症','糖尿病神经系统病变','其他') DEFAULT NULL COMMENT '糖尿病并发症类型',
    `diabetes_complication_other`       varchar(100) DEFAULT NULL COMMENT '糖尿病并发症-其他',
    `hba1c_diabetes`                    enum('是','否/不清楚') DEFAULT NULL COMMENT '糖化血红蛋白≥6.5%是否确诊糖尿病',
    `hba1c_years`                       int unsigned DEFAULT NULL COMMENT '糖化血红蛋白确诊糖尿病几年',
    `hba1c_complication`                enum('有','无') DEFAULT NULL COMMENT '糖化血红蛋白糖尿病有无并发症',
    `hba1c_complication_types` set('糖尿病足并发症','酮症酸中毒并发症','低血糖并发症','眼部并发症','心脑血管并发症','肾血管并发症','糖尿病神经系统病变','其他') DEFAULT NULL COMMENT '糖化血红蛋白糖尿病并发症类型',
    `hba1c_complication_other`          varchar(100) DEFAULT NULL COMMENT '糖化血红蛋白糖尿病并发症-其他',
    `has_hyperlipidemia`                enum('是','不清楚') DEFAULT NULL COMMENT '是否有高血脂',
    `hyperlipidemia_years`              int unsigned DEFAULT NULL COMMENT '高血脂确诊几年',
    `hyperlipidemia_complication`       enum('有','无') DEFAULT NULL COMMENT '高血脂有无并发症',
    `hyperlipidemia_complication_types` set('心血管并发症','脑血管并发症','脂肪肝','血管性痴呆','其他') DEFAULT NULL COMMENT '高血脂并发症类型',
    `hyperlipidemia_complication_other` varchar(100) DEFAULT NULL COMMENT '高血脂并发症-其他',
    `has_highland_diseases`             enum('无','有') NOT NULL DEFAULT '无' COMMENT '是否有高原常见病',
    `highland_diseases` set('冠心病','红细胞增多症','肺动脉高压','贫血','右心衰','中风（缺血性中风、出血性中风）','包虫病','骨质疏松','颈肩腰背疼痛','大骨节病','视力问题（白内障、青光眼）','跌倒史','睡眠障碍','癌症','低血压') DEFAULT NULL COMMENT '高原常见病（可多选）',
    `highland_diseases_other`           varchar(100) DEFAULT NULL COMMENT '高原常见病-其他',
    `highland_treatment_status`         enum('药物','手术','未治疗') DEFAULT NULL COMMENT '高原病是否接受正规治疗',
    `long_term_medications` set('降血压药','中药','藏药','降血糖药','降血脂药','抗心绞痛药','止痛药','镇静催眠药','抗精神病药','抗抑郁药','抗帕金森药','抗阿兹海默症药','解热镇痛抗炎药','抗痛风药','抗肿瘤药','维生素或微量元素补充剂等营养补充产品','鱼油、卵磷脂等功能保健食品','褪黑素等助眠剂','中药或藏药等药食同源保健品','其他') DEFAULT NULL COMMENT '长期服用的药物或保健品',
    `long_term_medications_other`       varchar(100) DEFAULT NULL COMMENT '长期用药-其他',
    `analgesic_type` set('西药类','中药、藏药类','中枢止痛药') DEFAULT NULL COMMENT '服用的止痛药类型',
    `central_analgesics` set('吗啡','杜冷丁','哌替啶','纳洛酮','美沙酮','喷他佐辛','其他') DEFAULT NULL COMMENT '服用的中枢止痛药',
    `central_analgesics_other`          varchar(100) DEFAULT NULL COMMENT '中枢止痛药-其他',
    `antipyretic_analgesics` set('阿司匹林','布洛芬（又称美林、芬必得）','双氯芬酸','贝诺脂','吲哚美辛','扑热息痛（对乙酰氨基酚）','美洛昔康','普奈生','糖皮质激素类','其他') DEFAULT NULL COMMENT '具体服用的解热镇痛抗炎药',
    `antipyretic_analgesics_other`      varchar(100) DEFAULT NULL COMMENT '解热镇痛抗炎药-其他',
    `chronic_control_measures` set('规律服药','限制饮食（低盐低糖低脂饮食）','定期复查','改善不良生活习惯（如少吃多动）','无措施') DEFAULT NULL COMMENT '慢性疾病控制措施',
    `created_at`                        datetime     DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `updated_at`                        datetime     DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_user_id` (`user_id`),
    CONSTRAINT `t_survey_medical_history_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `t_survey_user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='用户病史信息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_survey_medical_history`
--

LOCK
TABLES `t_survey_medical_history` WRITE;
/*!40000 ALTER TABLE `t_survey_medical_history` DISABLE KEYS */;
/*!40000 ALTER TABLE `t_survey_medical_history` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `t_survey_social_relationship`
--

DROP TABLE IF EXISTS `t_survey_social_relationship`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_survey_social_relationship`
(
    `id`                 int NOT NULL AUTO_INCREMENT COMMENT '主键',
    `user_id`            int NOT NULL COMMENT '关联用户ID',
    `father_status`      enum('健在','已故') NOT NULL COMMENT '父亲是否健在',
    `father_alive_age`   int unsigned DEFAULT NULL COMMENT '父亲健在时的年龄（岁）',
    `father_death_age`   int unsigned DEFAULT NULL COMMENT '父亲去世时的年龄（岁）',
    `father_death_cause` varchar(100) DEFAULT NULL COMMENT '父亲死亡原因',
    `mother_status`      enum('健在','已故') NOT NULL COMMENT '母亲是否健在',
    `mother_alive_age`   int unsigned DEFAULT NULL COMMENT '母亲健在时的年龄（岁）',
    `mother_death_age`   int unsigned DEFAULT NULL COMMENT '母亲去世时的年龄（岁）',
    `mother_death_cause` varchar(100) DEFAULT NULL COMMENT '母亲死亡原因',
    `created_at`         datetime     DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `updated_at`         datetime     DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_user_id` (`user_id`),
    CONSTRAINT `t_survey_social_relationship_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `t_survey_user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='社会关系信息表（父母情况）';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_survey_social_relationship`
--

LOCK
TABLES `t_survey_social_relationship` WRITE;
/*!40000 ALTER TABLE `t_survey_social_relationship` DISABLE KEYS */;
/*!40000 ALTER TABLE `t_survey_social_relationship` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `t_survey_user`
--

DROP TABLE IF EXISTS `t_survey_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_survey_user`
(
    `id`                 int          NOT NULL AUTO_INCREMENT COMMENT '被调查用户主键',
    `real_name`          varchar(100) NOT NULL COMMENT '真实姓名',
    `birth_date`         date         NOT NULL COMMENT '出生年月',
    `gender`             enum('M','F','O') NOT NULL COMMENT '性别（M男 F女 O其他）',
    `id_card`            char(18)     NOT NULL COMMENT '身份证号（脱敏存储）',
    `phone`              varchar(20)  NOT NULL COMMENT '手机号',
    `province`           varchar(50)  NOT NULL COMMENT '现居省份',
    `city`               varchar(50)  NOT NULL COMMENT '现居城市',
    `district`           varchar(50)  NOT NULL COMMENT '现居区县',
    `address_detail`     varchar(200) DEFAULT NULL COMMENT '详细地址（可选）',
    `native_place`       varchar(100) DEFAULT NULL COMMENT '籍贯（省-市格式，可选）',
    `living_start_date`  date         DEFAULT NULL COMMENT '现居住地开始日期（可选）',
    `ethnicity`          varchar(50)  DEFAULT '汉族' COMMENT '民族（可选，默认汉族）',
    `education_level`    enum('小学','初中','高中/中专','大专','本科','硕士','博士') DEFAULT NULL COMMENT '学历（可选）',
    `marital_status`     enum('未婚','已婚','离异','丧偶') DEFAULT NULL COMMENT '婚姻状况（可选）',
    `pre_retirement_job` varchar(200) DEFAULT NULL COMMENT '退休前职业（可选）',
    `religion`           varchar(100) DEFAULT NULL COMMENT '宗教信仰（可选）',
    `hukou_type`         enum('农业','非农业','居民') DEFAULT NULL COMMENT '户口类型（可选）',
    `social_security`    enum('城镇职工','城乡居民','新农合','商业保险','无') DEFAULT NULL COMMENT '社保类型（可选）',
    `annual_income`      varchar(50)  DEFAULT NULL COMMENT '年收入（支持“3万以上”等描述，可选）',
    `emergency_contact`  varchar(100) DEFAULT NULL COMMENT '紧急联系人姓名',
    `emergency_phone`    varchar(20)  DEFAULT NULL COMMENT '紧急联系人电话',
    `created_at`         datetime     DEFAULT CURRENT_TIMESTAMP COMMENT '记录创建时间',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='被调查用户基本信息表（含新增属性）';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_survey_user`
--

LOCK
TABLES `t_survey_user` WRITE;
/*!40000 ALTER TABLE `t_survey_user` DISABLE KEYS */;
INSERT INTO `t_survey_user`
VALUES (1, '1', '2025-10-30', 'M', '1', '1', '1', '1', '1', '1', '1', '2025-11-20', '1', '小学', '已婚', '1', '1',
        '农业', '城镇职工', '1万与2万之间', '1', '1', '2025-12-03 00:00:00');
/*!40000 ALTER TABLE `t_survey_user` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `t_user_answer`
--

DROP TABLE IF EXISTS `t_user_answer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_user_answer`
(
    `id`               bigint   NOT NULL AUTO_INCREMENT COMMENT '答题记录主键（BIGINT）',
    `survey_user_id`   int      NOT NULL COMMENT '被调查用户ID（来自t_survey_user）',
    `questionnaire_id` int      DEFAULT NULL COMMENT '所属问卷ID（NULL=属于量表）',
    `scale_id`         int      DEFAULT NULL COMMENT '所属量表ID（NULL=属于问卷）',
    `question_id`      int      NOT NULL COMMENT '所属题目ID',
    `session_id`       char(32) NOT NULL COMMENT '一次填写会话ID',
    `answer_json`      json     NOT NULL COMMENT '用户答案（单选=文本；多选=JSON数组；填空=值）',
    `raw_score`        decimal(4, 2) GENERATED ALWAYS AS (json_unquote(json_extract(`answer_json`, _utf8mb4'$.score'))) STORED COMMENT '该题原始得分（生成列）',
    `created_at`       datetime DEFAULT CURRENT_TIMESTAMP COMMENT '答题时间',
    PRIMARY KEY (`id`),
    KEY                `idx_survey_sess` (`survey_user_id`,`session_id`),
    KEY                `fk_ans_q` (`question_id`),
    CONSTRAINT `fk_ans_q` FOREIGN KEY (`question_id`) REFERENCES `t_question` (`id`) ON DELETE CASCADE,
    CONSTRAINT `fk_ans_suser` FOREIGN KEY (`survey_user_id`) REFERENCES `t_survey_user` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='用户答题记录表（BIGINT保留）';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_user_answer`
--

LOCK
TABLES `t_user_answer` WRITE;
/*!40000 ALTER TABLE `t_user_answer` DISABLE KEYS */;
/*!40000 ALTER TABLE `t_user_answer` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `t_volunteer`
--

DROP TABLE IF EXISTS `t_volunteer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_volunteer`
(
    `id`                      bigint      NOT NULL AUTO_INCREMENT COMMENT 'ID',
    `name`                    varchar(50) NOT NULL COMMENT '姓名',
    `gender`                  enum('M','F','O') NOT NULL COMMENT '性别（M男 F女 O其他）',
    `id_card`                 varchar(18) NOT NULL COMMENT '身份证号',
    `phone`                   varchar(20) NOT NULL COMMENT '手机号',
    `emergency_contact_phone` varchar(20) NOT NULL COMMENT '紧急联系人电话',
    `create_time`             datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='志愿者基本信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_volunteer`
--

LOCK
TABLES `t_volunteer` WRITE;
/*!40000 ALTER TABLE `t_volunteer` DISABLE KEYS */;
/*!40000 ALTER TABLE `t_volunteer` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `t_volunteer_user`
--

DROP TABLE IF EXISTS `t_volunteer_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_volunteer_user`
(
    `id`             int NOT NULL AUTO_INCREMENT COMMENT '关系记录主键',
    `volunteer_id`   int NOT NULL COMMENT '志愿者ID（来自t_simple_user，角色=volunteer）',
    `survey_user_id` int NOT NULL COMMENT '被服务用户ID（来自t_survey_user）',
    `created_at`     datetime DEFAULT CURRENT_TIMESTAMP COMMENT '关系建立时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_vol_user` (`volunteer_id`,`survey_user_id`),
    KEY              `fk_vu_user` (`survey_user_id`),
    CONSTRAINT `fk_vu_user` FOREIGN KEY (`survey_user_id`) REFERENCES `t_survey_user` (`id`) ON DELETE CASCADE,
    CONSTRAINT `fk_vu_vol` FOREIGN KEY (`volunteer_id`) REFERENCES `t_simple_user` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='志愿者与被调查用户多对多关系表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_volunteer_user`
--

LOCK
TABLES `t_volunteer_user` WRITE;
/*!40000 ALTER TABLE `t_volunteer_user` DISABLE KEYS */;
/*!40000 ALTER TABLE `t_volunteer_user` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `t_volunteer_work`
--

DROP TABLE IF EXISTS `t_volunteer_work`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_volunteer_work`
(
    `id`               int      NOT NULL AUTO_INCREMENT COMMENT '工作量记录ID',
    `volunteer_id`     int      NOT NULL COMMENT '志愿者ID（来自t_simple_user，角色=volunteer）',
    `session_id`       char(32) NOT NULL COMMENT '服务会话ID（对应一次服务）',
    `served_count`     int      DEFAULT '0' COMMENT '服务人次（被调查用户数）',
    `work_content`     text COMMENT '服务内容文字描述',
    `difficulty_level` enum('easy','medium','hard') DEFAULT 'medium' COMMENT '难易程度：easy简单/medium中等/hard困难',
    `work_minutes`     int      DEFAULT '0' COMMENT '服务时长（分钟）',
    `created_at`       datetime DEFAULT CURRENT_TIMESTAMP COMMENT '记录创建时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_vol_sess` (`volunteer_id`,`session_id`),
    CONSTRAINT `fk_vw_vol` FOREIGN KEY (`volunteer_id`) REFERENCES `t_simple_user` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='志愿者工作量表（多对多，含内容+难易）';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_volunteer_work`
--

LOCK
TABLES `t_volunteer_work` WRITE;
/*!40000 ALTER TABLE `t_volunteer_work` DISABLE KEYS */;
/*!40000 ALTER TABLE `t_volunteer_work` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Temporary view structure for view `v_survey_body_measurement`
--

DROP TABLE IF EXISTS `v_survey_body_measurement`;
/*!50001 DROP VIEW IF EXISTS `v_survey_body_measurement`*/;
SET
@saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_survey_body_measurement` AS SELECT
 1 AS `real_name`,
 1 AS `phone`,
 1 AS `id`,
 1 AS `user_id`,
 1 AS `height_m`,
 1 AS `weight_kg`,
 1 AS `bmi`,
 1 AS `obesity_screening`,
 1 AS `created_at`,
 1 AS `updated_at`*/;
SET
character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_survey_health_related`
--

DROP TABLE IF EXISTS `v_survey_health_related`;
/*!50001 DROP VIEW IF EXISTS `v_survey_health_related`*/;
SET
@saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_survey_health_related` AS SELECT
 1 AS `real_name`,
 1 AS `phone`,
 1 AS `id`,
 1 AS `user_id`,
 1 AS `pension_insurance`,
 1 AS `medical_insurance`,
 1 AS `residence_type`,
 1 AS `long_term_residence`,
 1 AS `created_at`,
 1 AS `updated_at`*/;
SET
character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_survey_lifestyle`
--

DROP TABLE IF EXISTS `v_survey_lifestyle`;
/*!50001 DROP VIEW IF EXISTS `v_survey_lifestyle`*/;
SET
@saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_survey_lifestyle` AS SELECT
 1 AS `real_name`,
 1 AS `phone`,
 1 AS `id`,
 1 AS `user_id`,
 1 AS `smoking_status`,
 1 AS `smoking_start_age`,
 1 AS `daily_cigarettes`,
 1 AS `smoking_duration`,
 1 AS `quit_smoking_attempt`,
 1 AS `passive_smoking_duration`,
 1 AS `drinking_frequency`,
 1 AS `occasional_drinking_amount`,
 1 AS `daily_drinking_amount`,
 1 AS `drinking_history_years`,
 1 AS `sleep_duration`,
 1 AS `sleep_satisfaction`,
 1 AS `sleep_issues`,
 1 AS `sleep_issues_other`,
 1 AS `exercise_types`,
 1 AS `exercise_types_other`,
 1 AS `exercise_frequency`,
 1 AS `sedentary_duration`,
 1 AS `sedentary_activities`,
 1 AS `sedentary_activities_other`,
 1 AS `created_at`,
 1 AS `updated_at`*/;
SET
character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_survey_medical_history`
--

DROP TABLE IF EXISTS `v_survey_medical_history`;
/*!50001 DROP VIEW IF EXISTS `v_survey_medical_history`*/;
SET
@saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_survey_medical_history` AS SELECT
 1 AS `real_name`,
 1 AS `phone`,
 1 AS `id`,
 1 AS `user_id`,
 1 AS `has_hypertension`,
 1 AS `hypertension_years`,
 1 AS `hypertension_complication`,
 1 AS `hypertension_complication_types`,
 1 AS `hypertension_complication_other`,
 1 AS `has_diabetes`,
 1 AS `diabetes_years`,
 1 AS `diabetes_complication`,
 1 AS `diabetes_complication_types`,
 1 AS `diabetes_complication_other`,
 1 AS `hba1c_diabetes`,
 1 AS `hba1c_years`,
 1 AS `hba1c_complication`,
 1 AS `hba1c_complication_types`,
 1 AS `hba1c_complication_other`,
 1 AS `has_hyperlipidemia`,
 1 AS `hyperlipidemia_years`,
 1 AS `hyperlipidemia_complication`,
 1 AS `hyperlipidemia_complication_types`,
 1 AS `hyperlipidemia_complication_other`,
 1 AS `has_highland_diseases`,
 1 AS `highland_diseases`,
 1 AS `highland_diseases_other`,
 1 AS `highland_treatment_status`,
 1 AS `long_term_medications`,
 1 AS `long_term_medications_other`,
 1 AS `analgesic_type`,
 1 AS `central_analgesics`,
 1 AS `central_analgesics_other`,
 1 AS `antipyretic_analgesics`,
 1 AS `antipyretic_analgesics_other`,
 1 AS `chronic_control_measures`,
 1 AS `created_at`,
 1 AS `updated_at`*/;
SET
character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_survey_social_relationship`
--

DROP TABLE IF EXISTS `v_survey_social_relationship`;
/*!50001 DROP VIEW IF EXISTS `v_survey_social_relationship`*/;
SET
@saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_survey_social_relationship` AS SELECT
 1 AS `real_name`,
 1 AS `phone`,
 1 AS `id`,
 1 AS `user_id`,
 1 AS `father_status`,
 1 AS `father_alive_age`,
 1 AS `father_death_age`,
 1 AS `father_death_cause`,
 1 AS `mother_status`,
 1 AS `mother_alive_age`,
 1 AS `mother_death_age`,
 1 AS `mother_death_cause`,
 1 AS `created_at`,
 1 AS `updated_at`*/;
SET
character_set_client = @saved_cs_client;

--
-- Final view structure for view `v_survey_body_measurement`
--

/*!50001 DROP VIEW IF EXISTS `v_survey_body_measurement`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_survey_body_measurement` AS select `u`.`real_name` AS `real_name`,`u`.`phone` AS `phone`,`b`.`id` AS `id`,`b`.`user_id` AS `user_id`,`b`.`height_m` AS `height_m`,`b`.`weight_kg` AS `weight_kg`,`b`.`bmi` AS `bmi`,`b`.`obesity_screening` AS `obesity_screening`,`b`.`created_at` AS `created_at`,`b`.`updated_at` AS `updated_at` from (`t_survey_user` `u` left join `t_survey_body_measurement` `b` on((`u`.`id` = `b`.`user_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_survey_health_related`
--

/*!50001 DROP VIEW IF EXISTS `v_survey_health_related`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_survey_health_related` AS select `u`.`real_name` AS `real_name`,`u`.`phone` AS `phone`,`h`.`id` AS `id`,`h`.`user_id` AS `user_id`,`h`.`pension_insurance` AS `pension_insurance`,`h`.`medical_insurance` AS `medical_insurance`,`h`.`residence_type` AS `residence_type`,`h`.`long_term_residence` AS `long_term_residence`,`h`.`created_at` AS `created_at`,`h`.`updated_at` AS `updated_at` from (`t_survey_user` `u` left join `t_survey_health_related` `h` on((`u`.`id` = `h`.`user_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_survey_lifestyle`
--

/*!50001 DROP VIEW IF EXISTS `v_survey_lifestyle`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_survey_lifestyle` AS select `u`.`real_name` AS `real_name`,`u`.`phone` AS `phone`,`l`.`id` AS `id`,`l`.`user_id` AS `user_id`,`l`.`smoking_status` AS `smoking_status`,`l`.`smoking_start_age` AS `smoking_start_age`,`l`.`daily_cigarettes` AS `daily_cigarettes`,`l`.`smoking_duration` AS `smoking_duration`,`l`.`quit_smoking_attempt` AS `quit_smoking_attempt`,`l`.`passive_smoking_duration` AS `passive_smoking_duration`,`l`.`drinking_frequency` AS `drinking_frequency`,`l`.`occasional_drinking_amount` AS `occasional_drinking_amount`,`l`.`daily_drinking_amount` AS `daily_drinking_amount`,`l`.`drinking_history_years` AS `drinking_history_years`,`l`.`sleep_duration` AS `sleep_duration`,`l`.`sleep_satisfaction` AS `sleep_satisfaction`,`l`.`sleep_issues` AS `sleep_issues`,`l`.`sleep_issues_other` AS `sleep_issues_other`,`l`.`exercise_types` AS `exercise_types`,`l`.`exercise_types_other` AS `exercise_types_other`,`l`.`exercise_frequency` AS `exercise_frequency`,`l`.`sedentary_duration` AS `sedentary_duration`,`l`.`sedentary_activities` AS `sedentary_activities`,`l`.`sedentary_activities_other` AS `sedentary_activities_other`,`l`.`created_at` AS `created_at`,`l`.`updated_at` AS `updated_at` from (`t_survey_user` `u` left join `t_survey_lifestyle` `l` on((`u`.`id` = `l`.`user_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_survey_medical_history`
--

/*!50001 DROP VIEW IF EXISTS `v_survey_medical_history`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_survey_medical_history` AS select `u`.`real_name` AS `real_name`,`u`.`phone` AS `phone`,`m`.`id` AS `id`,`m`.`user_id` AS `user_id`,`m`.`has_hypertension` AS `has_hypertension`,`m`.`hypertension_years` AS `hypertension_years`,`m`.`hypertension_complication` AS `hypertension_complication`,`m`.`hypertension_complication_types` AS `hypertension_complication_types`,`m`.`hypertension_complication_other` AS `hypertension_complication_other`,`m`.`has_diabetes` AS `has_diabetes`,`m`.`diabetes_years` AS `diabetes_years`,`m`.`diabetes_complication` AS `diabetes_complication`,`m`.`diabetes_complication_types` AS `diabetes_complication_types`,`m`.`diabetes_complication_other` AS `diabetes_complication_other`,`m`.`hba1c_diabetes` AS `hba1c_diabetes`,`m`.`hba1c_years` AS `hba1c_years`,`m`.`hba1c_complication` AS `hba1c_complication`,`m`.`hba1c_complication_types` AS `hba1c_complication_types`,`m`.`hba1c_complication_other` AS `hba1c_complication_other`,`m`.`has_hyperlipidemia` AS `has_hyperlipidemia`,`m`.`hyperlipidemia_years` AS `hyperlipidemia_years`,`m`.`hyperlipidemia_complication` AS `hyperlipidemia_complication`,`m`.`hyperlipidemia_complication_types` AS `hyperlipidemia_complication_types`,`m`.`hyperlipidemia_complication_other` AS `hyperlipidemia_complication_other`,`m`.`has_highland_diseases` AS `has_highland_diseases`,`m`.`highland_diseases` AS `highland_diseases`,`m`.`highland_diseases_other` AS `highland_diseases_other`,`m`.`highland_treatment_status` AS `highland_treatment_status`,`m`.`long_term_medications` AS `long_term_medications`,`m`.`long_term_medications_other` AS `long_term_medications_other`,`m`.`analgesic_type` AS `analgesic_type`,`m`.`central_analgesics` AS `central_analgesics`,`m`.`central_analgesics_other` AS `central_analgesics_other`,`m`.`antipyretic_analgesics` AS `antipyretic_analgesics`,`m`.`antipyretic_analgesics_other` AS `antipyretic_analgesics_other`,`m`.`chronic_control_measures` AS `chronic_control_measures`,`m`.`created_at` AS `created_at`,`m`.`updated_at` AS `updated_at` from (`t_survey_user` `u` left join `t_survey_medical_history` `m` on((`u`.`id` = `m`.`user_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_survey_social_relationship`
--

/*!50001 DROP VIEW IF EXISTS `v_survey_social_relationship`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_survey_social_relationship` AS select `u`.`real_name` AS `real_name`,`u`.`phone` AS `phone`,`s`.`id` AS `id`,`s`.`user_id` AS `user_id`,`s`.`father_status` AS `father_status`,`s`.`father_alive_age` AS `father_alive_age`,`s`.`father_death_age` AS `father_death_age`,`s`.`father_death_cause` AS `father_death_cause`,`s`.`mother_status` AS `mother_status`,`s`.`mother_alive_age` AS `mother_alive_age`,`s`.`mother_death_age` AS `mother_death_age`,`s`.`mother_death_cause` AS `mother_death_cause`,`s`.`created_at` AS `created_at`,`s`.`updated_at` AS `updated_at` from (`t_survey_user` `u` left join `t_survey_social_relationship` `s` on((`u`.`id` = `s`.`user_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-12-03 21:45:49
