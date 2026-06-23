<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteevent
 * @copyright  Copyright 2013-2014 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: choose-project.tpl 6590 2014-01-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<script type="text/javascript" >
    var submitformajax = 1;
</script>

<?php include_once APPLICATION_PATH . '/application/modules/Siteevent/views/scripts/_DashboardNavigation.tpl'; ?>

<div class="siteevent_dashboard_content">
    <?php echo $this->partial('application/modules/Siteevent/views/scripts/dashboard/header.tpl', array('siteevent' => $this->siteevent)); ?>
    <div class="siteevent_projects">
        <?php echo $this->form->render($this); ?>
        <?php echo $this->partial('application/modules/Sitecrowdfunding/views/scripts/_chooseProject.tpl', array('owner_id' => $this->owner_id, 'parent_type' => $this->parent_type)); ?>
    </div>
    <div id="show_tab_content_child"></div>
</div>
</div>