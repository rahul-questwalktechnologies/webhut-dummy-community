<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteevent
 * @copyright  Copyright 2013-2014 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: profile.tpl 6590 2014-01-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<script type="text/javascript">
    var srtabContainerSwitch = window.srtabContainerSwitch = function(element) {
        if (element.tagName.toLowerCase() == 'a') {
            element = element.parent('li');
        }
        var myContainer = element.parent('.tabs_parent').parent();
        myContainer.find('ul > li').removeClass('active');
        element.children('class').split(' ').forEach(function(className) {
            className = className.trim();
            if (className.match(/^tab_[0-9]+$/)) {
                element.addClass('active');
                window.location.hash = 'siteevent_' + className;
            }
        });
    }
    en4.core.runonce.add(function() {
        var myContainer = scriptJquery('#main_tabs').parent('.tabs_parent').parent();
        myContainer.children('div:not(.tabs_alt)').css('display', 'block');
        myContainer.children('div:not(.tabs_alt)').forEach(function(el) {
            scriptJquery(el).children('class').split(' ').forEach(function(className) {
                className = className.trim();
                if (className.match(/^tab_[0-9]+$/)) {
                    var liContent = scriptJquery('#main_tabs').find('li.' + className);
                    var link = liContent.find('a');
                    if (link == null)
                        link = liContent;
                    var onClick = link.children('onclick');
                    if (onClick) {
                        link.attr('onclick', 'sr' + onClick);
                    }
                    var html = link.children('html');
                    scriptJquery.crtEle('h3', {
                        'id': 'siteevent_' + className,
                        'class': 'siteevent_tab_heading',
                    }).html(link.children('html')).appendTo(scriptJquery(el), 'top');

                }
            });
        });
    });
</script>
