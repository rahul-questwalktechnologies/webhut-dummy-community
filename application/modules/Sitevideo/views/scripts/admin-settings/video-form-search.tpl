<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitevideo
 * @copyright  Copyright 2015-2016 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: video-form-search.tpl 6590 2016-3-3 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<h2>
    <?php echo $this->translate('Advanced Videos / Channels / Playlists Plugin'); ?>
</h2>
<?php if (engine_count($this->navigation)): ?>
    <div class='seaocore_admin_tabs'>
        <?php echo $this->navigation()->menu()->setContainer($this->navigation)->render() ?>
    </div>
<?php endif; ?>

<?php if (engine_count($this->navigationGeneral)): ?>
    <div class='seaocore_admin_tabs'>
        <?php echo $this->navigation()->menu()->setContainer($this->navigationGeneral)->render() ?>
    </div>
<?php endif; ?>
<h3>
    <?php echo $this->translate("Search Form Settings") ?>
</h3>

<p>
    <?php echo $this->translate('This page lists all the fields which will be displayed to the users in the search form widget at "Videos Home" and "Browse Videos". Below, you can set the sequence of items in the order in which they should appear to users in the search form. To do so, drag-and-drop the items vertically and click on "Save Order" to save the sequence. You can also hide / display the individual fields in this search form.') ?>
</p>
<br />
<form id='saveorder_form' method='post' action='<?php echo $this->url(array('action' => 'video-form-search')) ?>' style="overflow:hidden;">
    <input type='hidden'  name='order' id="order" value=''/>
    <div class="seaocore_admin_order_list" style="width:50%;">
        <div class="list_head">     
            <div style="width:45%;">
                <?php echo $this->translate("Item Label") ?>
            </div>
            <div style="width:45%;" class="admin_table_centered">
                <?php echo $this->translate("Hide / Display") ?>
            </div>
        </div>
        <div id='order-element'>
            <ul>
                <?php foreach ($this->searchForm as $item) : ?>
                    <li>
                        <input type='hidden'  name='order[]' value='<?php echo $item->searchformsetting_id; ?>'>
                        <div style="width:45%;">
                            <?php echo $this->translate($item->label) ?>
                        </div>
                        <div style="width:45%;" class="admin_table_centered">
                            <?php if ($item->display == 1): ?>
                                <?php echo $this->htmlLink(array('route' => 'default', 'module' => 'sitevideo', 'controller' => 'admin-settings', 'action' => 'display-video-form', 'id' => $item->searchformsetting_id, 'name' => $item->name, 'display' => 0,), $this->htmlImage($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/images/approved.gif', '', array('title' => $this->translate('Hide')))); ?>
                            <?php else: ?>
                                <?php echo $this->htmlLink(array('route' => 'default', 'module' => 'sitevideo', 'controller' => 'admin-settings', 'action' => 'display-video-form', 'id' => $item->searchformsetting_id, 'name' => $item->name, 'display' => 1,), $this->htmlImage($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/images/disapproved.gif', '', array('title' => $this->translate('Display')))); ?>
                            <?php endif; ?>
                        </div>
                    </li>
                <?php endforeach; ?>
            </ul>
        </div>
    </div>
</form>
<br />

<button onClick="javascript:saveOrder(true);" type='submit' class="clear">
    <?php echo $this->translate("Save Order") ?>
</button>

<script type="text/javascript">

  var saveFlag = false;
  var origOrder;
  var changeOptionsFlag = false;

  function saveOrder(value) {
    saveFlag = value;
    var finalOrder = [];
    var li = scriptJquery('#order-element').find('li');
    for (i = 1; i <= li.length; i++)
      finalOrder.push(li[i]);
    scriptJquery("#order").val(finalOrder);

    scriptJquery('#saveorder_form').submit();
  }

  scriptJquery(window).ready( function() {
    //We autogenerate a list on the fly
    var initList = [];
    var li = scriptJquery('#order-element').find('li');
    for (i = 1; i <= li.length; i++)
      initList.push(li[i]);
    
    origOrder = initList;

    scriptJquery('#order-element').find('ul').sortable({
      stop: function( event, ui ) {
        reorder(event);
      }
    });
  });

  reorder = function(event) {
    var finalOrder = [];
    var li = scriptJquery('#order-element').find('li');
    for (i = 1; i <= li.length; i++)
      finalOrder.push(li[i]);

    for (i = 0; i <= li.length; i++) {
      if (finalOrder[i] != origOrder[i])
      {
        changeOptionsFlag = true;
        break;
      }
    }

    // if (changeOptionsFlag == true && !saveFlag) {
    //   var answer = confirm("<?php //echo $this->string()->escapeJavascript($this->translate("A change in the order of the tabs has been detected. If you click Cancel, all unsaved changes will be lost. Click OK to save change and proceed.")); ?>");
    //   if (answer) {
    //     scriptJquery('#order').val(finalOrder);
    //     scriptJquery('#saveorder_form').submit();

    //   }
    // }
  }
</script>