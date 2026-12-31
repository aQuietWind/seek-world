-- 数据库为 seek_world_server_comment


-- 文章一级评论表
drop table if exists "t_comment_writing_first";
CREATE TABLE "t_comment_writing_first" (
                                           comment_id bigint PRIMARY KEY,
                                           writing_id bigint NOT NULL,
                                           user_id bigint NOT NULL,
                                           comment_text text NOT NULL default '',
                                           image_url varchar(100),
                                           check_state int NOT NULL DEFAULT 0,
                                           create_time timestamptz NOT NULL DEFAULT now(),
                                           is_delete boolean NOT NULL DEFAULT false
);
create index "idx_first_writing_id" on "t_comment_writing_first" (writing_id);
create index "idx_first_writing_user_id" on "t_comment_writing_first" (user_id);
create index "idx_first_writing_create_time" on "t_comment_writing_first" (create_time);

-- 文章二级评论表
drop table if exists "t_comment_writing_second";
CREATE TABLE "t_comment_writing_second" (
                                            comment_id bigint PRIMARY KEY,
                                            first_comment_id bigint NOT NULL,
                                            user_id bigint NOT NULL,
                                            comment_text text NOT NULL default '',
                                            image_url varchar(100),
                                            check_state int NOT NULL DEFAULT 0,
                                            create_time timestamptz NOT NULL DEFAULT now(),
                                            is_delete boolean NOT NULL DEFAULT false
);
create index "idx_second_writing_first_id" on "t_comment_writing_second" (first_comment_id);
create index "idx_second_writing_user_id" on "t_comment_writing_second" (user_id);
create index "idx_second_writing_create_time" on "t_comment_writing_second" (create_time);

-- 小说评论表
drop table if exists "t_comment_fiction";
CREATE TABLE "t_comment_fiction" (
                                     comment_id bigint PRIMARY KEY,
                                     fiction_id bigint NOT NULL,
                                     user_id bigint NOT NULL,
                                     comment_text text NOT NULL default '',
                                     image_url varchar(100),
                                     check_state int NOT NULL DEFAULT 0,
                                     create_time timestamptz NOT NULL DEFAULT now(),
                                     is_delete boolean NOT NULL DEFAULT false
);
create index "idx_fiction_id" on "t_comment_fiction" (fiction_id);
create index "idx_fiction_user_id" on "t_comment_fiction" (user_id);
create index "idx_fiction_create_time" on "t_comment_fiction" (create_time);

-- 小说章节评论表
drop table if exists "t_comment_ficiton_chapter";
CREATE TABLE "t_comment_fiction_chapter" (
                                             comment_id bigint PRIMARY KEY,
                                             chapter_id bigint NOT NULL,
                                             user_id bigint NOT NULL,
                                             comment_text text NOT NULL default '',
                                             image_url varchar(100),
                                             check_state int NOT NULL DEFAULT 0,
                                             create_time timestamptz NOT NULL DEFAULT now(),
                                             is_delete boolean NOT NULL DEFAULT false
);
create index "idx_fiction_chapter_first_id" on "t_comment_fiction_chapter" (chapter_id);
create index "idx_fiction_chapter_user_id" on "t_comment_fiction_chapter" (user_id);
create index "idx_fiction_chapter_create_time" on "t_comment_fiction_chapter" (create_time);

-- 故事系列评论表
drop table if exists "t_comment_story_series";
CREATE TABLE "t_comment_story_series" (
                                          comment_id bigint PRIMARY KEY,
                                          series_id bigint NOT NULL,
                                          user_id bigint NOT NULL,
                                          comment_text text NOT NULL default '',
                                          image_url varchar(100),
                                          check_state int NOT NULL DEFAULT 0,
                                          create_time timestamptz NOT NULL DEFAULT now(),
                                          is_delete boolean NOT NULL DEFAULT false
);
create index "idx_story_series_id" on "t_comment_story_series" (series_id);
create index "idx_story_series_user_id" on "t_comment_story_series" (user_id);
create index "idx_story_series_create_time" on "t_comment_story_series" (create_time);

-- 故事评论表
drop table if exists "t_comment_story";
CREATE TABLE "t_comment_story" (
                                   comment_id bigint PRIMARY KEY,
                                   story_id bigint NOT NULL,
                                   user_id bigint NOT NULL,
                                   comment_text text NOT NULL default '',
                                   image_url varchar(100),
                                   check_state int NOT NULL DEFAULT 0,
                                   create_time timestamptz NOT NULL DEFAULT now(),
                                   is_delete boolean NOT NULL DEFAULT false
);
create index "idx_story_first_id" on "t_comment_story" (story_id);
create index "idx_story_user_id" on "t_comment_story" (user_id);
create index "idx_story_create_time" on "t_comment_story" (create_time);

-- 分享评论表
drop table if exists "t_comment_share";
CREATE TABLE "t_comment_share" (
                                   comment_id bigint PRIMARY KEY,
                                   share_id bigint NOT NULL,
                                   user_id bigint NOT NULL,
                                   comment_text text NOT NULL default '',
                                   image_url varchar(100),
                                   check_state int NOT NULL DEFAULT 0,
                                   create_time timestamptz NOT NULL DEFAULT now(),
                                   is_delete boolean NOT NULL DEFAULT false
);
create index "idx_share_first_id" on "t_comment_share" (share_id);
create index "idx_share_user_id" on "t_comment_share" (user_id);
create index "idx_share_create_time" on "t_comment_share" (create_time);



-- 文章的一级评论计数表
drop table if exists t_writing_first_comment_count;
CREATE TABLE t_writing_first_comment_count (
                                               writing_id bigint PRIMARY KEY,
                                               comment_count int NOT NULL DEFAULT 0
);

-- 文章一级评论的二级评论计数表
drop table if exists t_writing_second_comment_count;
CREATE TABLE t_writing_second_comment_count (
                                                first_comment_id bigint PRIMARY KEY,
                                                comment_count int NOT NULL DEFAULT 0
);

-- 小说的评论计数表
drop table if exists t_fiction_comment_count;
CREATE TABLE t_fiction_comment_count (
                                         fiction_id bigint PRIMARY KEY,
                                         comment_count int NOT NULL DEFAULT 0
);

-- 小说章节的评论计数表
drop table if exists t_fiction_chapter_comment_count;
CREATE TABLE t_fiction_chapter_comment_count (
                                                 fiction_chapter_id bigint PRIMARY KEY,
                                                 comment_count int NOT NULL DEFAULT 0
);

-- 故事系列的评论计数表
drop table if exists t_story_series_comment_count;
CREATE TABLE t_story_series_comment_count (
                                              series_id bigint PRIMARY KEY,
                                              comment_count int NOT NULL DEFAULT 0
);

-- 故事的评论计数表
drop table if exists t_story_comment_count;
CREATE TABLE t_story_comment_count (
                                       story_id bigint PRIMARY KEY,
                                       comment_count int NOT NULL DEFAULT 0
);

-- 分享的评论计数表
drop table if exists t_share_comment_count;
CREATE TABLE t_share_comment_count (
                                       share_id bigint PRIMARY KEY,
                                       comment_count int NOT NULL DEFAULT 0
);
