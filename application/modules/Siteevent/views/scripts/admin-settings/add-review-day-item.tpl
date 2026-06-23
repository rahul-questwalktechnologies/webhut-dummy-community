<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteevent
 * @copyright  Copyright 2013-2014 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: add-review-day-item.tpl 6590 2014-01-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php
  $this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
  $headScript = new Zend_View_Helper_HeadScript();
  $headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
?>

<script type="text/javascript">

    function getUrlParam(name) {
        var regexS;
        var regexl;
        var results;

        name = name.replace(/[\[]/, "\\\[").replace(/[\]]/, "\\\]");
        regexS = "[\\?&]" + name + "=([^&#]*)";
        regex = new RegExp(regexS);
        results = regex.exec(parent.window.location.href);

        if (results == null) {
            return "";
        } else {
            return results[1];
        }
    }

    en4.core.runonce.add(function() {
        scriptJquery('#review_id-wrapper').attr('style','display:none');
        var pageId = getUrlParam('page');

        if(document.getElementById('review_title')) {
        var contentAutocomplete = scriptJquery('#review_title').selectize({
            maxItems: 1,
            valueField: 'label',
            labelField: 'label',
            searchField: 'label',
            render: {
              option: function(item, escape) {
                if (typeof item.label != 'undefined') {
                  let content = `<div id=${item.id} class="autocompleter-choices1">`;
                  content += `<span class="autocompleter-choice1">${item.label}</span></div>`;
                  return content;
                }
              }
            },
            onItemAdd: function(value, $item) {
                document.getElementById('review_id').value = this.options[value].id;
            },
            load: function(query, callback) {
              if (!query.length) return callback();
              scriptJquery.ajax({
                url: '<?php echo $this->url(array('module' => 'siteevent', 'controller' => 'admin-settings', 'action' => 'get-reviews'), 'default', true) ?>',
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

    });
</script>

<div class="form-wrapper">
    <div class="form-label"></div>
    <div id="review_title-element" class="form-element">
        <?php echo "Start typing the name of the Review."; ?>
        <input type="text" style="width:300px;" class="text" value="" id="review_title" name="review_title">
    </div>
</div>