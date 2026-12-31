-- 数据库为 seek_world_server_question

-- 提问信息表
drop table if exists "t_question";
CREATE TABLE "t_question" (
                              question_id bigint PRIMARY KEY,
                              user_id varchar(20) NOT NULL,
                              question_title varchar(40) NOT NULL ,
                              question_text text NOT NULL,
                              image_url_json jsonb,
                              image_count int NOT NULL DEFAULT 0,
                              topic jsonb,
                              check_state int NOT NULL DEFAULT 0,
                              create_time timestamptz NOT NULL DEFAULT now(),
                              is_delete boolean NOT NULL DEFAULT false
);
create index "idx_user_id" on "t_question" (user_id);
create index "idx_create_time" on "t_question" (create_time);

-- 提问计数表
drop table if exists "t_question_count";
CREATE TABLE "t_question_count" (
                                    user_id bigint PRIMARY KEY,
                                    question_count int NOT NULL DEFAULT 0
);