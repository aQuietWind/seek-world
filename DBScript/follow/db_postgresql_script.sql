-- 数据库为 seek_world_server_follow

BEGIN;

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
