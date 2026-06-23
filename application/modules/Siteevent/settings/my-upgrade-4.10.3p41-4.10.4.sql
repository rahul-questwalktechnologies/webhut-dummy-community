--
-- email template entry
--
INSERT IGNORE INTO `engine4_core_mailtemplates` (`type`, `module`, `vars`) VALUES
("SITEEVENT_EMAILME_EMAIL", "siteevent", "[host],[sender_email],[sender_name],[event_title],[message],[object_link]");