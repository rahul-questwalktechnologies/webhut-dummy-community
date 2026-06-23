<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteforum
 * @copyright  Copyright 2015-2016 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: topic-create.tpl 6590 2015-12-23 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php
    $this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
    $headScript = new Zend_View_Helper_HeadScript();
    $headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
    ?>
<script type="text/javascript">
    function showUploader()
    {
        scriptJquery('#photo').css('display', 'block');
        scriptJquery('#photo-label').css('display', 'none');
    }
</script>

<?php echo $this->form->render($this) ?>

<script type="text/javascript">
    scriptJquery('.core_main_siteforum').parent().addClass('active');
</script>
<script type="text/javascript">
  en4.core.runonce.add(function()
  {
    scriptJquery('#tags').selectize({
      maxItems: 10,
      valueField: 'label',
      labelField: 'label',
      searchField: 'label',
      create: true,
      load: function(query, callback) {
        if (!query.length) return callback();
        scriptJquery.ajax({
          url: '<?php echo $this->url(array('controller' => 'tag', 'action' => 'suggest'), 'default', true) ?>',
          data: { text: query },
          success: function (transformed) {
            callback(transformed);
          },
          error: function () {
            callback([]);
          }
        });
      }
    });
  });
</script>