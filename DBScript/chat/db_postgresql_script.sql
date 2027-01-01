-- 数据库为 seek_world_server_chat


-- 聊天室申请表
drop table if exists "t_chat_room_apply";
CREATE TABLE "t_chat_room_apply" (
                                     apply_id bigserial PRIMARY KEY,
                                     apply_user_id bigint NOT NULL,
                                     reply_user_id bigint NOT NULL ,
                                     create_time timestamptz NOT NULL DEFAULT now(),
                                     is_reply boolean NOT NULL DEFAULT false,
                                     is_agree boolean NOT NULL DEFAULT false
);
create index "idx_reply_user_id" on "t_chat_room_apply" (reply_user_id);

-- 聊天室信息表
drop table if exists "t_chat_room";
CREATE TABLE "t_chat_room" (
                               room_id bigserial PRIMARY KEY,
                               first_user_id bigint NOT NULL,
                               second_user_id bigint NOT NULL ,
                               last_chat_time timestamptz NOT NULL DEFAULT now(),
                               create_time timestamptz NOT NULL DEFAULT now(),
                               is_delete boolean NOT NULL DEFAULT false,
    -- 联合唯一约束
                               CONSTRAINT uk_room UNIQUE (first_user_id, second_user_id)
);
create index "idx_room_user_id" on "t_chat_room" (first_user_id, second_user_id);
create index "idx_room_last_chat_time" on "t_chat_room" (last_chat_time);

-- 聊天信息表
drop table if exists "t_chat_message";
CREATE TABLE "t_chat_message" (
                                  message_id bigint PRIMARY KEY,
                                  room_id bigint NOT NULL,
                                  user_id bigint NOT NULL,
                                  message_text text NOT NULL DEFAULT '',
                                  image_url varchar(100) NOT NULL DEFAULT '',
                                  create_time timestamptz NOT NULL DEFAULT now(),
                                  is_withdraw boolean NOT NULL DEFAULT false
);
create index "idx_message_room_id" on "t_chat_message" (room_id);
create index "idx_message_user_id" on "t_chat_message" (user_id);

-- 自动新增聊天室
CREATE OR REPLACE FUNCTION fn_auto_insert_chat_room() RETURNS TRIGGER AS $$ BEGIN
    IF OLD.is_reply=false AND OLD.is_agree=false AND NEW.is_reply=true AND NEW.is_agree=true then
        INSERT INTO t_chat_room (first_user_id, second_user_id) VALUES (LEAST(NEW.apply_user_id,NEW.reply_user_id),GREATEST(NEW.apply_user_id,NEW.reply_user_id))
            ON CONFLICT(first_user_id, second_user_id) DO UPDATE SET is_delete=false;
END IF ;
RETURN NEW; END; $$ LANGUAGE plpgsql;
CREATE OR REPLACE TRIGGER trg_t_chat_room_insert AFTER UPDATE OF is_reply,is_agree ON t_chat_room_apply FOR EACH ROW EXECUTE FUNCTION fn_auto_insert_chat_room();

-- 自动同步聊天室聊天时间
CREATE OR REPLACE FUNCTION fn_auto_sync_chat_room() RETURNS TRIGGER AS $$ BEGIN
UPDATE t_chat_room SET last_chat_time=NOW() WHERE room_id=NEW.room_id;
RETURN NEW; END; $$ LANGUAGE plpgsql;
CREATE OR REPLACE TRIGGER trg_t_chat_room_sync AFTER INSERT ON t_chat_message FOR EACH ROW EXECUTE FUNCTION fn_auto_sync_chat_room();

