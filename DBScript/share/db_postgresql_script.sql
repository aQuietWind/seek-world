-- 数据库为 seek_world_server_share


-- 分享信息表
drop table if exists "t_share";
CREATE TABLE "t_share" (
                           share_id bigint PRIMARY KEY,
                           user_id bigint NOT NULL,
                           share_title varchar(40) NOT NULL ,
                           share_text text NOT NULL,
                           image_url_json jsonb,
                           image_count int NOT NULL DEFAULT 0,
                           topic jsonb,
                           check_state int NOT NULL DEFAULT 0,
                           create_time timestamptz NOT NULL DEFAULT now(),
                           is_delete boolean NOT NULL DEFAULT false
);
create index "idx_user_id" on "t_share" (user_id);
create index "idx_create_time" on "t_share" (create_time);

-- 用户分享计数表
drop table if exists t_user_share_count;
CREATE TABLE t_user_share_count (
                                    user_id bigint PRIMARY KEY,
                                    share_count int NOT NULL DEFAULT 0
);

