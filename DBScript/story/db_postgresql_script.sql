-- 数据库为 seek_world_server_story

BEGIN;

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

-- 自动增加系列计数
CREATE OR REPLACE FUNCTION fn_auto_increase_series_count() RETURNS TRIGGER AS $$ BEGIN
    insert into t_user_series_count (user_id,series_count) VALUES (NEW.user_id,1) ON CONFLICT (user_id) DO
UPDATE SET series_count = t_user_series_count.series_count + 1;
RETURN NEW; END; $$ LANGUAGE plpgsql;
CREATE OR REPLACE TRIGGER trg_t_series_count_increase AFTER INSERT ON t_series FOR EACH ROW EXECUTE FUNCTION fn_auto_increase_series_count();

-- 自动减少系列计数
CREATE OR REPLACE FUNCTION fn_auto_decrease_series_count() RETURNS TRIGGER AS $$ BEGIN
    IF OLD.is_delete=false AND NEW.is_delete=true then
UPDATE t_user_series_count SET series_count = t_user_series_count.series_count - 1 where user_id=NEW.user_id AND series_count>0;
END IF ;
RETURN NEW; END; $$ LANGUAGE plpgsql;
CREATE OR REPLACE TRIGGER trg_t_series_count_decrease AFTER UPDATE OF is_delete ON t_series FOR EACH ROW EXECUTE FUNCTION fn_auto_decrease_series_count();

-- 自动增加故事计数
CREATE OR REPLACE FUNCTION fn_auto_increase_story_count() RETURNS TRIGGER AS $$ BEGIN
    insert into t_user_story_count (user_id,story_count) VALUES (NEW.user_id,1) ON CONFLICT (user_id) DO
UPDATE SET story_count = t_user_story_count.story_count + 1;
RETURN NEW; END; $$ LANGUAGE plpgsql;
CREATE OR REPLACE TRIGGER trg_t_story_count_increase AFTER INSERT ON t_story FOR EACH ROW EXECUTE FUNCTION fn_auto_increase_story_count();

-- 自动减少故事计数
CREATE OR REPLACE FUNCTION fn_auto_decrease_story_count() RETURNS TRIGGER AS $$ BEGIN
    IF OLD.is_delete=false AND NEW.is_delete=true then
UPDATE t_user_story_count SET story_count = t_user_story_count.story_count - 1 where user_id=NEW.user_id AND story_count>0;
END IF ;
RETURN NEW; END; $$ LANGUAGE plpgsql;
CREATE OR REPLACE TRIGGER trg_t_story_count_decrease AFTER UPDATE OF is_delete ON t_story FOR EACH ROW EXECUTE FUNCTION fn_auto_decrease_story_count();

-- 自动删除故事系列所属
CREATE OR REPLACE FUNCTION fn_auto_delete_story_series() RETURNS TRIGGER AS $$ BEGIN
    IF OLD.is_delete=false AND NEW.is_delete=true then
UPDATE t_story SET series_id=null where t_story.series_id=NEW.series_id;
END IF ;
RETURN NEW; END; $$ LANGUAGE plpgsql;
CREATE OR REPLACE TRIGGER trg_t_story_series_count_delete AFTER UPDATE OF is_delete ON t_series FOR EACH ROW EXECUTE FUNCTION fn_auto_delete_story_series();

-- 自动增加故事系列故事数
CREATE OR REPLACE FUNCTION fn_auto_increase_story_series_story_count() RETURNS TRIGGER AS $$ BEGIN
    IF ((OLD is null OR OLD.series_id IS NULL) AND NEW.series_id IS NOT NULL ) or OLD.series_id != NEW.series_id then
UPDATE t_series SET story_count=story_count+1 where series_id=NEW.series_id;
END IF ;
RETURN NEW; END; $$ LANGUAGE plpgsql;
CREATE OR REPLACE TRIGGER trg_t_story_series_story_count_increase AFTER INSERT OR UPDATE OF series_id ON t_story FOR EACH ROW EXECUTE FUNCTION fn_auto_increase_story_series_story_count();

-- 自动减少故事系列故事数
CREATE OR REPLACE FUNCTION fn_auto_decrease_story_series_story_count() RETURNS TRIGGER AS $$ BEGIN
    IF OLD.series_id IS NOT NULL AND( (OLD.is_delete=false ANd NEW.is_delete=true) OR NEW.series_id IS NULL OR OLD.series_id != NEW.series_id )then
UPDATE t_series SET story_count=story_count-1 where series_id=OLD.series_id AND story_count>0;
END IF ;
RETURN NEW; END; $$ LANGUAGE plpgsql;
CREATE OR REPLACE TRIGGER trg_t_story_series_story_count_decrease AFTER UPDATE OF series_id,is_delete ON t_story FOR EACH ROW EXECUTE FUNCTION fn_auto_decrease_story_series_story_count();

COMMIT;
