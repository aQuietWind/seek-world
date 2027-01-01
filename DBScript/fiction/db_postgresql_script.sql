-- 数据库为 seek_world_server_fiction

BEGIN;

-- 小说信息表
drop table if exists "t_fiction";
CREATE TABLE "t_fiction" (
                             fiction_id bigint PRIMARY KEY,
                             user_id bigint NOT NULL,
                             fiction_name varchar(40) NOT NULL ,
                             fiction_introduce varchar(300) NOT NULL ,
                             image_url varchar(100),
                             topic jsonb,
                             soccer numeric(10,1) DEFAULT 0.0,
                             chapter_count int NOT NULL DEFAULT 0,
                             word_count bigint NOT NULL DEFAULT 0,
                             check_state int NOT NULL DEFAULT 0,
                             last_update_time timestamptz NOT NULL DEFAULT NOW() ,
                             create_time timestamptz NOT NULL DEFAULT NOW() ,
                             is_delete boolean NOT NULL DEFAULT false
);
create index "idx_user_id" on "t_fiction" (user_id);

-- 小说章节信息表
drop table if exists "t_fiction_chapter";
CREATE TABLE "t_fiction_chapter" (
                                     chapter_id bigint PRIMARY KEY,
                                     fiction_id bigint NOT NULL ,
                                     chapter_title varchar(40) NOT NULL ,
                                     chapter_text text NOT NULL ,
                                     word_count bigint NOT NULL DEFAULT 0,
                                     check_state int NOT NULL DEFAULT 0,
                                     create_time timestamptz NOT NULL DEFAULT NOW() ,
                                     is_delete boolean NOT NULL DEFAULT false
);
create index "idx_fiction_id" on "t_fiction_chapter" (fiction_id);

-- 用户的小说计数表
drop table if exists "t_user_fiction_count";
CREATE TABLE "t_user_fiction_count" (
                                        user_id bigint PRIMARY KEY,
                                        fiction_count int NOT NULL DEFAULT 0
);

-- 自动增加小说计数
CREATE OR REPLACE FUNCTION fn_auto_increase_fiction_count() RETURNS TRIGGER AS $$ BEGIN
    insert into t_user_fiction_count (user_id,fiction_count) VALUES (NEW.user_id,1) ON CONFLICT (user_id) DO
UPDATE SET fiction_count = t_user_fiction_count.fiction_count + 1;
RETURN NEW; END; $$ LANGUAGE plpgsql;
CREATE OR REPLACE TRIGGER trg_t_fiction_count_increase AFTER INSERT ON t_fiction FOR EACH ROW EXECUTE FUNCTION fn_auto_increase_fiction_count();

-- 自动减少小说计数
CREATE OR REPLACE FUNCTION fn_auto_decrease_fiction_count() RETURNS TRIGGER AS $$ BEGIN
    IF OLD.is_delete=false AND NEW.is_delete=true then
UPDATE t_user_fiction_count SET fiction_count = fiction_count - 1 where user_id=NEW.user_id AND fiction_count>0;
END IF ;
RETURN NEW; END; $$ LANGUAGE plpgsql;
CREATE OR REPLACE TRIGGER trg_t_fiction_count_decrease AFTER UPDATE OF is_delete ON t_fiction FOR EACH ROW EXECUTE FUNCTION fn_auto_decrease_fiction_count();

-- 自动增加小说章节和字数计数
CREATE OR REPLACE FUNCTION fn_auto_increase_fiction_chapter_count() RETURNS TRIGGER AS $$ BEGIN
UPDATE t_fiction SET chapter_count=chapter_count+1,word_count=word_count+NEW.word_count,last_update_time=NOW() where fiction_id=NEW.fiction_id AND is_delete=false;
RETURN NEW; END; $$ LANGUAGE plpgsql;
CREATE OR REPLACE TRIGGER trg_t_fiction_chapter_count_increase AFTER INSERT ON t_fiction_chapter FOR EACH ROW EXECUTE FUNCTION fn_auto_increase_fiction_chapter_count();

-- 自动减少小说章节和字数计数
CREATE OR REPLACE FUNCTION fn_auto_decrease_fiction_chapter_count() RETURNS TRIGGER AS $$ BEGIN
    IF OLD.is_delete=false AND NEW.is_delete=true then
UPDATE t_fiction SET chapter_count=chapter_count-1,word_count=word_count-NEW.word_count where fiction_id=NEW.fiction_id AND chapter_count>0 AND is_delete=false;
END IF ;
RETURN NEW; END; $$ LANGUAGE plpgsql;
CREATE OR REPLACE TRIGGER trg_t_fiction_chapter_count_decrease AFTER UPDATE OF is_delete ON t_fiction_chapter FOR EACH ROW EXECUTE FUNCTION fn_auto_decrease_fiction_chapter_count();

-- 自动删除小说章节
CREATE OR REPLACE FUNCTION fn_auto_delete_fiction_chapter() RETURNS TRIGGER AS $$ BEGIN
    IF OLD.is_delete=false AND NEW.is_delete=true then
UPDATE t_fiction_chapter SET is_delete=true where fiction_id=NEW.fiction_id;
END IF ;
RETURN NEW; END; $$ LANGUAGE plpgsql;
CREATE OR REPLACE TRIGGER trg_t_fiction_chapter_count_delete AFTER UPDATE OF is_delete ON t_fiction FOR EACH ROW EXECUTE FUNCTION fn_auto_delete_fiction_chapter();


COMMIT;
