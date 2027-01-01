-- 数据库为 seek_world_server_suggestion

BEGIN;
-- 建议表
drop table if exists "t_suggestion_user";
CREATE TABLE "t_suggestion_user" (
                                     suggestion_id bigserial PRIMARY KEY,
                                     suggest_user_id bigint NOT NULL,
                                     handle_admin_id bigint,
                                     suggestion_text text NOT NULL,
                                     suggestion_image_url varchar(100),
                                     create_time timestamptz NOT NULL DEFAULT now(),
                                     handle_time timestamptz,
                                     is_handle boolean NOT NULL DEFAULT false,
                                     is_lock boolean NOT NULL DEFAULT false
);
create index "idx_suggestion_user_id" on "t_suggestion_user" (suggest_user_id);
create index "idx_suggestion_admin_id" on "t_suggestion_user" (handle_admin_id);

-- 回复表
drop table if exists "t_reply_user";
CREATE TABLE "t_reply_user" (
                                reply_id bigserial PRIMARY KEY,
                                suggestion_id bigint NOT NULL,
                                replied_user_id bigint NOT NULL,
                                reply_admin_id bigint NOT NULL,
                                reply_text text NOT NULL,
                                create_time timestamptz NOT NULL DEFAULT now()
);
create index "idx_reply_user_id" on "t_reply_user" (replied_user_id);
create index "idx_reply_admin_id" on "t_reply_user" (reply_admin_id);

COMMIT ;
