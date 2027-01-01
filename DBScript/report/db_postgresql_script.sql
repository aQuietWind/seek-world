-- 数据库为 seek_world_server_report



-- 举报表
drop table if exists "t_report_user";
CREATE TABLE "t_report_user" (
                                 report_id bigserial PRIMARY KEY,
                                 reported_user_id bigint NOT NULL,
                                 report_user_id bigint NOT NULL,
                                 handle_admin_id bigint NOT NULL,
                                 report_text text NOT NULL,
                                 report_image_url varchar(100),
                                 create_time timestamptz NOT NULL DEFAULT now(),
                                 handle_time timestamptz NOT NULL,
                                 is_handle boolean NOT NULL DEFAULT false,
                                 is_lock boolean NOT NULL DEFAULT false
);
create index "idx_report_user_id" on "t_report_user" (report_user_id);
create index "idx_report_admin_id" on "t_report_user" (handle_admin_id);

-- 警告表
drop table if exists "t_warn_user";
CREATE TABLE "t_warn_user" (
                               warn_id bigserial PRIMARY KEY,
                               warned_user_id bigint NOT NULL,
                               warn_admin_id bigint NOT NULL,
                               report_text text NOT NULL,
                               create_time timestamptz NOT NULL DEFAULT now()
);
create index "idx_warn_user_id" on "t_warn_user" (warned_user_id);
create index "idx_warn_admin_id" on "t_warn_user" (warn_admin_id);

-- 封禁表
drop table if exists "t_block_user";
CREATE TABLE "t_block_user" (
                                block_id bigserial PRIMARY KEY,
                                blocked_user_id bigint NOT NULL,
                                block_admin_id bigint NOT NULL,
                                block_hours int NOT NULL,
                                block_text text NOT NULL,
                                end_time timestamptz NOT NULL,
                                create_time timestamptz NOT NULL DEFAULT now(),
                                is_release boolean NOT NULL DEFAULT false
);
create index "idx_block_user_id" on "t_block_user" (blocked_user_id);
create index "idx_block_admin_id" on "t_block_user" (block_admin_id);
