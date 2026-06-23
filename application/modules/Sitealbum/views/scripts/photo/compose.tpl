<?php
/**
 * SocialEngine
 *
 * @category   Application_Core
 * @package    Sitealbum
 * @copyright  Copyright 2006-2010 Webligo Developments
 * @license    http://www.socialengine.com/license/
 * @version    $Id: compose.tpl 10110 2013-10-31 02:04:11Z andres $
 * @author     John
 */
?>
<?php
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
$headScript = new Zend_View_Helper_HeadScript();
$headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
?>
<script type="text/javascript">

  // Populate data
  var maxRecipients = <?php echo sprintf("%d", $this->maxRecipients) ?> || 10;
  var to = {
    id: false,
    type: false,
    guid: false,
    title: false
  };
  var isPopulated = false;

  en4.core.runonce.add(function() {
    if (!isPopulated) { // NOT POPULATED
      scriptJquery('#to').selectize({
        maxItems: 1,
        valueField: 'label',
        labelField: 'label',
        searchField: 'label',
        render: {
          option: function(item, escape) {
            if (typeof item.label != 'undefined') {
              let content = `<div id=${item.id} class="autocompleter-choices1">`;
              if (typeof item.photo != 'undefined') {
                content += `<span class="autocompleter-choice1">${item.photo}</span>`;  
              }
              content += `<span class="autocompleter-choice1">${item.label}</span></div>`;
              return content;
            }
          }
        },
        onItemAdd: function(value, $item) {
          scriptJquery('#toValues').val(this.options[value].id);
          if (scriptJquery('#to').val().length >= maxRecipients) {
            scriptJquery('#to').disabled = true;
          }
        },
        load: function(query, callback) {
          if (!query.length) return callback();
          scriptJquery.ajax({
            url: '<?php echo $this->url(array('module' => 'user', 'controller' => 'friends', 'action' => 'suggest'), 'default', true) ?>',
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

      new Composer.OverText(scriptJquery('#to'), {
        'textOverride': '<?php echo $this->translate('Start typing...') ?>',
        'element': 'label',
        'isPlainText': true,
        'positionOptions': {
          position: (en4.orientation == 'rtl' ? 'upperRight' : 'upperLeft'),
          edge: (en4.orientation == 'rtl' ? 'upperRight' : 'upperLeft'),
          offset: {
            x: (en4.orientation == 'rtl' ? -4 : 4),
            y: 2
          }
        }
      });

    }
  });
</script>

<?php
$this->headScript()->appendFile($this->layout()->staticBaseUrl . 'externals/mdetect/mdetect' . ( APPLICATION_ENV != 'development' ? '.min' : '' ) . '.js')
        ->appendFile($this->layout()->staticBaseUrl . 'application/modules/Core/externals/scripts/composer.js');
?>

<script type="text/javascript">
  var composeInstance;
  en4.core.runonce.add(function() {
    if ('<?php
$id = Engine_Api::_()->user()->getViewer()->level_id;
echo Engine_Api::_()->getDbtable('permissions', 'authorization')->getAllowed('messages', $id, 'editor');
?>' == 'plaintext') {
      if (!Browser.Engine.trident && !DetectMobileQuick() && !DetectIpad()) {
        composeInstance = new Composer('body', {
          overText: false,
          baseHref: '<?php echo $this->baseUrl() ?>',
          hideSubmitOnBlur: false,
          allowEmptyWithAttachment: false,
          submitElement: 'submit',
          type: 'message'
        });
      }
    }
  });
</script>
<?php echo $this->form->render($this) ?>
<a href="javascript:void(0);" onclick="javascript:parent.Smoothbox.close();" class="popup_close fright"></a>

