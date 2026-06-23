--
-- Updating data for table `engine4_core_menuitems`
--
UPDATE `engine4_core_menuitems`
SET `params` = '{"route":"siteevent_general","action":"home","icon":"fa-calendar"}'
WHERE `name` = 'core_main_siteevent';

--
-- Change the Commentable & Shareable values
--
UPDATE engine4_activity_actiontypes SET commentable=3,shareable=3 WHERE (type='comment_siteevent_event' or type = 'comment_siteevent_photo' or type = 'comment_siteevent_review' or type = 'comment_siteevent_video') and module='siteevent';
