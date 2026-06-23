<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteevent
 * @copyright  Copyright 2013-2014 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: _managequicklinks.tpl 6590 2014-01-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php $viewer = Engine_Api::_()->user()->getViewer();
$hasPackageEnable = Engine_Api::_()->siteevent()->hasPackageEnable();
?>

<?php if($this->managePage):?>
    <?php if($this->actionLinks && is_array($this->actionLinks) && (engine_in_array('events', $this->actionLinks) || engine_in_array('events', $this->actionLinks) || engine_in_array('birthday', $this->actionLinks) || engine_in_array('diaries', $this->actionLinks) || (engine_in_array('invites', $this->actionLinks) && $this->invite_count) || engine_in_array('createNewEvent', $this->actionLinks))) :?>
    <div class="siteevent_myevents_top o_hidden b_medium">
        <div class="fleft">
            <?php
            //SHOW EVENTS LINK 
            $birthday = Engine_Api::_()->getDbtable('modules', 'core')->isModuleEnabled('birthday');
            ?>
            <?php if($this->actionLinks && is_array($this->actionLinks) && engine_in_array('events', $this->actionLinks)):?>
                <span class="siteevent_link_wrap mright5 fleft">
                    <i class="siteevent_icon item_icon_siteevent_event"></i>
                    <a href="javascript:void(0);" onclick="                       
                                scriptJquery('#'+prevactiveadveventlink).removeClass('bold');this.setAttribute('class', 'bold');showeventlists(this);" class="bold" id="list_events_link">
                           <?php
                           echo $this->translate('Events') . '</a>';
                       ?>

                </span>
            <?php endif;?>
            <?php //SHOW THE BIRTHDAY LINK IF BIRTHDAY MODULE IS ENABLED   ?>
            <?php if($this->actionLinks && is_array($this->actionLinks) && engine_in_array('birthday', $this->actionLinks)):?>
                <?php
                if ($birthday) {
                    ?>
                    <span class="siteevent_link_wrap mright5 fleft">
                        <i class="siteevent_icon_strip siteevent_icon siteevent_icon_birthday"></i>
                        <a href="javascript:void(0);" onclick="scriptJquery('#'+prevactiveadveventlink).removeClass('bold');this.setAttribute('class', 'bold');getBirthdayList(this);" id="birthday_events_link">
                           <?php echo $this->translate('Birthdays'); ?>
                        </a>
                    </span>
                <?php } ?>
            <?php endif;?>
            <?php if($this->actionLinks && is_array($this->actionLinks) && engine_in_array('diaries', $this->actionLinks)):?>
            <?php  if (Engine_Api::_()->authorization()->isAllowed('siteevent_diary', $viewer, "view")) {?>

                  <span class="siteevent_link_wrap mright5 fleft">
                          <i class="siteevent_icon siteevent_icon_diary"></i>
                          <a href="javascript:void(0);" onclick="scriptJquery('#'+prevactiveadveventlink).removeClass('bold');this.setAttribute('class', 'bold');getMyDiaries(this);" id="diaries_events_link">
                             <?php echo $this->translate('Diaries'); ?>
                          </a>
                 </span>
                <?php } ?>
            <?php endif;?>
                    
            <?php if(!empty($this->showWaitlistLink)): ?>        
                <span class="siteevent_link_wrap mright5 fleft">
                    <i class="siteevent_icon siteevent_icon_list"></i>
                    <a href="javascript:void(0);" onclick="scriptJquery('#'+prevactiveadveventlink).removeClass('bold');scriptJquery(this).attr('class', 'bold');getEventsInWaitingList(scriptJquery(this));" id="inWaiting_events_link">
                       <?php echo $this->translate('Waitlist'); ?>
                    </a>
                </span>                   
            <?php endif;?>        
        </div>
        <div class="fright">
            <?php if($this->actionLinks && is_array($this->actionLinks) && engine_in_array('invites', $this->actionLinks)):?>
                <?php
                //SHOW INVITE COUNT
                if ($this->invite_count):
                    ?>
                    <span class="siteevent_link_wrap mright5">
                        <i class="siteevent_icon_strip siteevent_icon siteevent_icon_request"></i>
                        <a href="javascript:void(0);" onclick="getInvitedList('popup', <?php echo $this->invite_count; ?>)" class="bold mrigh5">
                            <?php echo $this->translate('Invites') . '  <span id="invite_count" class="invites_count">' . $this->invite_count . '</span>'; ?>
                        </a>
                    </span>&nbsp;&nbsp;
                <?php endif; ?>    
            <?php endif; ?>  
            <?php if($this->actionLinks && is_array($this->actionLinks) && engine_in_array('createNewEvent', $this->actionLinks)):?>
            <?php
            //SHOW CREATE EVENT LINK 
            if (Engine_Api::_()->authorization()->isAllowed('siteevent_event', $this->viewer(), "create")):
                ?>
                <?php if ($this->quick): ?>
                    <?php if (Engine_Api::_()->getApi('settings', 'core')->getSetting('siteevent.location', 1)): ?>
                        <?php
                        $apiKey = Engine_Api::_()->seaocore()->getGoogleMapApiKey();
                        $this->headScript()->appendFile("https://maps.googleapis.com/maps/api/js?libraries=places&key=$apiKey");
                        ?>
                    <?php endif; ?>
                    <script type="text/javascript">
                            scriptJquery.ajax('<?php echo $this->tinyMCESEAO()->addJS(true) ?>');
                    </script>
                    <span class="siteevent_link_wrap mright5">
                        <i class="siteevent_icon icon_siteevent_add"></i>
                        <?php if ($hasPackageEnable):?>
                        <a href='<?php echo $this->url(array('action' => 'index'), "siteevent_package", true) ?>' class="bold" ><?php echo $this->translate("Create New Event"); ?></a>
                    <?php else:?>
                        <a href='<?php echo $this->url(array('action' => 'create'), "siteevent_general", true) ?>' class="bold seao_smoothbox"><?php echo $this->translate("Create New Event"); ?></a>
                        <?php endif; ?>
                    </span>
                <?php else: ?>
                    <span class="siteevent_link_wrap mright5">
                        <i class="siteevent_icon icon_siteevent_add"></i>
                        <?php if ($hasPackageEnable):?>
                        <a href='<?php echo $this->url(array('action' => 'index'), "siteevent_package", true) ?>' class="bold" ><?php echo $this->translate("Create New Event"); ?></a>
                    <?php else:?>
                        <a href='<?php echo $this->url(array('action' => 'create'), "siteevent_general", true) ?>' class="bold"><?php echo $this->translate("Create New Event"); ?></a> 
                    <?php endif; ?>
                    </span>
                <?php endif; ?>
                    
                    
            <?php endif; ?>
        <?php endif; ?> 
        </div>
    </div>
     <?php endif;?>
<?php else :?>
    <?php if($this->actionLinks && is_array($this->actionLinks) && (engine_in_array('events', $this->actionLinks) || engine_in_array('events', $this->actionLinks) || engine_in_array('birthday', $this->actionLinks) || engine_in_array('diaries', $this->actionLinks) || (engine_in_array('invites', $this->actionLinks) && $this->invite_count) || engine_in_array('createNewEvent', $this->actionLinks))) :?>
    <div class="siteevent_myevents_top o_hidden b_medium">
        <div class="fleft">
            <?php
            //SHOW EVENTS LINK 
            $birthday = Engine_Api::_()->getDbtable('modules', 'core')->isModuleEnabled('birthday');
            ?>
            <?php if($this->actionLinks && is_array($this->actionLinks) && engine_in_array('events', $this->actionLinks)):?>
                <span class="siteevent_link_wrap mright5">
                    <i class="siteevent_icon item_icon_siteevent_event"></i>
                    <a href="javascript:void(0);" onclick="                       
                                scriptJquery('#'+prevactiveadveventlink).removeClass('bold');scriptJquery(this).attr('class', 'bold');showeventlists(scriptJquery(this));" class="bold" id="list_events_link">
                           <?php
                           echo $this->translate('Events') . '</a>';
                       ?>

                </span>
            <?php endif;?>
            <?php //SHOW THE BIRTHDAY LINK IF BIRTHDAY MODULE IS ENABLED   ?>
            <?php if($this->actionLinks && is_array($this->actionLinks) && engine_in_array('birthday', $this->actionLinks)):?>
                <?php
                if ($birthday) {
                    ?>
                    <span class="siteevent_link_wrap mright5">
                        <i class="siteevent_icon_strip siteevent_icon siteevent_icon_birthday"></i>
                        <a href="javascript:void(0);" onclick="scriptJquery('#'+prevactiveadveventlink).removeClass('bold');this.setAttribute('class', 'bold');getBirthdayList(this);" id="birthday_events_link">
                           <?php echo $this->translate('Birthdays'); ?>
                        </a>
                    </span>
                <?php } ?>
            <?php endif;?>
            <?php if($this->actionLinks && is_array($this->actionLinks) && engine_in_array('diaries', $this->actionLinks)):?>
            <?php  if (Engine_Api::_()->authorization()->isAllowed('siteevent_diary', $viewer, "view")) {?>

                  <span class="siteevent_link_wrap mright5">
                          <i class="siteevent_icon siteevent_icon_diary"></i>
                          <a href="javascript:void(0);" onclick="scriptJquery('#'+prevactiveadveventlink).removeClass('bold');scriptJquery(this).attr('class', 'bold');getMyDiaries(scriptJquery(this));" id="diaries_events_link">
                             <?php echo $this->translate('Diaries'); ?>
                          </a>
                 </span>
                <?php } ?>
            <?php endif;?>
                    
            <?php if(!empty($this->showWaitlistLink)): ?>        
                <span class="siteevent_link_wrap mright5">
                    <i class="siteevent_icon_strip siteevent_icon item_icon_siteevent_event"></i>
                    <a href="javascript:void(0);" onclick="scriptJquery('#'+prevactiveadveventlink).removeClass('bold');this.setAttribute('class', 'bold');getEventsInWaitingList(this);" id="inWaiting_events_link">
                       <?php echo $this->translate('Waitlist'); ?>
                    </a>
                </span>                   
            <?php endif;?>                    
                    
        </div>
        <div class="fright">
            <?php if($this->actionLinks && is_array($this->actionLinks) && engine_in_array('invites', $this->actionLinks)):?>
                <?php
                //SHOW INVITE COUNT
                if ($this->invite_count):
                    ?>
                    <span class="siteevent_link_wrap mright5">
                        <i class="siteevent_icon_strip siteevent_icon siteevent_icon_request"></i>
                        <a href="javascript:void(0);" onclick="getInvitedList('popup', <?php echo $this->invite_count; ?>)" class="bold mrigh5">
                            <?php echo $this->translate('Invites') . '  <span id="invite_count" class="invites_count">' . $this->invite_count . '</span>'; ?>
                        </a>
                    </span>&nbsp;&nbsp;
                <?php endif; ?>    
            <?php endif; ?>  
            <?php if($this->actionLinks && is_array($this->actionLinks) && engine_in_array('createNewEvent', $this->actionLinks)):?>
            <?php
            //SHOW CREATE EVENT LINK 
            if (Engine_Api::_()->authorization()->isAllowed('siteevent_event', $this->viewer(), "create")):
                ?>
                <?php if ($this->quick): ?>
                    <?php if (Engine_Api::_()->getApi('settings', 'core')->getSetting('siteevent.location', 1)): ?>
                        <?php
                        $apiKey = Engine_Api::_()->seaocore()->getGoogleMapApiKey();
                        $this->headScript()->appendFile("https://maps.googleapis.com/maps/api/js?libraries=places&key=$apiKey");
                        ?>
                    <?php endif; ?>
                    <script type="text/javascript">
                            scriptJquery.ajax('<?php echo $this->tinyMCESEAO()->addJS(true) ?>');
                    </script>
                    <span class="siteevent_link_wrap mright5">
                        <i class="siteevent_icon icon_siteevent_add"></i>
                        <?php if ($hasPackageEnable):?>
                        <a href='<?php echo $this->url(array('action' => 'index'), "siteevent_package", true) ?>' class="bold" ><?php echo $this->translate("Create New Event"); ?></a>
                    <?php else:?>
                        <a href='<?php echo $this->url(array('action' => 'create'), "siteevent_general", true) ?>' class="bold seao_smoothbox"><?php echo $this->translate("Create New Event"); ?></a>
                        <?php endif; ?>
                    </span>
                <?php else: ?>
                    <span class="siteevent_link_wrap mright5">
                        <i class="siteevent_icon icon_siteevent_add"></i>
                        <?php if ($hasPackageEnable):?>
                        <a href='<?php echo $this->url(array('action' => 'index'), "siteevent_package", true) ?>' class="bold" ><?php echo $this->translate("Create New Event"); ?></a>
                    <?php else:?>
                        <a href='<?php echo $this->url(array('action' => 'create'), "siteevent_general", true) ?>' class="bold"><?php echo $this->translate("Create New Event"); ?></a> 
                    <?php endif; ?>
                    </span>
                <?php endif; ?>
            <?php endif; ?>
        <?php endif; ?> 
        </div>
    </div>
    <?php endif;?>
<?php endif;?>


<script>

    var invite_count = 0;
    var getInvitedList = function(type, invite_count, event_id) {
        invite_count = invite_count;
        if (typeof event_id == 'undefined')
            event_id = 0;
        if (type == 'popup') {
            SmoothboxSEAO.open('<div id="siteevent_dayevents" style="width:100%;min-height:70px"><div class="seaocore_content_loader" style="margin:20px auto 0;"></div></div>');
        }
        else if (type == 'invite') {
            scriptJquery('#calendar_invited_list').html('<div class="seaocore_content_loader" style="margin:10px auto;"></div>');
        }
        en4.core.request.send(scriptJquery.ajax({
            method: 'get',
            dataType:'html',
            url: en4.core.baseUrl + 'siteevent/index/get-invited-list-events',
            data: {
                'format': 'html',
                'subject': en4.core.subject.guid,
                type: type,
                invite_count: invite_count,
                event_id: event_id

            },
            success: function(responseHTML) {

                if (type == 'popup') {
                    if (scriptJquery('.seao_smoothbox_lightbox_overlay').isVisible() == 'true') {
                        parent.SmoothboxSEAO.close();
                        SmoothboxSEAO.open('<div id="siteevent_invitedlists" style="width:100%;">' + responseHTML + '</div>');
                    }
                }
                else {
                    scriptJquery('#calendar_invited_list').html(responseHTML);
                }
                SmoothboxSEAO.bind(scriptJquery('#calendar_invited_list'));
                //CHECK IF THE RESPONSE IS EMPTY

                if (scriptJquery('#calendar_invited_list').length) {
                    var liList = scriptJquery('#manage_events_' + type).find("ul li");
                    if (liList.length == 0)
                        scriptJquery('#calendar_invited_list').remove();
                }

            }


        }));

    }

    var eventcontainer;
    var prevactiveadveventlink = 'list_events_link';
    window.addEventListener('DOMContentLoaded', function() {

        if (scriptJquery('.layout_siteevent_manage_events_siteevent .siteevent_manage_event').length != 0)
            eventcontainer = scriptJquery('.layout_siteevent_manage_events_siteevent .siteevent_manage_event')
        else
            eventcontainer = scriptJquery('.layout_siteevent_mycalendar_siteevent .siteevent_manage_event');



    });

    var showeventlists = function() {
       prevactiveadveventlink = 'list_events_link';
        scriptJquery(eventcontainer).css('display', 'block');
        if (scriptJquery(document).find('.layout_right'))
            scriptJquery(document).find('.layout_right').css('display', 'block');
        if (scriptJquery('#birthday_lists').length != 0)
            scriptJquery('#birthday_lists').css('display', 'none');
        if (scriptJquery('#myDiaries_Lists').length != 0)
          scriptJquery('#myDiaries_Lists').css('display', 'none');  

    }
    
    var myDiaryURL = en4.core.baseUrl + 'widget/index/mod/siteevent/name/diary-browse?search_diary=my_diaries&viewType=list&isAjax=true';
    var getMyDiaries = function() {
        prevactiveadveventlink = 'diaries_events_link';
        scriptJquery(eventcontainer).css('display', 'none');
        if (scriptJquery('.layout_right').length)
            scriptJquery('.layout_right').css('display', 'none');
        if (scriptJquery('#birthday_lists').length != 0)
            scriptJquery('#birthday_lists').css('display', 'none');
        
        if (scriptJquery('#eventsInWaiting_lists').length != 0)
            scriptJquery('#eventsInWaiting_lists').css('display', 'none');
          
       //IF BIRTHDAY LIST IS ALREADY THERE THEN JUST SHOW THAT AND RETURN;
            if (scriptJquery('#myDiaries_Lists').length != 0){
                scriptJquery('#myDiaries_Lists').css('display', 'block');
            }
            else {

                scriptJquery('<div id="myDiaries_Lists"><div class="seaocore_content_loader" style="margin:30px auto 0;"></div></div>').injectSeaoCustom(scriptJquery(eventcontainer), 'after');
                // scriptJquery('<div id="myDiaries_Lists"><div class="seaocore_content_loader" style="margin:30px auto 0;"></div></div>').appendTo(eventcontainer);
                //CHECK IF QUERY STRING EXIST IN THE URL OR NOT
                var querystring = myDiaryURL.split('?');
                if(querystring.length != 2)
                  myDiaryURL = '?search_diary=my_diaries&viewType=list&isAjax=true';

                scriptJquery.ajax({
                    method: 'get',
                    dataType:'html',
                    url: myDiaryURL,
                    data: {
                        'format': 'html',
                        'subject': en4.core.subject.guid
                    },
                    success: function( responseHTML) {

                        scriptJquery('#myDiaries_Lists').html(responseHTML);
                        if(scriptJquery('#myDiaries_Lists').find('.seaocore_tab_select_wrapper').length > 0){
                            scriptJquery('#myDiaries_Lists').find('.seaocore_tab_select_wrapper').each(function(el) {
                              el.css('display', 'none');
                              
                            });
                        }

                       
                        scriptJquery('#myDiaries_Lists').find('ul.paginationControl li').each(function(el) {
                          el.find('a').on('click', function(e) {
                            e.stopPropagation();
                            myDiaryURL =  this.href ;                           
                           scriptJquery('#myDiaries_Lists').remove(); 
                           getMyDiaries();
                          });
                        
                        });

                    }



                });

            }    

    }

<?php if ($birthday) : ?>
var birthdayListUrl = '<?php echo $this->url(array('action' => 'view'), 'birthday_extended', true); ?>';
        var getBirthdayList = function() {

            prevactiveadveventlink = 'birthday_events_link';
            //HIDE THE EVENT DISPLAY
            scriptJquery('#'+eventcontainer).css('display', 'none');
            if (scriptJquery('#myDiaries_Lists').length != 0)
              scriptJquery('#myDiaries_Lists').css('display', 'none');
            if (scriptJquery('#eventsInWaiting_lists').length != 0)
                scriptJquery('#eventsInWaiting_lists').css('display', 'none');             
            if (document.find('.layout_right'))
                document.find('.layout_right').css('display', 'none');

            //IF BIRTHDAY LIST IS ALREADY THERE THEN JUST SHOW THAT AND RETURN;
            if (scriptJquery('#birthday_lists').length != 0)
                scriptJquery('#birthday_lists').css('display', 'block');
            else {


                scriptJquery('<div id="birthday_lists"><div class="seaocore_content_loader" style="margin:30px auto 0;"></div></div>').appendTo(scriptJquery('#'+eventcontainer), 'after');

                en4.core.request.send(scriptJquery.ajax({
                    method: 'get',
                    dataType:'html',
                    url: birthdayListUrl,
                    data: {
                        'format': 'html',
                        'subject': en4.core.subject.guid
                    },
                    success: function(responseHTML) {

                        scriptJquery('#birthday_lists').html(responseHTML);
                        if(scriptJquery('#birthday_listings_next').length) {
                          scriptJquery('#birthday_listings_next').find('a.icon_next').erase('onclick').on('click', function(e) {
                            e.stopPropagation();
                            birthdayListUrl = en4.core.baseUrl + "birthday/index/view/startindex/" + next_start + "/page/" + (parseInt(birthdayPage) + parseInt(1));                     
                           scriptJquery('#birthday_lists').remove(); 
                           getBirthdayList();
                          });
                        }
                        if(scriptJquery('#birthday_listings_previous').length) {
                          scriptJquery('#birthday_listings_previous').find('a.icon_previous').erase('onclick').on('click', function(e) {
                            e.stopPropagation();
                            birthdayListUrl = en4.core.baseUrl + "birthday/index/view/startindex/" + prev_start + "/page/" + (parseInt(birthdayPage) - parseInt(1));                     
                           scriptJquery('#birthday_lists').remove(); 
                           getBirthdayList();
                          });
                        }                      

                    }



                }));

            }
        }
<?php endif; ?>
    
		var eventsInWaitingUrl = '<?php echo $this->url(array('controller' => 'waitlist', 'action' => 'events-in-waiting'), 'siteevent_extended', true); ?>';
        var getEventsInWaitingList = function() {

            prevactiveadveventlink = 'inWaiting_events_link';
            //HIDE THE EVENT DISPLAY
            scriptJquery('#'+eventcontainer).css('display', 'none');
            if (scriptJquery('#myDiaries_Lists').length != 0)
              scriptJquery('#myDiaries_Lists').css('display', 'none');
       
            if (document.find('.layout_right'))
                document.find('.layout_right').css('display', 'none');

            //IF BIRTHDAY LIST IS ALREADY THERE THEN JUST SHOW THAT AND RETURN;
            if (scriptJquery('#eventsInWaiting_lists').length != 0)
                scriptJquery('#eventsInWaiting_lists').css('display', 'block');
            else {

                scriptJquery('<div id="eventsInWaiting_lists"><div class="seaocore_content_loader" style="margin:30px auto 0;"></div></div>').appendTo(scriptJquery('#'+eventcontainer), 'after');

                en4.core.request.send(scriptJquery.ajax({
                    method: 'get',
                    dataType:'html',
                    url: eventsInWaitingUrl,
                    data: {
                        'format': 'html',
                        'subject': en4.core.subject.guid
                    },
                    success: function(responseHTML) {

                        scriptJquery('#eventsInWaiting_lists').html(responseHTML);
                        if(scriptJquery('#eventsInWaiting_listings_next').length) {
                          scriptJquery('#eventsInWaiting_listings_next').find('a.icon_next').erase('onclick').on('click', function(e) {
                            e.stopPropagation();
                            eventsInWaitingUrl = en4.core.baseUrl + "birthday/index/view/startindex/" + next_start + "/page/" + (parseInt(eventsInWaitingPage) + parseInt(1));                     
                           scriptJquery('#eventsInWaiting_lists').remove(); 
                           getEventsInWaitingList();
                          });
                        }
                        if(scriptJquery('#eventsInWaiting_listings_previous').length) {
                          scriptJquery('#eventsInWaiting_listings_previous').find('a.icon_previous').erase('onclick').on('click', function(e) {
                            e.stopPropagation();
                            eventsInWaitingUrl = en4.core.baseUrl + "birthday/index/view/startindex/" + prev_start + "/page/" + (parseInt(eventsInWaitingPage) - parseInt(1));                     
                           scriptJquery('#eventsInWaiting_lists').remove(); 
                           getEventsInWaitingList();
                          });
                        }                      

                    }



                }));

            }
        }                

</script>