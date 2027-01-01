-- 数据库为 seek_world_server_question

BEGIN;

-- 提问信息表
drop table if exists "t_question";
CREATE TABLE "t_question" (
                              question_id bigint PRIMARY KEY,
                              user_id bigint NOT NULL,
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

-- 用户提问计数表
drop table if exists t_user_question_count;
CREATE TABLE t_user_question_count (
                                       user_id bigint PRIMARY KEY,
                                       question_count int NOT NULL DEFAULT 0
);

-- 自动增加提问计数
CREATE OR REPLACE FUNCTION fn_auto_increase_question_count() RETURNS TRIGGER AS $$ BEGIN
    insert into t_user_question_count (user_id,question_count) VALUES (NEW.user_id,1) ON CONFLICT (user_id) DO
UPDATE SET question_count = t_user_question_count.question_count + 1;
RETURN NEW; END; $$ LANGUAGE plpgsql;
CREATE OR REPLACE TRIGGER trg_t_question_count_increase AFTER INSERT ON t_question FOR EACH ROW EXECUTE FUNCTION fn_auto_increase_question_count();

-- 自动减少提问计数
CREATE OR REPLACE FUNCTION fn_auto_decrease_question_count() RETURNS TRIGGER AS $$ BEGIN
    IF OLD.is_delete=false AND NEW.is_delete=true then
UPDATE t_user_question_count SET question_count = t_user_question_count.question_count - 1 where user_id=NEW.user_id;
END IF ;
RETURN NEW; END; $$ LANGUAGE plpgsql;
CREATE OR REPLACE TRIGGER trg_t_question_count_decrease AFTER UPDATE OF is_delete ON t_question FOR EACH ROW EXECUTE FUNCTION fn_auto_decrease_question_count();

COMMIT ;
