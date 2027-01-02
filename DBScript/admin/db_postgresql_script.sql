-- 数据库为 seek_world_server_admin

BEGIN;

-- 管理员申请表
drop table if exists "t_admin_apply";
CREATE TABLE "t_admin_apply" (
                                 apply_id bigserial PRIMARY KEY,
                                 applicant_name varchar(40) NOT NULL,
                                 applicant_phone_number varchar(40) NOT NULL,
                                 applicant_id_card varchar(40) NOT NULL,
                                 applicant_image_url varchar(100),
                                 create_time timestamptz NOT NULL DEFAULT now(),
                                 is_reply boolean NOT NULL DEFAULT false,
                                 is_agree boolean NOT NULL DEFAULT false
);

-- 管理员信息表
drop table if exists "t_admin";
CREATE TABLE "t_admin" (
                           admin_id bigserial PRIMARY KEY,
                           admin_name varchar(40) NOT NULL,
                           phone_number varchar(40) NOT NULL UNIQUE ,
                           id_card varchar(40) NOT NULL,
                           image_url varchar(100),
                           create_time timestamptz NOT NULL DEFAULT now(),
                           resign_time timestamptz,
                           is_resign boolean NOT NULL DEFAULT false
);
create index "idx_admin_phone_number" on "t_admin" (phone_number);


-- 警告表
drop table if exists "t_warn_user";
CREATE TABLE "t_warn_user" (
                               warn_id bigserial PRIMARY KEY,
                               warned_user_id bigint NOT NULL,
                               warn_admin_id bigint NOT NULL,
                               warn_text text NOT NULL,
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

-- 自动新增管理员
CREATE OR REPLACE FUNCTION fn_auto_insert_admin() RETURNS TRIGGER AS $$ BEGIN
    IF OLD.is_reply=false AND OLD.is_agree=false AND NEW.is_reply=true AND NEW.is_agree=true then
        INSERT INTO t_admin (admin_name,phone_number,id_card,image_url) VALUES (NEW.applicant_name,NEW.applicant_phone_number,NEW.applicant_id_card,NEW.applicant_image_url);
END IF ;
RETURN NEW; END; $$ LANGUAGE plpgsql;
CREATE OR REPLACE TRIGGER trg_t_admin_insert AFTER UPDATE OF is_reply,is_agree ON t_admin_apply FOR EACH ROW EXECUTE FUNCTION fn_auto_insert_admin();

COMMIT;
