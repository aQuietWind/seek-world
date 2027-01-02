-- 数据库为 seek_world_server_user


BEGIN;
-- 用户账户表
drop table if exists "t_user_credentials";
CREATE TABLE "t_user_credentials" (
                                      user_id bigint PRIMARY KEY,
                                      phone_number varchar(50) UNIQUE NOT NULL ,
                                      password_hash varchar(400) NOT NULL ,
                                      last_login_time timestamptz,
                                      create_time timestamptz NOT NULL DEFAULT now(),
                                      is_delete boolean NOT NULL DEFAULT false
);


-- 用户信息表
drop table if exists "t_user";
CREATE TABLE "t_user" (
                          user_id bigint PRIMARY KEY,
                          username varchar(20) NOT NULL,
                          header_image_url varchar(100) ,
                          sex int,
                          signature varchar(100),
                          birthday timestamptz,
                          share_count int NOT NULL DEFAULT 0,
                          follower_count int NOT NULL DEFAULT 0,
                          followee_count int NOT NULL DEFAULT 0,
                          create_time timestamptz NOT NULL DEFAULT now(),
                          is_delete boolean NOT NULL DEFAULT false
);
create index "idx_create_time" on "t_user" (create_time);
create index "idx_share_count" on "t_user" (share_count);
create index "idx_followee_count" on "t_user" (follower_count);


-- 自动添加用户信息
CREATE OR REPLACE FUNCTION fn_auto_insert_user() RETURNS TRIGGER AS $$ BEGIN
insert into t_user (user_id, username) VALUES (NEW.user_id,concat('用户',NEW.user_id));
RETURN NEW; END; $$ LANGUAGE plpgsql;
CREATE OR REPLACE  TRIGGER trg_t_user_insert AFTER INSERT ON t_user_credentials FOR EACH ROW EXECUTE FUNCTION fn_auto_insert_user();


-- 自动同步删除用户账号
CREATE OR REPLACE FUNCTION fn_auto_delete_user_credentials() RETURNS TRIGGER AS $$ BEGIN
    IF OLD.is_delete=false AND NEW.is_delete=true then
update t_user_credentials set phone_number=concat(user_id,':',phone_number),is_delete=true where user_id=NEW.user_id;
END IF;
RETURN NEW; END;$$ LANGUAGE plpgsql;
CREATE OR REPLACE  TRIGGER trg_t_user_credentials_delete AFTER UPDATE OF is_delete ON t_user FOR EACH ROW EXECUTE FUNCTION fn_auto_delete_user_credentials();

COMMIT;


