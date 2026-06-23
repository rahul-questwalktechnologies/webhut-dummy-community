/* $Id: notification.js 2012-26-01 00:00:00Z SocialEngineAddOns Copyright 2011-2012 BigStep Technologies
 Pvt. Ltd. $
 */

var showNotifications;
window.addEventListener('DOMContentLoaded', function () {

	showNotifications = function () {
		en4.activity.updateNotifications();
		scriptJquery.ajax({
			dataType:'html',
			method:'post',
			'url': en4.core.baseUrl + 'advancedactivity/notifications/pulldown',
			'data': {
				'format': 'html',
				'page': 1
			},
			'success': function (responseHTML) {
				if (responseHTML) {
          // hide loading icon
					if (scriptJquery('#notifications_loading').length)
						scriptJquery('#notifications_loading').css('display', 'none');

					scriptJquery('#notifications_menu').html( responseHTML );
					scriptJquery('#notifications_menu').on('click', function (event) {
              event.preventDefault(); //Prevents the browser from following the link.          
              var current_link = event.target;
              var notification_li = scriptJquery(current_link).closest('li');
                        // if this is true, then the user clicked on the li element itself
              if (notification_li.id == 'core_menu_mini_menu_update') {
              	notification_li = current_link;
              }

              var forward_link;
              if (current_link.getAttribute('href')) {
              	forward_link = current_link.getAttribute('href');
              } else {
              	forward_link = scriptJquery(current_link).find('a:last-child').attr('href');
              	if (forward_link == '' || scriptJquery(current_link).prop("tagName").toLowerCase() == 'img') {
              		var a_el = scriptJquery(current_link).closest('a');
              		if (a_el)
              			forward_link = scriptJquery(current_link).closest('a').attr('href');
              	}
              	if (forward_link == '' || scriptJquery(current_link).prop("tagName").toLowerCase() == 'span') {
              		forward_link = scriptJquery(  notification_li).find('a:last-child').attr('href');
              	}
              }
              var notifications_unread = false;
              if (scriptJquery(notification_li).attr('class')) {
              	scriptJquery(notification_li).attr('class').split(' ').forEach(function (className) {
              		className = className.trim();
              		if (className == 'notifications_unread')
              			notifications_unread = true;
              	});
              }
              if (notifications_unread) {
              	notification_li.removeClass('notifications_unread');
              	en4.core.request.send(scriptJquery.ajax({
              		dataType:'json',
              		method:'post',
              		url: en4.core.baseUrl + 'activity/notifications/markread',
              		data: {
              			format: 'json',
              			'actionid': scriptJquery(notification_li).val()
              		},
              		success: function () {
              			window.location = forward_link;
              		}
              	}));
              } else {
              	window.location = forward_link;
              }
            });
				} else {
					scriptJquery('#notifications_loading').html( en4.core.language.translate("You have no new updates.") );
				}
			}
		});
	};

});


window.addEventListener('DOMContentLoaded', function () {
	if (scriptJquery('#notifications_menu').length) {
		scriptJquery('#notifications_menu').on('click', function (event) {
    	event.preventDefault(); //Prevents the browser from following the link.
    	notificationClick(event);
    });
	}
});

/**
 * When viewer click on any notification
 * @param {object} event
 */
function notificationClick(event)
{
	var current_link = event.target;
	var notification_li = scriptJquery(current_link).closest('li');

	var forward_link;
	if (current_link.getAttribute('href')) {
		forward_link = current_link.getAttribute('href');
	} else {
		forward_link = scriptJquery(current_link).find('a:last-child').attr('href');
		if (forward_link == '' || scriptJquery(current_link).prop("tagName").toLowerCase() == 'img') {
			var a_el = scriptJquery(current_link).closest('a');
			if (a_el)
				forward_link = scriptJquery(current_link).closest('a').attr('href');
		}
		if (forward_link == '' || scriptJquery(current_link).prop("tagName").toLowerCase() == 'span') {
			forward_link = scriptJquery( notification_li).find('a:last-child').attr('href');
		}
	}
	if (forward_link) {
		en4.core.request.send(scriptJquery.ajax({
			dataType:'json',
			method:'post',
			url: en4.core.baseUrl + 'activity/notifications/markread',
			data: {
				format: 'json',
				'actionid': scriptJquery(notification_li).val()
			},
			success: function () {
				window.location = forward_link;
			}
		}));
	}
}
