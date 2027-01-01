-- 数据库为 seek_world_server_writing

BEGIN;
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
                             create_time jsonb NOT NULL,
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


-- 自动增加文章计数
CREATE OR REPLACE FUNCTION fn_auto_increase_writing_count() RETURNS TRIGGER AS $$ BEGIN
    insert into t_question_writing_count (question_id,writing_count) VALUES (NEW.question_id,1) ON CONFLICT (question_id) DO
UPDATE SET writing_count = t_question_writing_count.writing_count + 1;
insert into t_user_writing_count (user_id,writing_count) VALUES (NEW.user_id,1) ON CONFLICT (user_id) DO
UPDATE SET writing_count = t_user_writing_count.writing_count + 1;
RETURN NEW; END; $$ LANGUAGE plpgsql;
CREATE OR REPLACE TRIGGER trg_t_writing_count_increase AFTER INSERT ON t_writing FOR EACH ROW EXECUTE FUNCTION fn_auto_increase_writing_count();

-- 自动减少文章计数
CREATE OR REPLACE FUNCTION fn_auto_decrease_writing_count() RETURNS TRIGGER AS $$ BEGIN
    IF OLD.is_delete=false AND NEW.is_delete=true then
UPDATE t_question_writing_count SET writing_count = writing_count - 1 where question_id=NEW.question_id;
UPDATE t_user_writing_count SET writing_count = writing_count - 1 where user_id=NEW.user_id;
END IF ;
RETURN NEW; END; $$ LANGUAGE plpgsql;
CREATE OR REPLACE TRIGGER trg_t_writing_count_decrease AFTER UPDATE OF is_delete ON t_writing FOR EACH ROW EXECUTE FUNCTION fn_auto_decrease_writing_count();

COMMIT;