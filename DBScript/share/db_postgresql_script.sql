-- 数据库为 seek_world_server_share

BEGIN;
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

-- 自动增加分享计数
CREATE OR REPLACE FUNCTION fn_auto_increase_share_count() RETURNS TRIGGER AS $$ BEGIN
    insert into t_user_share_count (user_id,share_count) VALUES (NEW.user_id,1) ON CONFLICT (user_id) DO
UPDATE SET share_count = t_user_share_count.share_count + 1;
RETURN NEW; END; $$ LANGUAGE plpgsql;
CREATE OR REPLACE TRIGGER trg_t_share_count_increase AFTER INSERT ON t_share FOR EACH ROW EXECUTE FUNCTION fn_auto_increase_share_count();

-- 自动减少分享计数
CREATE OR REPLACE FUNCTION fn_auto_decrease_share_count() RETURNS TRIGGER AS $$ BEGIN
    IF OLD.is_delete=false AND NEW.is_delete=true then
UPDATE t_user_share_count SET share_count= t_user_share_count.share_count - 1 where user_id=NEW.user_id;
END IF ;
RETURN NEW; END; $$ LANGUAGE plpgsql;
CREATE OR REPLACE TRIGGER trg_t_share_count_decrease AFTER UPDATE OF is_delete ON t_share FOR EACH ROW EXECUTE FUNCTION fn_auto_decrease_share_count();

COMMIT ;
