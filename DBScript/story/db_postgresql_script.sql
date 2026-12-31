-- 数据库为 seek_world_server_fiction


-- 故事系列信息表
drop table if exists "t_series";
CREATE TABLE "t_series" (
                            series_id bigint PRIMARY KEY,
                            user_id bigint NOT NULL,
                            series_name varchar(40) NOT NULL ,
                            series_introduce varchar(300) NOT NULL ,
                            story_count int NOT NULL DEFAULT 0,
                            last_update_time timestamptz NOT NULL DEFAULT NOW() ,
                            create_time timestamptz NOT NULL DEFAULT NOW() ,
                            is_delete boolean NOT NULL DEFAULT false
);
create index "idx_user_id" on "t_series" (user_id);

-- 故事信息表
drop table if exists "t_story";
CREATE TABLE "t_story" (
                           story_id bigint PRIMARY KEY,
                           user_id bigint NOT NULL ,
                           series_id bigint,
                           story_title varchar(40) NOT NULL ,
                           story_text text NOT NULL ,
                           image_url_json jsonb ,
                           topic jsonb ,
                           check_state int NOT NULL DEFAULT 0,
                           create_time timestamptz NOT NULL DEFAULT NOW() ,
                           is_delete boolean NOT NULL DEFAULT false
);
create index "idx_story_user_id" on "t_story" (user_id);
create index "idx_series_id" on "t_story" (series_id);

-- 用户的系列计数表
drop table if exists "t_user_series_count";
CREATE TABLE "t_user_series_count" (
                                       user_id bigint PRIMARY KEY,
                                       series_count int NOT NULL DEFAULT 0
);

-- 用户的故事计数表
drop table if exists "t_user_story_count";
CREATE TABLE "t_user_story_count" (
                                      user_id bigint PRIMARY KEY,
                                      story_count int NOT NULL DEFAULT 0
);
