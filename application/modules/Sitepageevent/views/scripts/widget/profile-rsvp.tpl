<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepageevent
 * @copyright  Copyright 2010-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: profile-rsvp.tpl 2011-05-05 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php if ($this->viewer_id): ?>
  <script type="text/javascript">
    en4.core.runonce.add(function(){
      scriptJquery('#rsvp_options input[type=radio]').on('click', function(){
        var option_id = this.value;
        scriptJquery('#sitepageevent_radio_' + option_id).attr('class', 'sitepageevent_radio_loading');
        en4.core.request.send(scriptJquery.ajax({
          url: '<?php echo $this->url(array('module' => 'sitepageevent', 'controller' => 'widget', 'action' => 'profile-rsvp', 'subject' => $this->subject()->getGuid()), 'default', true); ?>',
          method: 'post',
          data : {
            format: 'json',
            'event_id': <?php echo $this->subject()->event_id ?>,
            'option_id' : option_id
          },
          success: function(responseJSON)
          {
            refreshEventStats();
            scriptJquery('#sitepageevent_radio_' + option_id).attr('class', 'sitepageevent_radio');
            scriptJquery('#rsvp_options input').each(function(i, radio){
              if (radio.type == 'radio') {
                radio.style.display = null;
                radio.blur();
              }
            });
            if (responseJSON.error) {
              alert(responseJSON.error);
            } else {
							  <?php if (!$this->canChangeVote): ?>
                  scriptJquery('.poll_radio input').set('disabled', true);
							  <?php endif ?>
            }
          }
        }));
      });
    });

    var refreshEventStats = function() {
      en4.core.request.send(scriptJquery.ajax({
        method: 'get',
        url: '<?php echo $this->url(Array('module' => 'sitepageevent', 'controller' => 'widget', 'action' => 'profile-info', 'subject' => $this->subject()->getGuid(), 'format' => 'html'), 'default', true); ?>',
        data: {
        },
        success: function(responseHTML) {
          if(scriptJquery('#sitepageevent_profile_index-main-left-sitepageevent_profile_info')) {
            scriptJquery('#sitepageevent_profile_index-main-left-sitepageevent_profile_info').html(responseHTML);
          }
        }  
      }));
    }
  </script>

  <h3>
    <?php echo $this->translate('Your RSVP'); ?>
  </h3>
  <form class="sitepageevent_rsvp_form" action="<?php echo $this->url() ?>" method="post" onsubmit="return false;">
    <div class="sitepageevents_rsvp" id="rsvp_options">
      <div class="sitepageevent_radio" id="sitepageevent_radio_2">
        <input id="rsvp_option_2" type="radio" class="rsvp_option" name="rsvp_options" <?php if ($this->rsvp == 2): ?>checked="true"<?php endif; ?> value="2" /><?php echo $this->translate('Attending'); ?>
      </div>
      <div class="sitepageevent_radio" id="sitepageevent_radio_1">
        <input id="rsvp_option_1" type="radio" class="rsvp_option" name="rsvp_options" <?php if ($this->rsvp == 1): ?>checked="true"<?php endif; ?> value="1" /><?php echo $this->translate('Maybe Attending'); ?>
      </div>
      <div class="sitepageevent_radio" id="sitepageevent_radio_0">
        <input id="rsvp_option_0" type="radio" class="rsvp_option" name="rsvp_options" <?php if ($this->rsvp == 0): ?>checked="true"<?php endif; ?> value="0" /><?php echo $this->translate('Not Attending'); ?>
      </div>
    </div>
  </form>
<?php endif; ?>
