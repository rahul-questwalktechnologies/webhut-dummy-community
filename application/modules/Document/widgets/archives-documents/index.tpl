<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Document
 * @copyright  Copyright 2016-2017 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 6590 2016-07-12 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<script type="text/javascript">

    var dateAction = function (start_date, end_date) {
        var form = document.getElementById('filter_form_archives');
        scriptJquery('#filter_form_archives').find('#start_date').val(start_date);
        scriptJquery('#filter_form_archives').find('#end_date').val(end_date);
        scriptJquery('#filter_form_archives').submit();
    }

</script>

<form id='filter_form_archives' class='global_form_box' method='get' action='<?php echo $this->url(array('action' => 'browse'), 'document_browse', true) ?>' style='display: none;'>
    <input type="hidden" id="start_date" name="start_date"  value=""/>
    <input type="hidden" id="end_date" name="end_date"  value=""/>
</form>

<div class="seaocore_gutter_blocks">
    <ul class="seaocore_sidebar_list">
        <?php foreach ($this->archive_list as $archive): ?>
            <li>
                <a class="seaocore_icon_date" href='javascript:void(0);' onclick='javascript:dateAction(<?php echo $archive['date_start'] ?>, <?php echo $archive['date_end'] ?>);' <?php if ($this->start_date == $archive['date_start']) echo " style='font-weight: bold;'"; ?>><?php echo $archive['label'] ?></a>
            </li>
        <?php endforeach; ?>
    </ul>
</div>  

 