<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteevent
 * @copyright  Copyright 2013-2014 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: manage-leaders.tpl 6590 2014-01-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
$headScript = new Zend_View_Helper_HeadScript();
$headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
?>
<script type="text/javascript" >
    var submitformajax = 1;
</script>
<?php include_once APPLICATION_PATH . '/application/modules/Siteevent/views/scripts/_DashboardNavigation.tpl'; ?>
<div class="siteevent_dashboard_content">
    <?php if (empty($this->is_ajax)) : ?>
        <div class="layout_middle">
            <?php echo $this->partial('application/modules/Siteevent/views/scripts/dashboard/header.tpl', array('siteevent' => $this->siteevent)); ?>
            <div class="siteevent_edit_content">
                <div id="show_tab_content">
                <?php endif; ?> 
                <?php $this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Siteevent/externals/scripts/core.js'); ?>
                <div class="siteevent_form">
                    <div>
                        <div>
                            <div class="siteevent_leaders">
                                <h3> <?php echo $this->translate('Manage Leaders'); ?> </h3>
                                <p class="form-description"><?php echo $this->translate("Below you can see all the leaders who can manage your event, like you can do. You can add new guests as leader of this event and remove any existing ones. Note that leaders selected by you for this page will get complete authority like you to manage this event, including deleting it. Thus you should be specific in selecting them.") ?></p>
                                <br />
                                <?php foreach ($this->members as $member): ?>

                                    <div id='<?php echo $member->user_id ?>_page_main'  class='siteevent_leaders_list'>
                                        <div class='siteevent_leaders_thumb' id='<?php echo $member->user_id ?>_pagethumb'>
                                            <?php echo $this->htmlLink($member->getHref(), $this->itemPhoto($member->getOwner(), 'thumb.icon')) ?>
                                        </div> 
                                        <div id='<?php echo $member->user_id ?>_page' class="siteevent_leaders_detail">
                                            <?php if ($this->siteevent->owner_id != $member->user_id): ?>
                                                <div class="siteevent_leaders_cancel">

                                                    <?php if ($this->owner_id != $member->user_id) : ?>
                                                        <span class="siteevent_link_wrap mright5">
                                                            <i class="siteevent_icon icon_siteevents_demote"></i>
                                                            <?php
                                                            echo $this->htmlLink(array('route' => 'siteevent_extended', 'controller' => 'member', 'action' => 'demote', 'event_id' => $this->siteevent->getIdentity(), 'user_id' => $member->getIdentity()), $this->translate('Remove as Leader'), array(
                                                                //'class' => 'buttonlink smoothbox icon_siteevent_demote'
                                                                'class' => ' smoothbox'
                                                            ))
                                                            ?>
                                                        </span>
                                                    <?php endif; ?>
                                                </div>
                                            <?php endif; ?>
                                            <span><?php echo $this->htmlLink($member->getHref(), $member->getTitle()) ?></span>
                                        </div>
                                    </div>
                                <?php endforeach; ?>
                            </div>

                            <input type="hidden" id='count_div' value='<?php echo engine_count($this->members) ?>' />
                            <form method='post' class="global_form mtop10" action='<?php echo $this->url(array('controller' => 'member', 'action' => 'manage-leaders', 'event_id' => $this->siteevent->event_id), 'siteevent_extended') ?>'>
                                <div class="fleft">
                                    <div>
                                        <?php if (!empty($this->message)): ?>
                                            <div class="tip">
                                                <span>
                                                    <?php echo $this->message; ?>
                                                </span>
                                            </div>
                                        <?php endif; ?>
                                        <div class="siteevent_leaders_input">
                                            <?php echo $this->translate("Start typing the name of the guest...") ?> <br />	
                                            <input type="text" id="searchtext" name="searchtext" value="" />
                                            <input type="hidden" id="user_id" name="user_id" />
                                        </div>
                                        <div class="siteevent_leaders_button">	
                                            <button id="promoteButton" type="submit" disabled="disabled"  name="submit"><?php echo $this->translate("Make Event Leader") ?></button>
                                        </div>	
                                    </div>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
                <br />	
                <div id="show_tab_content_child">
                </div>
                <?php if (empty($this->is_ajax)) : ?>
                </div>
            </div>
        </div>
    <?php endif; ?> 	
</div>    
<?php
?>

<script type="text/javascript">
    en4.core.runonce.add(function()
    {

            var contentAutocomplete =scriptJquery('#searchtext').selectize({

            maxItems: 1,
            valueField: 'label',
            labelField: 'label',
            searchField: 'label',
            create: true,
                render: {
                option: function(token, escape) {
                             var content = '';
                                    content = content + `
                               <li class="selectize-search" >
                               ${token.photo}
                               <div>
                               ${token.label}
                               </div>
                               <input type="hidden" value="${token}"/>
                               </li>
                                `;
                            return content;
                    }
               },
               onItemAdd: function(value, $item) {
                var current_values = scriptJquery('#user_id').val();
                if(!current_values) current_values = this.options[value].id;
                else current_values = this.options[value].id;
                scriptJquery('#user_id').val(current_values);
                scriptJquery('#promoteButton').prop('disabled', false);
          },
              load: function(query, callback) {
                if (!query.length) return callback();
                scriptJquery.ajax({
                  url: '<?php echo $this->url(array('controller' => 'member', 'action' => 'manage-auto-suggest', 'event_id' => $this->siteevent->event_id), 'siteevent_extended', true) ?>',
                  data: { text: query },
                  success: function (token) {
                    callback(token);
                  },
                  error: function () {
                    callback([]);
                  }
                });
              }
        });

    });
</script>

<style type="text/css">
    .global_form > div > div{background:none;border:none;padding:0px;}
</style>
