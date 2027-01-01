-- 数据库为 seek_world_server_comment

BEGIN;

-- 文章一级评论表
drop table if exists "t_comment_writing_first";
CREATE TABLE "t_comment_writing_first" (
                                           comment_id bigint PRIMARY KEY,
                                           writing_id bigint NOT NULL,
                                           user_id bigint NOT NULL,
                                           comment_text text NOT NULL default '',
                                           image_url varchar(100),
                                           check_state int NOT NULL DEFAULT 0,
                                           create_time timestamptz NOT NULL DEFAULT now(),
                                           is_delete boolean NOT NULL DEFAULT false
);
create index "idx_first_writing_id" on "t_comment_writing_first" (writing_id);
create index "idx_first_writing_user_id" on "t_comment_writing_first" (user_id);
create index "idx_first_writing_create_time" on "t_comment_writing_first" (create_time);

-- 文章二级评论表
drop table if exists "t_comment_writing_second";
CREATE TABLE "t_comment_writing_second" (
                                            comment_id bigint PRIMARY KEY,
                                            first_comment_id bigint NOT NULL,
                                            user_id bigint NOT NULL,
                                            comment_text text NOT NULL default '',
                                            image_url varchar(100),
                                            check_state int NOT NULL DEFAULT 0,
                                            create_time timestamptz NOT NULL DEFAULT now(),
                                            is_delete boolean NOT NULL DEFAULT false
);
create index "idx_second_writing_first_id" on "t_comment_writing_second" (first_comment_id);
create index "idx_second_writing_user_id" on "t_comment_writing_second" (user_id);
create index "idx_second_writing_create_time" on "t_comment_writing_second" (create_time);

-- 小说评论表
drop table if exists "t_comment_fiction";
CREATE TABLE "t_comment_fiction" (
                                     comment_id bigint PRIMARY KEY,
                                     fiction_id bigint NOT NULL,
                                     user_id bigint NOT NULL,
                                     comment_text text NOT NULL default '',
                                     image_url varchar(100),
                                     check_state int NOT NULL DEFAULT 0,
                                     create_time timestamptz NOT NULL DEFAULT now(),
                                     is_delete boolean NOT NULL DEFAULT false
);
create index "idx_fiction_id" on "t_comment_fiction" (fiction_id);
create index "idx_fiction_user_id" on "t_comment_fiction" (user_id);
create index "idx_fiction_create_time" on "t_comment_fiction" (create_time);

-- 小说章节评论表
drop table if exists "t_comment_fiction_chapter";
CREATE TABLE "t_comment_fiction_chapter" (
                                             comment_id bigint PRIMARY KEY,
                                             chapter_id bigint NOT NULL,
                                             user_id bigint NOT NULL,
                                             comment_text text NOT NULL default '',
                                             image_url varchar(100),
                                             check_state int NOT NULL DEFAULT 0,
                                             create_time timestamptz NOT NULL DEFAULT now(),
                                             is_delete boolean NOT NULL DEFAULT false
);
create index "idx_fiction_chapter_first_id" on "t_comment_fiction_chapter" (chapter_id);
create index "idx_fiction_chapter_user_id" on "t_comment_fiction_chapter" (user_id);
create index "idx_fiction_chapter_create_time" on "t_comment_fiction_chapter" (create_time);

-- 故事系列评论表
drop table if exists "t_comment_story_series";
CREATE TABLE "t_comment_story_series" (
                                          comment_id bigint PRIMARY KEY,
                                          series_id bigint NOT NULL,
                                          user_id bigint NOT NULL,
                                          comment_text text NOT NULL default '',
                                          image_url varchar(100),
                                          check_state int NOT NULL DEFAULT 0,
                                          create_time timestamptz NOT NULL DEFAULT now(),
                                          is_delete boolean NOT NULL DEFAULT false
);
create index "idx_story_series_id" on "t_comment_story_series" (series_id);
create index "idx_story_series_user_id" on "t_comment_story_series" (user_id);
create index "idx_story_series_create_time" on "t_comment_story_series" (create_time);

-- 故事评论表
drop table if exists "t_comment_story";
CREATE TABLE "t_comment_story" (
                                   comment_id bigint PRIMARY KEY,
                                   story_id bigint NOT NULL,
                                   user_id bigint NOT NULL,
                                   comment_text text NOT NULL default '',
                                   image_url varchar(100),
                                   check_state int NOT NULL DEFAULT 0,
                                   create_time timestamptz NOT NULL DEFAULT now(),
                                   is_delete boolean NOT NULL DEFAULT false
);
create index "idx_story_first_id" on "t_comment_story" (story_id);
create index "idx_story_user_id" on "t_comment_story" (user_id);
create index "idx_story_create_time" on "t_comment_story" (create_time);

-- 分享评论表
drop table if exists "t_comment_share";
CREATE TABLE "t_comment_share" (
                                   comment_id bigint PRIMARY KEY,
                                   share_id bigint NOT NULL,
                                   user_id bigint NOT NULL,
                                   comment_text text NOT NULL default '',
                                   image_url varchar(100),
                                   check_state int NOT NULL DEFAULT 0,
                                   create_time timestamptz NOT NULL DEFAULT now(),
                                   is_delete boolean NOT NULL DEFAULT false
);
create index "idx_share_first_id" on "t_comment_share" (share_id);
create index "idx_share_user_id" on "t_comment_share" (user_id);
create index "idx_share_create_time" on "t_comment_share" (create_time);



-- 文章的一级评论计数表
drop table if exists t_comment_writing_first_count;
CREATE TABLE t_comment_writing_first_count (
                                               writing_id bigint PRIMARY KEY,
                                               comment_count int NOT NULL DEFAULT 0
);

-- 文章一级评论的二级评论计数表
drop table if exists t_comment_writing_second_count;
CREATE TABLE t_comment_writing_second_count (
                                                first_comment_id bigint PRIMARY KEY,
                                                comment_count int NOT NULL DEFAULT 0
);

-- 小说的评论计数表
drop table if exists t_comment_fiction_count;
CREATE TABLE t_comment_fiction_count (
                                         fiction_id bigint PRIMARY KEY,
                                         comment_count int NOT NULL DEFAULT 0
);

-- 小说章节的评论计数表
drop table if exists t_comment_fiction_chapter_count;
CREATE TABLE t_comment_fiction_chapter_count (
                                                 fiction_chapter_id bigint PRIMARY KEY,
                                                 comment_count int NOT NULL DEFAULT 0
);

-- 故事系列的评论计数表
drop table if exists t_comment_story_series_count;
CREATE TABLE t_comment_story_series_count (
                                              series_id bigint PRIMARY KEY,
                                              comment_count int NOT NULL DEFAULT 0
);

-- 故事的评论计数表
drop table if exists t_comment_story_count;
CREATE TABLE t_comment_story_count (
                                       story_id bigint PRIMARY KEY,
                                       comment_count int NOT NULL DEFAULT 0
);

-- 分享的评论计数表
drop table if exists t_comment_share_count;
CREATE TABLE t_comment_share_count (
                                       share_id bigint PRIMARY KEY,
                                       comment_count int NOT NULL DEFAULT 0
);


-- 自动增加文章一级评论计数
CREATE OR REPLACE FUNCTION fn_auto_increase_comment_writing_first_count() RETURNS TRIGGER AS $$ BEGIN
    insert into t_comment_writing_first_count (writing_id,comment_count) VALUES (NEW.writing_id,1) ON CONFLICT (writing_id) DO
UPDATE SET comment_count = comment_count + 1;
RETURN NEW; END; $$ LANGUAGE plpgsql;
CREATE OR REPLACE TRIGGER trg_t_comment_writing_first_count_increase AFTER INSERT ON t_comment_writing_first FOR EACH ROW EXECUTE FUNCTION fn_auto_increase_comment_writing_first_count();
-- 自动减少文章一级评论计数
CREATE OR REPLACE FUNCTION fn_auto_decrease_comment_writing_first_count() RETURNS TRIGGER AS $$ BEGIN
    IF OLD.is_delete=false AND NEW.is_delete=true then
UPDATE t_comment_writing_first_count SET comment_count= comment_count - 1 where writing_id=NEW.writing_id;
END IF ;
RETURN NEW; END; $$ LANGUAGE plpgsql;
CREATE OR REPLACE TRIGGER trg_t_comment_writing_first_count_decrease AFTER UPDATE OF is_delete ON t_comment_writing_first FOR EACH ROW EXECUTE FUNCTION fn_auto_decrease_comment_writing_first_count();



-- 自动增加文章一级评论的二级评论计数
CREATE OR REPLACE FUNCTION fn_auto_increase_comment_writing_second_count() RETURNS TRIGGER AS $$ BEGIN
    insert into t_comment_writing_second_count (first_comment_id,comment_count) VALUES (NEW.first_comment_id,1) ON CONFLICT (first_comment_id) DO
UPDATE SET comment_count = comment_count + 1;
RETURN NEW; END; $$ LANGUAGE plpgsql;
CREATE OR REPLACE TRIGGER trg_t_comment_writing_second_count_increase AFTER INSERT ON t_comment_writing_second FOR EACH ROW EXECUTE FUNCTION fn_auto_increase_comment_writing_second_count();
-- 自动减少文章一级评论的二级评论计数
CREATE OR REPLACE FUNCTION fn_auto_decrease_comment_writing_second_count() RETURNS TRIGGER AS $$ BEGIN
    IF OLD.is_delete=false AND NEW.is_delete=true then
UPDATE t_comment_writing_second_count SET comment_count= comment_count - 1 where first_comment_id=NEW.first_comment_id;
END IF ;
RETURN NEW; END; $$ LANGUAGE plpgsql;
CREATE OR REPLACE TRIGGER trg_t_comment_writing_second_count_decrease AFTER UPDATE OF is_delete ON t_comment_writing_second FOR EACH ROW EXECUTE FUNCTION fn_auto_decrease_comment_writing_second_count();



-- 自动增加小说评论计数
CREATE OR REPLACE FUNCTION fn_auto_increase_comment_fiction_count() RETURNS TRIGGER AS $$ BEGIN
    insert into t_comment_fiction_count (fiction_id,comment_count) VALUES (NEW.fiction_id,1) ON CONFLICT (fiction_id) DO
UPDATE SET comment_count = comment_count + 1;
RETURN NEW; END; $$ LANGUAGE plpgsql;
CREATE OR REPLACE TRIGGER trg_t_comment_fiction_count_increase AFTER INSERT ON t_comment_fiction FOR EACH ROW EXECUTE FUNCTION fn_auto_increase_comment_fiction_count();
-- 自动减少小说评论计数
CREATE OR REPLACE FUNCTION fn_auto_decrease_comment_fiction_count() RETURNS TRIGGER AS $$ BEGIN
    IF OLD.is_delete=false AND NEW.is_delete=true then
UPDATE t_comment_fiction_count SET comment_count= comment_count - 1 where fiction_id=NEW.fiction_id;
END IF ;
RETURN NEW; END; $$ LANGUAGE plpgsql;
CREATE OR REPLACE TRIGGER trg_t_comment_fiction_count_decrease AFTER UPDATE OF is_delete ON t_comment_fiction FOR EACH ROW EXECUTE FUNCTION fn_auto_decrease_comment_fiction_count();



-- 自动增加小说章节评论计数
CREATE OR REPLACE FUNCTION fn_auto_increase_comment_fiction_chapter_count() RETURNS TRIGGER AS $$ BEGIN
    insert into t_comment_fiction_chapter_count (fiction_chapter_id,comment_count) VALUES (NEW.chapter_id,1) ON CONFLICT (fiction_chapter_id) DO
UPDATE SET comment_count = comment_count + 1;
RETURN NEW; END; $$ LANGUAGE plpgsql;
CREATE OR REPLACE TRIGGER trg_t_comment_fiction_chapter_count_increase AFTER INSERT ON t_comment_fiction_chapter FOR EACH ROW EXECUTE FUNCTION fn_auto_increase_comment_fiction_chapter_count();
-- 自动减少小说章节评论计数
CREATE OR REPLACE FUNCTION fn_auto_decrease_comment_fiction_chapter_count() RETURNS TRIGGER AS $$ BEGIN
    IF OLD.is_delete=false AND NEW.is_delete=true then
UPDATE t_comment_fiction_chapter_count SET comment_count= comment_count - 1 where fiction_chapter_id=NEW.chapter_id;
END IF ;
RETURN NEW; END; $$ LANGUAGE plpgsql;
CREATE OR REPLACE TRIGGER trg_t_comment_fiction_chapter_count_decrease AFTER UPDATE OF is_delete ON t_comment_fiction_chapter FOR EACH ROW EXECUTE FUNCTION fn_auto_decrease_comment_fiction_chapter_count();



-- 自动增加故事系列评论计数
CREATE OR REPLACE FUNCTION fn_auto_increase_comment_story_series_count() RETURNS TRIGGER AS $$ BEGIN
    insert into t_comment_story_series_count (series_id,comment_count) VALUES (NEW.series_id,1) ON CONFLICT (series_id) DO
UPDATE SET comment_count = comment_count + 1;
RETURN NEW; END; $$ LANGUAGE plpgsql;
CREATE OR REPLACE TRIGGER trg_t_comment_story_series_count_increase AFTER INSERT ON t_comment_story_series FOR EACH ROW EXECUTE FUNCTION fn_auto_increase_comment_story_series_count();
-- 自动减少故事系列评论计数
CREATE OR REPLACE FUNCTION fn_auto_decrease_comment_story_series_count() RETURNS TRIGGER AS $$ BEGIN
    IF OLD.is_delete=false AND NEW.is_delete=true then
UPDATE t_comment_story_series_count SET comment_count= comment_count - 1 where series_id=NEW.series_id;
END IF ;
RETURN NEW; END; $$ LANGUAGE plpgsql;
CREATE OR REPLACE TRIGGER trg_t_comment_story_series_count_decrease AFTER UPDATE OF is_delete ON t_comment_story_series FOR EACH ROW EXECUTE FUNCTION fn_auto_decrease_comment_story_series_count();



-- 自动增加故事评论计数
CREATE OR REPLACE FUNCTION fn_auto_increase_comment_story_count() RETURNS TRIGGER AS $$ BEGIN
    insert into t_comment_story_count (story_id,comment_count) VALUES (NEW.story_id,1) ON CONFLICT (story_id) DO
UPDATE SET comment_count = comment_count + 1;
RETURN NEW; END; $$ LANGUAGE plpgsql;
CREATE OR REPLACE TRIGGER trg_t_comment_story_count_increase AFTER INSERT ON t_comment_story FOR EACH ROW EXECUTE FUNCTION fn_auto_increase_comment_story_count();
-- 自动减少故事评论计数
CREATE OR REPLACE FUNCTION fn_auto_decrease_comment_story_count() RETURNS TRIGGER AS $$ BEGIN
    IF OLD.is_delete=false AND NEW.is_delete=true then
UPDATE t_comment_story_count SET comment_count= comment_count - 1 where story_id=NEW.story_id;
END IF ;
RETURN NEW; END; $$ LANGUAGE plpgsql;
CREATE OR REPLACE TRIGGER trg_t_comment_story_count_decrease AFTER UPDATE OF is_delete ON t_comment_story FOR EACH ROW EXECUTE FUNCTION fn_auto_decrease_comment_story_count();



-- 自动增加分享评论计数
CREATE OR REPLACE FUNCTION fn_auto_increase_comment_share_count() RETURNS TRIGGER AS $$ BEGIN
    insert into t_comment_share_count (share_id,comment_count) VALUES (NEW.share_id,1) ON CONFLICT (share_id) DO
UPDATE SET comment_count = comment_count + 1;
RETURN NEW; END; $$ LANGUAGE plpgsql;
CREATE OR REPLACE TRIGGER trg_t_comment_share_count_increase AFTER INSERT ON t_comment_share FOR EACH ROW EXECUTE FUNCTION fn_auto_increase_comment_share_count();
-- 自动减少分享评论计数
CREATE OR REPLACE FUNCTION fn_auto_decrease_comment_share_count() RETURNS TRIGGER AS $$ BEGIN
    IF OLD.is_delete=false AND NEW.is_delete=true then
UPDATE t_comment_share_count SET comment_count= comment_count - 1 where share_id=NEW.share_id;
END IF ;
RETURN NEW; END; $$ LANGUAGE plpgsql;
CREATE OR REPLACE TRIGGER trg_t_comment_share_count_decrease AFTER UPDATE OF is_delete ON t_comment_share FOR EACH ROW EXECUTE FUNCTION fn_auto_decrease_comment_share_count();

COMMIT;

