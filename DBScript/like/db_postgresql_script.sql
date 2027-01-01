-- 数据库为 seek_world_server_like


BEGIN;

-- 提问点赞表
drop table if exists "t_like_question";
CREATE TABLE "t_like_question" (
                                   id bigserial PRIMARY KEY, -- 新增自增主键，业务联合唯一
                                   question_id bigint NOT NULL ,
                                   user_id bigint NOT NULL,
                                   last_like_time timestamptz NOT NULL DEFAULT now(),
                                   is_like boolean NOT NULL DEFAULT true,
    -- 联合唯一约束：同一个用户 + 同一个问题只能一条
                                   CONSTRAINT uk_question_user UNIQUE (question_id, user_id)
);

-- 提问点赞计数表
drop table if exists t_like_question_count;
CREATE TABLE t_like_question_count (
                                       question_id bigint PRIMARY KEY,
                                       like_count int NOT NULL DEFAULT 0
);

-- 用户的提问点赞计数表
drop table if exists t_like_question_user_count;
CREATE TABLE t_like_question_user_count (
                                            user_id bigint PRIMARY KEY,
                                            like_count int NOT NULL DEFAULT 0
);


-- 自动增加提问点赞计数
CREATE OR REPLACE FUNCTION fn_auto_increase_like_question_count() RETURNS TRIGGER AS $$ BEGIN
    IF (OLD.is_like=false or OLD IS NULL) AND NEW.is_like=true then
        insert into t_like_question_count (question_id,like_count) VALUES (NEW.question_id,1) ON CONFLICT (question_id) DO UPDATE SET like_count = like_count + 1;
insert into t_like_question_user_count (user_id,like_count) VALUES (NEW.user_id,1) ON CONFLICT (user_id) DO UPDATE SET like_count = like_count + 1;
END IF;
RETURN NEW; END; $$ LANGUAGE plpgsql;
CREATE OR REPLACE TRIGGER trg_t_like_question_count_increase AFTER INSERT OR UPDATE OF is_like ON t_like_question FOR EACH ROW EXECUTE FUNCTION fn_auto_increase_like_question_count();

-- 自动减少提问点赞计数
CREATE OR REPLACE FUNCTION fn_auto_decrease_like_question_count() RETURNS TRIGGER AS $$ BEGIN
    IF OLD.is_like=true AND NEW.is_like=false then
UPDATE t_like_question_count SET like_count = like_count - 1 where question_id=NEW.question_id AND like_count>0;
UPDATE t_like_question_user_count SET like_count = like_count - 1 where user_id=NEW.user_id AND like_count>0;
END IF ;
RETURN NEW; END; $$ LANGUAGE plpgsql;
CREATE OR REPLACE TRIGGER trg_t_like_question_count_decrease AFTER UPDATE OF is_like ON t_like_question FOR EACH ROW EXECUTE FUNCTION fn_auto_decrease_like_question_count();




-- 文章点赞表
drop table if exists "t_like_writing";
CREATE TABLE "t_like_writing" (
                                  id bigserial PRIMARY KEY, -- 新增自增主键，业务联合唯一
                                  writing_id bigint NOT NULL ,
                                  user_id bigint NOT NULL,
                                  last_like_time timestamptz NOT NULL DEFAULT now(),
                                  is_like boolean NOT NULL DEFAULT true,
    -- 联合唯一约束：同一个用户 + 同一个文章只能一条
                                  CONSTRAINT uk_writing_user UNIQUE (writing_id, user_id)
);

-- 文章点赞计数表
drop table if exists t_like_writing_count;
CREATE TABLE t_like_writing_count (
                                      writing_id bigint PRIMARY KEY,
                                      like_count int NOT NULL DEFAULT 0
);

-- 用户的文章点赞计数表
drop table if exists t_like_writing_user_count;
CREATE TABLE t_like_writing_user_count (
                                           user_id bigint PRIMARY KEY,
                                           like_count int NOT NULL DEFAULT 0
);


-- 自动增加文章点赞计数
CREATE OR REPLACE FUNCTION fn_auto_increase_like_writing_count() RETURNS TRIGGER AS $$ BEGIN
    IF (OLD.is_like=false or OLD IS NULL) AND NEW.is_like=true then
        insert into t_like_writing_count (writing_id,like_count) VALUES (NEW.writing_id,1) ON CONFLICT (writing_id) DO UPDATE SET like_count = like_count + 1;
insert into t_like_writing_user_count (user_id,like_count) VALUES (NEW.user_id,1) ON CONFLICT (user_id) DO UPDATE SET like_count = like_count + 1;
END IF;
RETURN NEW; END; $$ LANGUAGE plpgsql;
CREATE OR REPLACE TRIGGER trg_t_like_writing_count_increase AFTER INSERT OR UPDATE OF is_like ON t_like_writing FOR EACH ROW EXECUTE FUNCTION fn_auto_increase_like_writing_count();

-- 自动减少文章点赞计数
CREATE OR REPLACE FUNCTION fn_auto_decrease_like_writing_count() RETURNS TRIGGER AS $$ BEGIN
    IF OLD.is_like=true AND NEW.is_like=false then
UPDATE t_like_writing_count SET like_count = like_count - 1 where writing_id=NEW.writing_id AND like_count>0;
UPDATE t_like_writing_user_count SET like_count = like_count - 1 where user_id=NEW.user_id AND like_count>0;
END IF ;
RETURN NEW; END; $$ LANGUAGE plpgsql;
CREATE OR REPLACE TRIGGER trg_t_like_writing_count_decrease AFTER UPDATE OF is_like ON t_like_writing FOR EACH ROW EXECUTE FUNCTION fn_auto_decrease_like_writing_count();




-- 小说点赞表
drop table if exists "t_like_fiction";
CREATE TABLE "t_like_fiction" (
                                  id bigserial PRIMARY KEY, -- 新增自增主键，业务联合唯一
                                  fiction_id bigint NOT NULL ,
                                  user_id bigint NOT NULL,
                                  last_like_time timestamptz NOT NULL DEFAULT now(),
                                  is_like boolean NOT NULL DEFAULT true,
    -- 联合唯一约束：同一个用户 + 同一个小说只能一条
                                  CONSTRAINT uk_fiction_user UNIQUE (fiction_id, user_id)
);

-- 小说点赞计数表
drop table if exists t_like_fiction_count;
CREATE TABLE t_like_fiction_count (
                                      fiction_id bigint PRIMARY KEY,
                                      like_count int NOT NULL DEFAULT 0
);

-- 用户的小说点赞计数表
drop table if exists t_like_fiction_user_count;
CREATE TABLE t_like_fiction_user_count (
                                           user_id bigint PRIMARY KEY,
                                           like_count int NOT NULL DEFAULT 0
);


-- 自动增加小说点赞计数
CREATE OR REPLACE FUNCTION fn_auto_increase_like_fiction_count() RETURNS TRIGGER AS $$ BEGIN
    IF (OLD.is_like=false or OLD IS NULL) AND NEW.is_like=true then
        insert into t_like_fiction_count (fiction_id,like_count) VALUES (NEW.fiction_id,1) ON CONFLICT (fiction_id) DO UPDATE SET like_count = like_count + 1;
insert into t_like_fiction_user_count (user_id,like_count) VALUES (NEW.user_id,1) ON CONFLICT (user_id) DO UPDATE SET like_count = like_count + 1;
END IF;
RETURN NEW; END; $$ LANGUAGE plpgsql;
CREATE OR REPLACE TRIGGER trg_t_like_fiction_count_increase AFTER INSERT OR UPDATE OF is_like ON t_like_fiction FOR EACH ROW EXECUTE FUNCTION fn_auto_increase_like_fiction_count();

-- 自动减少小说点赞计数
CREATE OR REPLACE FUNCTION fn_auto_decrease_like_fiction_count() RETURNS TRIGGER AS $$ BEGIN
    IF OLD.is_like=true AND NEW.is_like=false then
UPDATE t_like_fiction_count SET like_count = like_count - 1 where fiction_id=NEW.fiction_id AND like_count>0;
UPDATE t_like_fiction_user_count SET like_count = like_count - 1 where user_id=NEW.user_id AND like_count>0;
END IF ;
RETURN NEW; END; $$ LANGUAGE plpgsql;
CREATE OR REPLACE TRIGGER trg_t_like_fiction_count_decrease AFTER UPDATE OF is_like ON t_like_fiction FOR EACH ROW EXECUTE FUNCTION fn_auto_decrease_like_fiction_count();




-- 小说章节点赞表
drop table if exists "t_like_fiction_chapter";
CREATE TABLE "t_like_fiction_chapter" (
                                          id bigserial PRIMARY KEY, -- 新增自增主键，业务联合唯一
                                          fiction_chapter_id bigint NOT NULL ,
                                          user_id bigint NOT NULL,
                                          last_like_time timestamptz NOT NULL DEFAULT now(),
                                          is_like boolean NOT NULL DEFAULT true,
    -- 联合唯一约束：同一个用户 + 同一个小说章节只能一条
                                          CONSTRAINT uk_chapter_user UNIQUE (fiction_chapter_id, user_id)
);

-- 小说章节点赞计数表
drop table if exists t_like_fiction_chapter_count;
CREATE TABLE t_like_fiction_chapter_count (
                                              fiction_chapter_id bigint PRIMARY KEY,
                                              like_count int NOT NULL DEFAULT 0
);

-- 用户的小说章节点赞计数表
drop table if exists t_like_fiction_chapter_user_count;
CREATE TABLE t_like_fiction_chapter_user_count (
                                                   user_id bigint PRIMARY KEY,
                                                   like_count int NOT NULL DEFAULT 0
);


-- 自动增加小说章节点赞计数
CREATE OR REPLACE FUNCTION fn_auto_increase_like_fiction_chapter_count() RETURNS TRIGGER AS $$ BEGIN
    IF (OLD.is_like=false or OLD IS NULL) AND NEW.is_like=true then
        insert into t_like_fiction_chapter_count (fiction_chapter_id,like_count) VALUES (NEW.fiction_chapter_id,1) ON CONFLICT (fiction_chapter_id) DO UPDATE SET like_count = like_count + 1;
insert into t_like_fiction_chapter_user_count (user_id,like_count) VALUES (NEW.user_id,1) ON CONFLICT (user_id) DO UPDATE SET like_count = like_count + 1;
END IF;
RETURN NEW; END; $$ LANGUAGE plpgsql;
CREATE OR REPLACE TRIGGER trg_t_like_fiction_chapter_count_increase AFTER INSERT OR UPDATE OF is_like ON t_like_fiction_chapter FOR EACH ROW EXECUTE FUNCTION fn_auto_increase_like_fiction_chapter_count();

-- 自动减少小说章节点赞计数
CREATE OR REPLACE FUNCTION fn_auto_decrease_like_fiction_chapter_count() RETURNS TRIGGER AS $$ BEGIN
    IF OLD.is_like=true AND NEW.is_like=false then
UPDATE t_like_fiction_chapter_count SET like_count = like_count - 1 where fiction_chapter_id=NEW.fiction_chapter_id AND like_count>0;
UPDATE t_like_fiction_chapter_user_count SET like_count = like_count - 1 where user_id=NEW.user_id AND like_count>0;
END IF ;
RETURN NEW; END; $$ LANGUAGE plpgsql;
CREATE OR REPLACE TRIGGER trg_t_like_fiction_chapter_count_decrease AFTER UPDATE OF is_like ON t_like_fiction_chapter FOR EACH ROW EXECUTE FUNCTION fn_auto_decrease_like_fiction_chapter_count();




-- 故事系列点赞表
drop table if exists "t_like_story_series";
CREATE TABLE "t_like_story_series" (
                                       id bigserial PRIMARY KEY, -- 新增自增主键，业务联合唯一
                                       series_id bigint NOT NULL ,
                                       user_id bigint NOT NULL,
                                       last_like_time timestamptz NOT NULL DEFAULT now(),
                                       is_like boolean NOT NULL DEFAULT true,
    -- 联合唯一约束：同一个用户 + 同一个故事系列只能一条
                                       CONSTRAINT uk_series_user UNIQUE (series_id, user_id)
);

-- 故事系列点赞计数表
drop table if exists t_like_story_series_count;
CREATE TABLE t_like_story_series_count (
                                           series_id bigint PRIMARY KEY,
                                           like_count int NOT NULL DEFAULT 0
);

-- 用户的故事系列点赞计数表
drop table if exists t_like_story_series_user_count;
CREATE TABLE t_like_story_series_user_count (
                                                user_id bigint PRIMARY KEY,
                                                like_count int NOT NULL DEFAULT 0
);


-- 自动增加故事系列点赞计数
CREATE OR REPLACE FUNCTION fn_auto_increase_like_story_series_count() RETURNS TRIGGER AS $$ BEGIN
    IF (OLD.is_like=false or OLD IS NULL) AND NEW.is_like=true then
        insert into t_like_story_series_count (series_id,like_count) VALUES (NEW.series_id,1) ON CONFLICT (series_id) DO UPDATE SET like_count = like_count + 1;
insert into t_like_story_series_user_count (user_id,like_count) VALUES (NEW.user_id,1) ON CONFLICT (user_id) DO UPDATE SET like_count = like_count + 1;
END IF;
RETURN NEW; END; $$ LANGUAGE plpgsql;
CREATE OR REPLACE TRIGGER trg_t_like_story_series_count_increase AFTER INSERT OR UPDATE OF is_like ON t_like_story_series FOR EACH ROW EXECUTE FUNCTION fn_auto_increase_like_story_series_count();

-- 自动减少故事系列点赞计数
CREATE OR REPLACE FUNCTION fn_auto_decrease_like_story_series_count() RETURNS TRIGGER AS $$ BEGIN
    IF OLD.is_like=true AND NEW.is_like=false then
UPDATE t_like_story_series_count SET like_count = like_count - 1 where series_id=NEW.series_id AND like_count>0;
UPDATE t_like_story_series_user_count SET like_count = like_count - 1 where user_id=NEW.user_id AND like_count>0;
END IF ;
RETURN NEW; END; $$ LANGUAGE plpgsql;
CREATE OR REPLACE TRIGGER trg_t_like_story_series_count_decrease AFTER UPDATE OF is_like ON t_like_story_series FOR EACH ROW EXECUTE FUNCTION fn_auto_decrease_like_story_series_count();




-- 故事点赞表
drop table if exists "t_like_story";
CREATE TABLE "t_like_story" (
                                id bigserial PRIMARY KEY, -- 新增自增主键，业务联合唯一
                                story_id bigint NOT NULL ,
                                user_id bigint NOT NULL,
                                last_like_time timestamptz NOT NULL DEFAULT now(),
                                is_like boolean NOT NULL DEFAULT true,
    -- 联合唯一约束：同一个用户 + 同一个故事只能一条
                                CONSTRAINT uk_story_user UNIQUE (story_id, user_id)
);

-- 故事点赞计数表
drop table if exists t_like_story_count;
CREATE TABLE t_like_story_count (
                                    story_id bigint PRIMARY KEY,
                                    like_count int NOT NULL DEFAULT 0
);

-- 用户的故事点赞计数表
drop table if exists t_like_story_user_count;
CREATE TABLE t_like_story_user_count (
                                         user_id bigint PRIMARY KEY,
                                         like_count int NOT NULL DEFAULT 0
);


-- 自动增加故事点赞计数
CREATE OR REPLACE FUNCTION fn_auto_increase_like_story_count() RETURNS TRIGGER AS $$ BEGIN
    IF (OLD.is_like=false or OLD IS NULL) AND NEW.is_like=true then
        insert into t_like_story_count (story_id,like_count) VALUES (NEW.story_id,1) ON CONFLICT (story_id) DO UPDATE SET like_count = like_count + 1;
insert into t_like_story_user_count (user_id,like_count) VALUES (NEW.user_id,1) ON CONFLICT (user_id) DO UPDATE SET like_count = like_count + 1;
END IF;
RETURN NEW; END; $$ LANGUAGE plpgsql;
CREATE OR REPLACE TRIGGER trg_t_like_story_count_increase AFTER INSERT OR UPDATE OF is_like ON t_like_story FOR EACH ROW EXECUTE FUNCTION fn_auto_increase_like_story_count();

-- 自动减少故事点赞计数
CREATE OR REPLACE FUNCTION fn_auto_decrease_like_story_count() RETURNS TRIGGER AS $$ BEGIN
    IF OLD.is_like=true AND NEW.is_like=false then
UPDATE t_like_story_count SET like_count = like_count - 1 where story_id=NEW.story_id AND like_count>0;
UPDATE t_like_story_user_count SET like_count = like_count - 1 where user_id=NEW.user_id AND like_count>0;
END IF ;
RETURN NEW; END; $$ LANGUAGE plpgsql;
CREATE OR REPLACE TRIGGER trg_t_like_story_count_decrease AFTER UPDATE OF is_like ON t_like_story FOR EACH ROW EXECUTE FUNCTION fn_auto_decrease_like_story_count();




-- 分享点赞表
drop table if exists "t_like_share";
CREATE TABLE "t_like_share" (
                                id bigserial PRIMARY KEY, -- 新增自增主键，业务联合唯一
                                share_id bigint NOT NULL ,
                                user_id bigint NOT NULL,
                                last_like_time timestamptz NOT NULL DEFAULT now(),
                                is_like boolean NOT NULL DEFAULT true,
    -- 联合唯一约束：同一个用户 + 同一个分享只能一条
                                CONSTRAINT uk_share_user UNIQUE (share_id, user_id)
);

-- 分享点赞计数表
drop table if exists t_like_share_count;
CREATE TABLE t_like_share_count (
                                    share_id bigint PRIMARY KEY,
                                    like_count int NOT NULL DEFAULT 0
);

-- 用户的分享点赞计数表
drop table if exists t_like_share_user_count;
CREATE TABLE t_like_share_user_count (
                                         user_id bigint PRIMARY KEY,
                                         like_count int NOT NULL DEFAULT 0
);


-- 自动增加分享点赞计数
CREATE OR REPLACE FUNCTION fn_auto_increase_like_share_count() RETURNS TRIGGER AS $$ BEGIN
    IF (OLD.is_like=false or OLD IS NULL) AND NEW.is_like=true then
        insert into t_like_share_count (share_id,like_count) VALUES (NEW.share_id,1) ON CONFLICT (share_id) DO UPDATE SET like_count = like_count + 1;
insert into t_like_share_user_count (user_id,like_count) VALUES (NEW.user_id,1) ON CONFLICT (user_id) DO UPDATE SET like_count = like_count + 1;
END IF;
RETURN NEW; END; $$ LANGUAGE plpgsql;
CREATE OR REPLACE TRIGGER trg_t_like_share_count_increase AFTER INSERT OR UPDATE OF is_like ON t_like_share FOR EACH ROW EXECUTE FUNCTION fn_auto_increase_like_share_count();

-- 自动减少分享点赞计数
CREATE OR REPLACE FUNCTION fn_auto_decrease_like_share_count() RETURNS TRIGGER AS $$ BEGIN
    IF OLD.is_like=true AND NEW.is_like=false then
UPDATE t_like_share_count SET like_count = like_count - 1 where share_id=NEW.share_id AND like_count>0;
UPDATE t_like_share_user_count SET like_count = like_count - 1 where user_id=NEW.user_id AND like_count>0;
END IF ;
RETURN NEW; END; $$ LANGUAGE plpgsql;
CREATE OR REPLACE TRIGGER trg_t_like_share_count_decrease AFTER UPDATE OF is_like ON t_like_share FOR EACH ROW EXECUTE FUNCTION fn_auto_decrease_like_share_count();




-- 评论点赞表
drop table if exists "t_like_comment";
CREATE TABLE "t_like_comment" (
                                  id bigserial PRIMARY KEY, -- 新增自增主键，业务联合唯一
                                  comment_id bigint NOT NULL ,
                                  user_id bigint NOT NULL,
                                  last_like_time timestamptz NOT NULL DEFAULT now(),
                                  is_like boolean NOT NULL DEFAULT true,
    -- 联合唯一约束：同一个用户 + 同一个评论只能一条
                                  CONSTRAINT uk_comment_user UNIQUE (comment_id, user_id)
);

-- 评论点赞计数表
drop table if exists t_like_comment_count;
CREATE TABLE t_like_comment_count (
                                      comment_id bigint PRIMARY KEY,
                                      like_count int NOT NULL DEFAULT 0
);


-- 自动增加评论点赞计数
CREATE OR REPLACE FUNCTION fn_auto_increase_like_comment_count() RETURNS TRIGGER AS $$ BEGIN
    IF (OLD.is_like=false or OLD IS NULL) AND NEW.is_like=true then
        insert into t_like_comment_count (comment_id,like_count) VALUES (NEW.comment_id,1) ON CONFLICT (comment_id) DO UPDATE SET like_count = like_count + 1;
END IF;
RETURN NEW; END; $$ LANGUAGE plpgsql;
CREATE OR REPLACE TRIGGER trg_t_like_comment_count_increase AFTER INSERT OR UPDATE OF is_like ON t_like_comment FOR EACH ROW EXECUTE FUNCTION fn_auto_increase_like_comment_count();

-- 自动减少评论点赞计数
CREATE OR REPLACE FUNCTION fn_auto_decrease_like_comment_count() RETURNS TRIGGER AS $$ BEGIN
    IF OLD.is_like=true AND NEW.is_like=false then
UPDATE t_like_comment_count SET like_count = like_count - 1 where comment_id=NEW.comment_id AND like_count>0;
END IF ;
RETURN NEW; END; $$ LANGUAGE plpgsql;
CREATE OR REPLACE TRIGGER trg_t_like_comment_count_decrease AFTER UPDATE OF is_like ON t_like_comment FOR EACH ROW EXECUTE FUNCTION fn_auto_decrease_like_comment_count();

COMMIT;

