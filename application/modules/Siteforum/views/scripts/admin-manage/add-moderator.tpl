<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteforum
 * @copyright  Copyright 2015-2016 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: add-moderator.tpl 6590 2015-12-23 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php echo $this->form->render($this) ?>

<div class="siteforum_admin_manage_users">
    <ul id="user_list"></ul>
</div>
<script type="text/javascript">

    scriptJquery(document).ready( function () {
        scriptJquery('#siteforum_form_admin_moderator_create').on('keyup', function (event) {
             event.stopPropagation();
             event.preventDefault();
            updateUsers();
        });
    });

    function addModerator(user_id) {
        scriptJquery('#user_id').val(user_id);
        scriptJquery('#siteforum_form_admin_moderator_create').submit();
    }

    function updateUsers() {
        var request = en4.core.request.send(scriptJquery.ajax({
            dataType:'html',
            url: '<?php echo $this->url(array('module' => 'siteforum', 'controller' => 'manage', 'action' => 'user-search'), 'admin_default', true); ?>',
            method: 'GET',
            data: {
                format: 'html',
                page: '1',
                forum_id: <?php echo $this->siteforum->getIdentity(); ?>,
                username: scriptJquery('#username').val()
            },
            success: function (responseHTML) {
                if (responseHTML.length > 0) {
                    scriptJquery('#user_list').css('display', 'block');
                } else {
                    scriptJquery('#user_list').css('display', 'none');
                }
                scriptJquery('#user_list').html(responseHTML);
                //parent.Smoothbox.instance.doAutoResize();
                return false;
            }
        }));
    }
</script>
