-- 数据库为 seek_world_server_writing

-- 文章信息表
drop table if exists "t_writing";
CREATE TABLE "t_writing" (
                             writing_id bigint PRIMARY KEY,
                             question_id bigint NOT NULL ,
                             user_id bigint NOT NULL,
                             question_title varchar(40) NOT NULL ,
                             writing_text_prior varchar(40) NOT NULL ,
                             writing_text jsonb NOT NULL,
                             image_url_json jsonb,
                             image_count int NOT NULL DEFAULT 0,
                             topic jsonb,
                             check_state int NOT NULL DEFAULT 0,
                             create_time jsonb NOT NULL DEFAULT now(),
                             is_delete boolean NOT NULL DEFAULT false
);
create index "idx_question" on "t_writing" (question_id);
create index "idx_user_id" on "t_writing" (user_id);

-- 提问的文章计数表
drop table if exists "t_question_writing_count";
CREATE TABLE "t_question_writing_count" (
                                            question_id bigint PRIMARY KEY,
                                            writing_count int NOT NULL DEFAULT 0
);
-- 用户的文章计数表
drop table if exists "t_user_writing_count";
CREATE TABLE "t_user_writing_count" (
                                        user_id bigint PRIMARY KEY,
                                        writing_count int NOT NULL DEFAULT 0
);