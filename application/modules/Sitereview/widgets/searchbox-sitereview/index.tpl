<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitereview
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 6590 2013-04-01 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
 ?>
<?php 
	$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl
  	              . 'application/modules/Sitereview/externals/styles/style_sitereview.css');
?>
<ul class="seaocore_sidebar_list">
	<li>
		<?php echo $this->form->setAttrib('class', 'sitereview-search-box')->render($this) ?>
	</li>
</ul>	

<?php
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
$headScript = new Zend_View_Helper_HeadScript();
$headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
?>

<script type="text/javascript">
  en4.core.runonce.add(function()
  {
    var item_count = 0;

    var contentAutocomplete =scriptJquery('#title').selectize({

        maxItems: 1,
        valueField: 'label',
        labelField: 'label',
        searchField: 'label',
        create: true,
            render: {
            option: function(token, escape) {

              if (typeof token.label != 'undefined') {
                var content = '';
                if (token.type == 'no_resuld_found') {
                   content = `<li class="option-listing"> <div class="option-choices">${token.label} </div></li>`;
                 }

                if (token.sitereview_url != 'seeMoreLink') {

                          content = content + `
                     <li class="selectize-search" sitereview_url= "${token.sitereview_url}" onMouseDown="getPageResults('${token.sitereview_url}')">
                     ${token.photo}
                     <div>
                     ${token.label}
                     </div>
                     <input type="hidden" value="${token}"/>
                     </li>
                      `;
                }

                if (token.sitereview_url == 'seeMoreLink') {

                    var titleAjax1 = token.label;
                    content = content +`<li id='stopevent'>
                    <div class="options-choices" onclick="Seemore()">${ '"' + titleAjax1 + '"'}</div></li>`;
                }

              return content;
              }             
            }
          },
          load: function(query, callback) {
            if (!query.length) return callback();
            scriptJquery.ajax({
              url: '<?php echo $this->url(array('module' => 'sitereview', 'controller' => 'index', 'action' => 'ajax-search'), "default", true) ?>',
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
  
  function Seemore() {
    scriptJquery('#stopevent').off('click');
    <?php if($this->listingtype_id > 0): ?>
    var url = '<?php echo $this->url(array('action' => 'index'), "sitereview_general_listtype_$this->listingtype_id", true); ?>';
  	window.location.href= url + "?search=" + encodeURIComponent(scriptJquery('#title').value);
    <?php endif; ?>
  }

  function getPageResults(url) {
    var listingtype_id = <?php echo $this->listingtype_id ?>;
    if(url != 'null' ) {
      if (url == 'seeMoreLink' && listingtype_id > 0) {
        Seemore();
      }
      else {
        window.location.href=url;
      }
    }
  }
</script>