<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteevent
 * @copyright  Copyright 2013-2014 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: request-event.tpl 6590 2014-01-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<script type="text/javascript">
    var eventWidgetRequestSend = function(action, event_id, notification_id, rsvp)
    {
        var url;
        if (action == 'accept')
        {
            url = "<?php echo $this->url(array('controller'=> 'member','action' => 'accept', 'occurrence_id' => $this->occurrence_id), 'siteevent_extended', true) ?>";
        }
        else if (action == 'reject')
        {
            url = "<?php echo $this->url(array('controller'=> 'member','action' => 'reject', 'occurrence_id' => $this->occurrence_id), 'siteevent_extended', true) ?>";
        }
        else
        {
            return false;
        }

        en4.core.request.send(scriptJquery.ajax({
            'url': url,
            'dataType':'json',
            'data': {
                'event_id': event_id,
                'format': 'json',
                'rsvp': rsvp
            },
            'success': function(responseJSON)
            {
                if (!responseJSON.status)
                {
                    scriptJquery('#event-widget-request-' + notification_id).html(responseJSON.error);
                }
                else
                {
                    scriptJquery('#event-widget-request-' + notification_id).html(responseJSON.message);
                }
            }
        }));
    }
</script>

<li id="event-widget-request-<?php echo $this->notification->notification_id ?>">
    <?php echo $this->itemPhoto($this->notification->getObject(), 'thumb.icon') ?>
    <div>
        <?php if(!Engine_Api::_()->getDbtable('modules', 'core')->isModuleEnabled('siteeventinvite')):?>
            <div>
                <?php echo $this->translate('%1$s has invited you to the event %2$s', $this->htmlLink($this->notification->getSubject()->getHref(array('occurrence_id' => $this->occurrence_id)), $this->notification->getSubject()->getTitle()), $this->htmlLink($this->notification->getObject()->getHref(array('occurrence_id' => $this->occurrence_id)), $this->notification->getObject()->getTitle())); ?>
            </div>
        <?php else :?>
            <div>
                <?php echo $this->translate('%1$s has invited you to the event %2$s', $this->htmlLink($this->notification->getSubject()->getHref(array('occurrence_id' => $this->occurrence_id)), $this->notification->getSubject()->getTitle()), $this->htmlLink($this->notification->getObject()->getHref(array('occurrence_id' => $this->occurrence_id)), $this->notification->getObject()->getTitle())); ?>
            </div>
        <?php endif;?>
        <div>
            <button type="submit" onclick='eventWidgetRequestSend("accept", <?php echo $this->string()->escapeJavascript($this->notification->getObject()->getIdentity()) ?>, <?php echo $this->notification->notification_id ?>, 2)'>
                <?php echo $this->translate($this->rsvpLabel[2]); ?>
            </button>
            <button type="submit" onclick='eventWidgetRequestSend("accept", <?php echo $this->string()->escapeJavascript($this->notification->getObject()->getIdentity()) ?>, <?php echo $this->notification->notification_id ?>, 1)'>
                <?php echo $this->translate($this->rsvpLabel[1]); ?>
            </button>
            <?php if(!$this->rsvpMembership): ?>
            <button type="submit" onclick='eventWidgetRequestSend("accept", <?php echo $this->string()->escapeJavascript($this->notification->getObject()->getIdentity()) ?>, <?php echo $this->notification->notification_id ?>, 0)'>
                <?php echo $this->translate($this->rsvpLabel[0]); ?>
            </button>
            <?php endif; ?>
            <?php echo $this->translate('or'); ?>
            <a href="javascript:void(0);" onclick='eventWidgetRequestSend("reject", <?php echo $this->string()->escapeJavascript($this->notification->getObject()->getIdentity()) ?>, <?php echo $this->notification->notification_id ?>)'>
                <?php echo $this->translate('ignore request'); ?>
            </a>
        </div>
    </div>
</li>
