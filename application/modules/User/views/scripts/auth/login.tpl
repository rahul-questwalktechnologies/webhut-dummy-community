<?php
/**
 * SocialEngine
 *
 * @category   Application_Core
 * @package    User
 * @copyright  Copyright 2006-2020 Webligo Developments
 * @license    http://www.socialengine.com/license/
 * @version    $Id: login.tpl 9747 2012-07-26 02:08:08Z john $
 * @author     John
 */
?>
<div class="user_login_page">
  <?php $image = Engine_Api::_()->getApi('settings', 'core')->getSetting('core.general.landingimage', ''); ?>
  <?php $image = $image ? Engine_Api::_()->core()->getFileUrl($image) : 'application/modules/User/externals/images/login-bg.jpg'; ?>
  <!-- <div class="user_login_bg" style="background-image:url(<?php //echo $image; ?>);"></div> -->
  <div class="user_login_form">
    <h3>
      <?php echo $this->translate('Enter Details to Login'); ?>
    </h3>
    <?php echo $this->form->render($this) ?>
    <?php echo $this->htmlLink(array('route' => 'user_signup'), $this->translate('Not a Member? <b>Join</b>')) ?>
  </div>
</div>

<?php if(isset($this->communitySuccessUrl) && !empty($this->communitySuccessUrl)): ?>
<script type="text/javascript">
    var $j = jQuery.noConflict();
    $j(window).bind("load", function() {
           Smoothbox.open('<?php echo $this->communitySuccessUrl ?>');
        });
</script>
<?php endif; ?>

<script type="text/javascript">
    function startCountdown(targetDateString) {
    const countdownElement = document.getElementById('countdown');
    
    function updateCountdown() {
        const targetDate = new Date(targetDateString);
        const currentDate = new Date();
        const timeDiff = targetDate - currentDate;

        if (timeDiff <= 0) {
            countdownElement.innerHTML = "Countdown has ended!";
            return;
        }

        const days = Math.floor(timeDiff / (1000 * 60 * 60 * 24));
        const hours = Math.floor((timeDiff % (1000 * 60 * 60 * 24)) / (1000 * 60 * 60));
        const minutes = Math.floor((timeDiff % (1000 * 60 * 60)) / (1000 * 60));
        const seconds = Math.floor((timeDiff % (1000 * 60)) / 1000);

        countdownElement.innerHTML = `${days}d ${hours}h ${minutes}m ${seconds}s`;
    }

    updateCountdown(); // Initial call to display the countdown immediately
    setInterval(updateCountdown, 1000); // Update every second
}

// Pass the PHP date string to JavaScript
const targetDateString = document.getElementById('countdown').innerHTML; // Echo PHP date string
startCountdown(targetDateString);
</script>
