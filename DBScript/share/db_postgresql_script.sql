-- 数据库为 seek_world_server_share


BEGIN;
-- 分享信息表
drop table if exists "t_share";
CREATE TABLE "t_share" (
                           share_id bigint PRIMARY KEY,
                           user_id bigint NOT NULL,
                           share_title varchar(40) NOT NULL ,
                           share_text jsonb NOT NULL,
                           topic jsonb,
                           image_url_json jsonb,
                           image_count int NOT NULL DEFAULT 0,
                           like_count int NOT NULL DEFAULT 0,
                           collect_count int NOT NULL DEFAULT 0,
                           comment_count int NOT NULL DEFAULT 0,
                           update_count int NOT NULL DEFAULT 0,
    -- 多次更新保存时间
                           update_time jsonb,
                           create_time timestamptz NOT NULL DEFAULT NOW(),
                           is_delete boolean NOT NULL DEFAULT false
);
create index "idx_user_id" on "t_share" (user_id);
create index "idx_create_time" on "t_share" (create_time);
create index "idx_like_count" on "t_share" (like_count);
create index "idx_collect_count" on "t_share" (collect_count);

COMMIT ;
