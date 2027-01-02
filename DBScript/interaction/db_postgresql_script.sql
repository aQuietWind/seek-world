-- 数据库为 seek_world_server_interaction


BEGIN;

-- 分享点赞表
drop table if exists "t_like_share";
CREATE TABLE "t_like_share" (
                                id bigserial PRIMARY KEY, -- 新增自增主键，业务联合唯一
                                target_id bigint NOT NULL ,
                                user_id bigint NOT NULL,
                                type int NOT NULL ,
                                last_like_time timestamptz NOT NULL DEFAULT now(),
                                is_like boolean NOT NULL DEFAULT true,
    -- 联合唯一约束：同一个用户 + 同一个分享只能一条
                                CONSTRAINT uk_share_user UNIQUE (share_id, user_id)
);

-- 分享收藏表
drop table if exists "t_collect_share";
CREATE TABLE "t_collect_share" (
                                   id bigserial PRIMARY KEY, -- 新增自增主键，业务联合唯一
                                   target_id bigint NOT NULL ,
                                   user_id bigint NOT NULL,
                                   type int NOT NULL ,
                                   last_collect_time timestamptz NOT NULL DEFAULT now(),
                                   is_collect boolean NOT NULL DEFAULT true,
    -- 联合唯一约束：同一个用户 + 同一个分享只能一条
                                   CONSTRAINT uk_share_user UNIQUE (share_id, user_id)
);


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

COMMIT;

