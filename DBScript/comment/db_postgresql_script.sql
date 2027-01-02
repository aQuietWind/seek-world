-- 数据库为 seek_world_server_comment

BEGIN;

-- 一级评论表
drop table if exists "t_comment_first";
CREATE TABLE t_comment_first (
                                 first_comment_id bigint PRIMARY KEY,
                                 target_id bigint NOT NULL,
                                 user_id bigint NOT NULL,
                                 comment_text text NOT NULL default '',
                                 image_url varchar(100),
                                 type int NOT NULL,
                                 second_comment_count int NOT NULL DEFAULT 0,
                                 like_count int NOT NULL DEFAULT 0,
                                 create_time timestamptz NOT NULL DEFAULT now(),
                                 is_delete boolean NOT NULL DEFAULT false
);
create index "idx_comment_target_id" on t_comment_first (target_id);
create index "idx_comment_user_id" on t_comment_first (user_id);
create index "idx_comment_second_count" on t_comment_first (second_comment_count);
create index "idx_comment_like_count" on t_comment_first (like_count);
create index "idx_comment_create_time" on t_comment_first (create_time);

-- 二级评论表
drop table if exists t_comment_second;
CREATE TABLE t_comment_second (
                                  second_comment_id bigint PRIMARY KEY,
                                  first_comment_id bigint NOT NULL,
                                  user_id bigint NOT NULL,
                                  comment_text text NOT NULL default '',
                                  image_url varchar(100),
                                  like_count int NOT NULL DEFAULT 0,
                                  create_time timestamptz NOT NULL DEFAULT now(),
                                  is_delete boolean NOT NULL DEFAULT false
);
create index "idx_comment_second_first_id" on t_comment_second (first_comment_id);
create index "idx_comment_second_user_id" on t_comment_second (user_id);
create index "idx_comment_second_like_count" on t_comment_second (like_count);
create index "idx_comment_second_create_time" on t_comment_second (create_time);

-- 自动增加文章一级评论的二级评论计数
CREATE OR REPLACE FUNCTION fn_auto_increase_comment_second_count() RETURNS TRIGGER AS $$ BEGIN
UPDATE t_comment_first SET second_comment_count= second_comment_count + 1 where first_comment_id=NEW.first_comment_id;
RETURN NEW; END; $$ LANGUAGE plpgsql;
CREATE OR REPLACE TRIGGER trg_t_comment_second_count_increase AFTER INSERT ON t_comment_second FOR EACH ROW EXECUTE FUNCTION fn_auto_increase_comment_second_count();

-- 自动减少文章一级评论的二级评论计数
CREATE OR REPLACE FUNCTION fn_auto_decrease_comment_second_count() RETURNS TRIGGER AS $$ BEGIN
    IF OLD.is_delete=false AND NEW.is_delete=true then
UPDATE t_comment_first SET second_comment_count= second_comment_count - 1 where first_comment_id=NEW.first_comment_id;
END IF ;
RETURN NEW; END; $$ LANGUAGE plpgsql;
CREATE OR REPLACE TRIGGER trg_t_comment_second_count_decrease AFTER UPDATE OF is_delete ON t_comment_second FOR EACH ROW EXECUTE FUNCTION fn_auto_decrease_comment_second_count();

COMMIT;

