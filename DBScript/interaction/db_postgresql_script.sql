-- 数据库为 seek_world_server_like


BEGIN;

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


-- 分享收藏表
drop table if exists "t_collect_share";
CREATE TABLE "t_collect_share" (
                                   id bigserial PRIMARY KEY, -- 新增自增主键，业务联合唯一
                                   share_id bigint NOT NULL ,
                                   user_id bigint NOT NULL,
                                   last_collect_time timestamptz NOT NULL DEFAULT now(),
                                   is_collect boolean NOT NULL DEFAULT true,
    -- 联合唯一约束：同一个用户 + 同一个分享只能一条
                                   CONSTRAINT uk_share_user UNIQUE (share_id, user_id)
);

-- 分享收藏计数表
drop table if exists t_collect_share_count;
CREATE TABLE t_collect_share_count (
                                       share_id bigint PRIMARY KEY,
                                       collect_count int NOT NULL DEFAULT 0
);

-- 用户的分享收藏计数表
drop table if exists t_collect_share_user_count;
CREATE TABLE t_collect_share_user_count (
                                            user_id bigint PRIMARY KEY,
                                            collect_count int NOT NULL DEFAULT 0
);


-- 自动增加分享收藏计数
CREATE OR REPLACE FUNCTION fn_auto_increase_collect_share_count() RETURNS TRIGGER AS $$ BEGIN
    IF (OLD.is_collect=false or OLD IS NULL) AND NEW.is_collect=true then
        insert into t_collect_share_count (share_id,collect_count) VALUES (NEW.share_id,1) ON CONFLICT (share_id) DO UPDATE SET collect_count = collect_count + 1;
insert into t_collect_share_user_count (user_id,collect_count) VALUES (NEW.user_id,1) ON CONFLICT (user_id) DO UPDATE SET collect_count = collect_count + 1;
END IF;
RETURN NEW; END; $$ LANGUAGE plpgsql;
CREATE OR REPLACE TRIGGER trg_t_collect_share_count_increase AFTER INSERT OR UPDATE OF is_collect ON t_collect_share FOR EACH ROW EXECUTE FUNCTION fn_auto_increase_collect_share_count();

-- 自动减少分享收藏计数
CREATE OR REPLACE FUNCTION fn_auto_decrease_collect_share_count() RETURNS TRIGGER AS $$ BEGIN
    IF OLD.is_collect=true AND NEW.is_collect=false then
UPDATE t_collect_share_count SET collect_count = collect_count - 1 where share_id=NEW.share_id AND collect_count>0;
UPDATE t_collect_share_user_count SET collect_count = collect_count - 1 where user_id=NEW.user_id AND collect_count>0;
END IF ;
RETURN NEW; END; $$ LANGUAGE plpgsql;
CREATE OR REPLACE TRIGGER trg_t_collect_share_count_decrease AFTER UPDATE OF is_collect ON t_collect_share FOR EACH ROW EXECUTE FUNCTION fn_auto_decrease_collect_share_count();



-- 关注表
drop table if exists "t_follow";
CREATE TABLE "t_follow" (
                            id bigserial PRIMARY KEY, -- 新增自增主键，业务联合唯一
                            followee_id bigint NOT NULL,
                            follower_id bigint NOT NULL ,
                            last_follow_time timestamptz NOT NULL DEFAULT now(),
                            is_follow boolean NOT NULL DEFAULT true,
    -- 联合唯一约束
                            CONSTRAINT uk_follow UNIQUE (follower_id, followee_id)
);
-- 反向查询与用户维度索引
CREATE INDEX idx_follow_followee ON t_follow (followee_id) WHERE is_follow;

-- 关注计数表
drop table if exists t_follow_followee_count;
CREATE TABLE t_follow_followee_count (
                                         user_id bigint PRIMARY KEY,
                                         followee_count int NOT NULL DEFAULT 0
);

-- 粉丝计数表
drop table if exists t_follow_follower_count;
CREATE TABLE t_follow_follower_count (
                                         user_id bigint PRIMARY KEY,
                                         follower_count int NOT NULL DEFAULT 0
);


-- 自动增加关注计数
CREATE OR REPLACE FUNCTION fn_auto_increase_follow_count() RETURNS TRIGGER AS $$ BEGIN
    IF (OLD.is_follow=false or OLD IS NULL) AND NEW.is_follow=true then
        insert into t_follow_followee_count (user_id,followee_count) VALUES (NEW.follower_id,1) ON CONFLICT (user_id) DO UPDATE SET followee_count = followee_count + 1;
insert into t_follow_follower_count (user_id,follower_count) VALUES (NEW.followee_id,1) ON CONFLICT (user_id) DO UPDATE SET follower_count = follower_count + 1;
END IF;
RETURN NEW; END; $$ LANGUAGE plpgsql;
CREATE OR REPLACE TRIGGER trg_t_follow_count_increase AFTER INSERT OR UPDATE OF is_follow ON t_follow FOR EACH ROW EXECUTE FUNCTION fn_auto_increase_follow_count();

-- 自动减少关注计数
CREATE OR REPLACE FUNCTION fn_auto_decrease_follow_count() RETURNS TRIGGER AS $$ BEGIN
    IF OLD.is_follow=true AND NEW.is_follow=false then
UPDATE t_follow_followee_count SET followee_count = followee_count - 1 where user_id=NEW.follower_id AND followee_count>0;
UPDATE t_follow_follower_count SET follower_count = follower_count - 1 where user_id=NEW.followee_id AND follower_count>0;
END IF ;
RETURN NEW; END; $$ LANGUAGE plpgsql;
CREATE OR REPLACE TRIGGER trg_t_follow_count_increase AFTER UPDATE OF is_follow ON t_follow FOR EACH ROW EXECUTE FUNCTION fn_auto_decrease_follow_count();

COMMIT;

