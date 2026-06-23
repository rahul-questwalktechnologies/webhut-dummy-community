<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitereview
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: add-review-day-item.tpl 6590 2013-04-01 00:00:00Z SocialEngineAddOns $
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

    name = name.replace(/[\[]/,"\\\[").replace(/[\]]/,"\\\]");
    regexS = "[\\?&]"+name+"=([^&#]*)";
    regex = new RegExp(regexS);
    results = regex.exec (parent.window.location.href);

    if ( results == null ) {
        return "";
    } else {
        return results[1];
    }
	}

  en4.core.runonce.add(function()	{
    scriptJquery('#review_id-wrapper').css( 'display', 'none' );
		var pageId = getUrlParam('page');
    var contentAutocomplete =scriptJquery('#review_title').selectize({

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
                var current_values = scriptJquery('#review_id').val();
                if(!current_values) current_values = this.options[value].id;
                else current_values += "," + this.options[value].id;
                scriptJquery('#review_id').val(current_values);
                if (scriptJquery('#review_id').val().split(',').length >= 10) {
                    scriptJquery('#review_title').prop('disabled', true);
                }
          },
          load: function(query, callback) {
            if (!query.length) return callback();
            scriptJquery.ajax({
              url: '<?php echo $this->url(array('module' => 'sitereview', 'controller' => 'admin-settings', 'action' => 'get-reviews'), 'default', true) ?>',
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

<div class="form-wrapper">
	<div class="form-label"></div>
	<div id="review_title-element" class="form-element">
	  <?php echo "Start typing the name of the Review."; ?>
		<input type="text" style="width:300px;" class="text" value="" id="review_title" name="review_title">
	</div>
</div>