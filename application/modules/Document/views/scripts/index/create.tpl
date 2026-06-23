<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Document
 * @copyright  Copyright 2016-2017 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: create.tpl 6590 2016-07-12 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php
  $this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
  $headScript = new Zend_View_Helper_HeadScript();
  $headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
?>

<script type="text/javascript">
  en4.core.runonce.add(function() {

    if(document.getElementById('tags')) {
      var contentAutocomplete = scriptJquery('#tags').selectize({
        maxItems: 10,
        valueField: 'label',
        labelField: 'label',
        searchField: 'label',
        create: true,
        render: {
          option: function(item, escape) {
            if (typeof item.label != 'undefined') {
              return `<div id=${item.id} class="autocompleter-choices1">
                <span class="autocompleter-choice1">${item.label}</span>
              </div>`;
            }
          }
        },
        load: function(query, callback) {
          if (!query.length) return callback();
          scriptJquery.ajax({
            url: '<?php echo $this->url(array('controller' => 'tag', 'action' => 'suggest'), 'default', true) ?>',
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
    }
  
    scriptJquery(contentAutocomplete).on('change', function(e) {
      document.getElementById('tags').value = this.value;
    });
  
  });

    function hidebutton() {
        if (document.getElementById('submit_button'))
            document.getElementById('submit_button').style.display = 'none';
        if (document.getElementById('loading_img'))
            document.getElementById('loading_img').style.display = 'block';
    }

    function showlightbox() {
        document.getElementById('light').style.display = 'block';
        document.getElementById('fade').style.display = 'block';
    }
</script>

<?php if ($this->excep_error == 1): ?>
    <ul class="form-errors">
        <li style="font-size:12px;">
            <?php echo $this->excep_message ?>
        </li>
    </ul>
<?php endif; ?>

<?php if ($this->is_error == 1): ?>
    <ul class="form-errors">
        <li style="font-size:12px;">
            <?php echo $this->api_error ?>
        </li>
    </ul>
<?php endif; ?>

<?php if ($this->parentTypeItem): ?>
    <div class="document_view_head">
        <?php echo $this->htmlLink($this->parentTypeItem->getHref(), $this->itemPhoto($this->parentTypeItem, 'thumb.icon', '', array('align' => 'left'))) ?>
        <h2>    
            <?php echo $this->parentTypeItem->__toString(); ?>  
            <?php echo $this->translate('&raquo; '); ?>
            <?php echo $this->htmlLink($this->parentTypeItem->getHref(array('tab' => $this->tab_selected_id)), $this->translate('Documents')) ?>
        </h2>
    </div>
<?php endif; ?>

<?php if ($this->error_doc_quata == 1): ?>
    <?php if ($this->viewer()->getIdentity() && $this->viewer()->level_id == 1): ?>
        <ul class="form-errors">
            <li style="font-size:12px;">
                
                <?php echo $this->translate("You have used full 15 GB free quota provided by Google Drive. Now, you need to increase your Google Drive space limit to upload new documents. Please <a href='https://support.google.com/drive/answer/2375123?hl=en' target='_blank'>click here</a> to read tutorial for your google drive space limit.");?>
            </li>
        </ul> 
    <?php else: ?>
        <ul class="form-errors">
            <li style="font-size:12px;">
                <?php echo $this->translate("Sorry, you can not create a new document right now. Please try again after sometime or contact us by filling the 'Contact Us' form using the 'Contact' link available in the footer of our site."); ?>
            </li>
        </ul>
    <?php endif; ?>
<?php else: ?>
    <?php if (!$this->gdSEMedia): ?>
        <?php if ($this->viewer()->getIdentity() && $this->viewer()->level_id == 1): ?>
            <ul class="form-errors">
                <li style="font-size:12px;">
                    <?php echo $this->translate("Please configure Google Drive Api Key to start uploading new documents."); ?>
                </li>
            </ul> 
        <?php else: ?>
            <ul class="form-errors">
                <li style="font-size:12px;">
                    <?php echo $this->translate("Sorry, you can not create a new document right now. Please try again after sometime or contact us by filling the 'Contact Us' form using the 'Contact' link available in the footer of our site."); ?>
                </li>
            </ul>
        <?php endif; ?>
    <?php else: ?>
        <?php if ($this->error_doc_limit == 1): ?>
            <ul class="form-errors">
                <li style="font-size:12px;">
                    <?php echo $this->translate('You have reached the limit of creation of new documents. You cannot create more documents until you delete some old documents.'); ?>  
                </li>
            </ul> 
        <?php else: ?> 
            <?php
            echo $this->form->render($this);
            ?>
        <?php endif; ?>
    <?php endif; ?>

<?php endif; ?>

<?php
/* Include the common user-end field switching javascript */
echo $this->partial('_jsSwitch.tpl', 'fields', array(
        //      'topLevelId' => (int) @$this->topLevelId,
        //      'topLevelValue' => (int) @$this->topLevelValue
))
?>

<div id="light" class="document_uploading_white_content">
    <?php echo $this->translate('Uploading'); ?>
    <img src="<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Document/externals/images/document-uploading.gif" alt="" />
</div>

<div id="fade" class="document_uploading_black_overlay"></div>

<script type="text/javascript">

    var getProfileType = function (category_id) {

        var mapping = <?php echo Zend_Json_Encoder::encode(Engine_Api::_()->getDbTable('categories', 'document')->getMapping('profile_type')); ?>;
        for (i = 0; i < mapping.length; i++) {
            if (mapping[i].category_id == category_id)
                return mapping[i].profile_type;
        }
        return 0;
    }

    var defaultProfileId = '<?php echo '0_0_' . $this->defaultProfileId ?>' + '-wrapper';
    if (typeof (document.getElementById(defaultProfileId)) && typeof document.getElementById(defaultProfileId) != undefined) {
        scriptJquery( '#' + defaultProfileId).css('display', 'none');
    }

    window.addEventListener('DOMContentLoaded', function () {
        if (scriptJquery('#download_allow-wrapper').length)
            scriptJquery('#download_allow-wrapper').css('display', (scriptJquery('#download_allow-wrapper').val() == 'public' ? 'none' : 'block'));
        if (scriptJquery('#email_allow-wrapper').length)
            scriptJquery('#email_allow-wrapper').css('display', (scriptJquery('#email_allow-wrapper').val() == 'public' ? 'none' : 'block'));
        changeFields(scriptJquery('#<?php echo '0_0_' . $this->defaultProfileId ?>'));
    });
</script>

<style type="text/css">
    .document_view_head{
        padding-bottom:5px;
        overflow:auto;
        margin-bottom:10px;
    }
    .document_view_head h2{
        font-size: 17px;
        letter-spacing: normal;
        overflow: hidden;
        margin-bottom:3px;
    }
    .document_view_head > a{
        float:left;
    }
    .document_view_head img{
        float:left;
        margin-right:5px;
    }
</style>