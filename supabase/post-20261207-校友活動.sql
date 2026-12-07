-- ═══════════════════════════════════════════════════════════════════
-- 2026-12-07 新增四則（班代貼上的 LINE 訊息整理）：
--   1. 活動　謝政穎主任慶生宴　12/12（六）18:30　萊特薇庭（第九屆碩二主辦）
--   2. 活動　系友午宴　12/13（日）12:00　台中福華飯店 16 樓海華廳
--   3. 公告　系友會首次企業參訪預告：天眼衛星科技暨 GIS 研究中心（明年 3 月中）
--   4. 公告　系友會年度活動規劃（理監事會議與活動月份）
--
-- 發布人＝張現傑（member id 23，班代）。
-- ⚠️ 全部 visibility = 'public'：沒有個資，要留紀錄給學弟妹（班代 2026-10-31 指示）。
-- ⚠️ 只寫摘要，不貼原文細節（班代 2026-10-31「細節不用」）。
-- ⚠️ 12/13 午宴的報名表連結原訊息沒附，link 先留空，拿到再補後重跑。
-- ⚠️ 可重複執行：靠【標題比對】有就更新、沒有才新增。改標題要另外刪舊的。
--
-- 在 Supabase → SQL Editor 貼上整份 → Run
-- ═══════════════════════════════════════════════════════════════════

-- 1. 謝政穎主任慶生宴
with c(b) as (values (
$body$第九屆碩二同學舉辦主任謝政穎老師慶生宴，邀第十屆同學一起參加。

時間｜12/12（六）18:30
地點｜萊特薇庭
餐費｜1,500 元／人

自費活動，自由參加。$body$
)),
upd as (
  update public.posts p
     set body = c.b, kind = 'event', published = true, important = false,
         visibility = 'public', event_at = timestamptz '2026-12-12 18:30+08',
         place = '萊特薇庭', speaker = '第九屆碩二同學', speaker_title = '主辦',
         org = '學程', fee = '1,500 元／人（自費）', signup_open = false
    from c where p.title = '謝政穎主任慶生宴'
  returning p.id
)
insert into public.posts
  (cohort, kind, title, body, important, published, visibility,
   event_at, place, speaker, speaker_title, org, fee, signup_open, author_id)
select 10, 'event', '謝政穎主任慶生宴', c.b, false, true, 'public',
       timestamptz '2026-12-12 18:30+08', '萊特薇庭', '第九屆碩二同學', '主辦',
       '學程', '1,500 元／人（自費）', false, 23
  from c where not exists (select 1 from upd);

-- 2. 系友午宴
with c(b) as (values (
$body$老師與各屆學長姐、同學、學弟妹難得聚在一起的午宴，平常各屆很少碰面，歡迎揪同學一起來認識大家。

時間｜12/13（日）12:00
地點｜台中福華飯店 16 樓海華廳

報名表請見班級 LINE 群組。$body$
)),
upd as (
  update public.posts p
     set body = c.b, kind = 'event', published = true, important = false,
         visibility = 'public', event_at = timestamptz '2026-12-13 12:00+08',
         place = '台中福華飯店 16 樓海華廳', speaker = '系友會', speaker_title = '主辦',
         org = '學程', signup_open = false
    from c where p.title = '系友午宴'
  returning p.id
)
insert into public.posts
  (cohort, kind, title, body, important, published, visibility,
   event_at, place, speaker, speaker_title, org, signup_open, author_id)
select 10, 'event', '系友午宴', c.b, false, true, 'public',
       timestamptz '2026-12-13 12:00+08', '台中福華飯店 16 樓海華廳', '系友會', '主辦',
       '學程', false, 23
  from c where not exists (select 1 from upd);

-- 3. 企業參訪預告（日期未定，先用公告；定案後可再改成活動）
with c(b) as (values (
$body$系友會預計明年 3 月中舉辦首次企業參訪：天眼衛星科技暨 GIS 研究中心。

由逢甲大學周天穎、穆青雲、方耀民教授打造，看衛星定位、無線通訊與地理資訊如何應用在運輸物流的人員安全、車輛節能與智慧管理。

日期與報名方式將另行公布。$body$
)),
upd as (
  update public.posts p
     set body = c.b, kind = 'notice', important = false, published = true, visibility = 'public'
    from c where p.title = '預告：系友會企業參訪（天眼衛星科技暨 GIS 研究中心）'
  returning p.id
)
insert into public.posts
  (cohort, kind, title, body, important, published, org, author_id, visibility)
select 10, 'notice', '預告：系友會企業參訪（天眼衛星科技暨 GIS 研究中心）',
       c.b, false, true, '學程', 23, 'public'
  from c where not exists (select 1 from upd);

-- 4. 系友會年度活動規劃
with c(b) as (values (
$body$系友會活動安排原則：理監事會議在每季第一個月（1、4、7、10 月）召開，其他月份辦活動。

2 月　新春團拜
3 月　首次企業參訪（天眼衛星科技暨 GIS 研究中心）
6 月　送舊併系友會
9 月　迎新併系友會
10 月　教育訓練（暫定，開會再討論）$body$
)),
upd as (
  update public.posts p
     set body = c.b, kind = 'notice', important = false, published = true, visibility = 'public'
    from c where p.title = '系友會年度活動規劃'
  returning p.id
)
insert into public.posts
  (cohort, kind, title, body, important, published, org, author_id, visibility)
select 10, 'notice', '系友會年度活動規劃', c.b, false, true, '學程', 23, 'public'
  from c where not exists (select 1 from upd);
