<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteevent
 * @copyright  Copyright 2013-2014 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: field-create.tpl 6590 2014-01-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
$headScript = new Zend_View_Helper_HeadScript();
$headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
?>
<script>
    function toggle_field(id, id2) {
        var state = document.getElementById(id).style.display;
        if (state == 'block') {
            document.getElementById(id).setAttribute('style','display:none');
            document.getElementById(id2).setAttribute('style','display:block');
            document.getElementById("map-field-button").setAttribute("class", "admin_button_disabled");
            document.getElementById("create-field-button").setAttribute("class", "");
        } else {
            document.getElementById(id).setAttribute('style','display:block');
            document.getElementById(id2).setAttribute('style','display:none');
            document.getElementById("create-field-button").setAttribute("class", "admin_button_disabled");
            document.getElementById("map-field-button").setAttribute("class", "");
        }
    }
</script>
<?php if ($this->form): ?>


    <?php if (!empty($this->formAlt)): ?>
        <div id="select-action" style="padding: 10px 15px 0px 15px">
            <button id="create-field-button" onclick="toggle_field('map-field', 'create-field');">
                <?php echo $this->translate('Create New') ?>
            </button>
            <button id="map-field-button" class="admin_button_disabled" onclick="toggle_field('map-field', 'create-field');">
                <?php echo $this->translate('Duplicate Existing') ?>
            </button>
        </div>
    <?php endif; ?>

    <div id="create-field">
        <?php echo $this->form->render($this) ?>
    </div>

    <?php if (!empty($this->formAlt)): ?>
        <div id="map-field" style="display: none;">
            <?php echo $this->formAlt->render($this) ?>
        </div>
    <?php endif; ?>

<?php else: ?>

    <div class="global_form_popup_message">
        <?php echo $this->translate("Your changes have been saved.") ?>
    </div>

    <script type="text/javascript">
        parent.onFieldCreate(
    <?php echo Zend_Json::encode($this->field) ?>,
    <?php echo Zend_Json::encode($this->htmlArr) ?>
        );
        (function() {
            parent.Smoothbox.close();
        }).delay(1000);
    </script>

<?php endif; ?>