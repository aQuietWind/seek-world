-- 数据库为 seek_world_server_fiction

-- 小说信息表
drop table if exists "t_fiction";
CREATE TABLE "t_fiction" (
                             fiction_id bigint PRIMARY KEY,
                             user_id bigint NOT NULL,
                             fiction_name varchar(40) NOT NULL ,
                             fiction_introduce varchar(300) NOT NULL ,
                             image_url varchar(100),
                             topic jsonb,
                             soccer numeric(10,1) DEFAULT 0.0,
                             chapter_count int NOT NULL DEFAULT 0,
                             word_count bigint NOT NULL DEFAULT 0,
                             check_state int NOT NULL DEFAULT 0,
                             last_update_time timestamptz NOT NULL DEFAULT NOW() ,
                             create_time timestamptz NOT NULL DEFAULT NOW() ,
                             is_delete boolean NOT NULL DEFAULT false
);
create index "idx_user_id" on "t_fiction" (user_id);

-- 小说章节信息表
drop table if exists "t_fiction_chapter";
CREATE TABLE "t_fiction_chapter" (
                                     chapter_id bigint PRIMARY KEY,
                                     fiction_id bigint NOT NULL ,
                                     chapter_title varchar(40) NOT NULL ,
                                     chapter_text text NOT NULL ,
                                     word_count bigint NOT NULL DEFAULT 0,
                                     check_state int NOT NULL DEFAULT 0,
                                     create_time timestamptz NOT NULL DEFAULT NOW() ,
                                     is_delete boolean NOT NULL DEFAULT false
);
create index "idx_fiction_id" on "t_fiction_chapter" (fiction_id);

-- 用户的小说计数表
drop table if exists "t_user_fiction_count";
CREATE TABLE "t_user_fiction_count" (
                                        user_id bigint PRIMARY KEY,
                                        fiction_count int NOT NULL DEFAULT 0
);

