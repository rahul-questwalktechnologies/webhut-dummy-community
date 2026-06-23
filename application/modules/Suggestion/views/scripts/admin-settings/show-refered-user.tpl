<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions 
 * @package    Suggestion
 * @copyright  Copyright 2009-2010 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 2010-08-17 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php if (empty($this->searchAjax)) : ?>
  <h2>
    <?php echo $this->translate('Suggestions / Recommendations Plugin') ?>
  </h2>

  <?php if (engine_count($this->navigation)): ?>
    <div class='tabs'>
      <?php
      // Render the menu
        echo $this->navigation()->menu()->setContainer($this->navigation)->render()
      ?>
    </div>
  <?php endif; ?>

  <div class='tabs'>
    <ul class="navigation">
        <li class="active">
          <?php
            echo $this->htmlLink(array('route' => 'suggestion_admin_setting_invite_statistics', 'category' => 'listview'), $this->translate('List View'));
          ?>
        </li>
        <li>
          <?php 
            echo $this->htmlLink(array('route' => 'suggestion_admin_setting_invite_statistics', 'category' => 'graphview'), $this->translate('Graph View'));
          ?>
        </li>      
    </ul>
  </div>


  <div class='admin_search'>
    <?php echo $this->formFilter->render($this) ?>
  </div>

  <script type="text/javascript">
    var currentOrder = '<?php echo $this->order ?>';
    var currentOrderDirection = '<?php echo $this->order_direction ?>';
    
    var changeOrder = function(order, default_direction) {
      
      // Just change direction
      if (order == currentOrder) {
        scriptJquery('#order_direction').val((currentOrderDirection == 'ASC' ? 'DESC' : 'ASC'));
      } else {
        scriptJquery('#order').val(order);
        scriptJquery('#order_direction').val(default_direction);
      }
      
      scriptJquery('#filter_form').submit();

    }

    var searchMembers = function(thisobj) {
      
      scriptJquery('#statistics_info').html("<center><img src='<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Seaocore/externals/images/loadings.gif' alt='' /></center>");
      currentSearchParams = scriptJquery('#search_inviters').parent('form').seaoSerializeObject().seaoParseQueryString();
      var year = scriptJquery('#select_year').val();
      var month = scriptJquery('#select_month').val();
      var user_id = <?php echo $this->userId; ?>;
      var type_of_user = <?php echo $this->userToDisplay ; ?>;
      var email = scriptJquery('#email').val();

      if( scriptJquery('#displayname') != null && scriptJquery('#username') != null) {
        var displayname = scriptJquery('#displayname').val();
        var username = scriptJquery('#username').val();    
      }
      
      en4.core.request.send(scriptJquery.ajax({
      
        url : "<?php echo $this->url(array('action'  => 'show-refered-user'));?>",
        data:{
          format : 'html',
          searchAjax : 1,
          email : email,
          displayname : displayname,
          username : username,
          user_id : user_id,
          type_of_user : type_of_user,
          select_year : year,
          select_month : month,

        },
        success: function(responseTree, responseElements, responseHTML, responseJavaScript)
        {
          scriptJquery('#statistics_info').html( responseHTML );

        }
      }) );

    }

  </script>

<?php endif; ?>

  
<div id="statistics_info" style=" margin-top: 10px">  
  <div class='admin_results'>
      <div>
        <?php $count = $this->paginator->getTotalItemCount() ?>
        <?php if( $this->userToDisplay == 1) :?>

          <?php echo $this->translate(array( "%s People invited by $this->senderName", "%s People invited by $this->senderName", $count), $this->locale()->toNumber($count)) ?>

        <?php else : ?>
          <?php echo $this->translate(array("%s Users reffered by $this->senderName", "%s Users reffered by $this->senderName", $count), $this->locale()->toNumber($count)) ?>
        <?php endif; ?>
        
      </div>
      <br><br>
      <div>
          <?php
            echo $this->paginationControl($this->paginator, null, null, array(
                                              'pageAsQuery' => true,
                                              'query' => $this->formValues,
                                          ));
          ?>
      </div>
  </div>
  <br />


  <?php if ($this->userToDisplay == 1 ): ?>
      <div class="admin_table_form">
        <form id='multimodify_form' method="post" action="<?php echo $this->url(array('action' => 'multi-modify')); ?>" onSubmit="multiModify()">
          <table class='admin_table'>
            <thead>
              <tr>       
                <th style='width: 1%;'><a href="javascript:void(0);" onclick="javascript:changeOrder('id', 'DESC');"><?php echo $this->translate("ID") ?></a></th>
                <th><a href="javascript:void(0);" onclick="javascript:changeOrder('recipient', 'DESC');"><?php echo $this->translate("Email Id") ?></a></th>
                <th><a href="javascript:void(0);" onclick="javascript:changeOrder('timestamp', 'DESC');"><?php echo $this->translate("Time") ?></a></th>
                <th style='width: 1%;'><a href="javascript:void(0);" onclick="javascript:changeOrder('new_user_id', 'DESC');"><?php echo $this->translate("Status") ?></a></th>   
              </tr>
            </thead>
            <tbody>
              <?php if ($this->paginator->getTotalItemCount()): ?>
                <?php foreach ($this->paginator as $item) : ?>
                <tr> 
                  <td ><?php echo $item->id; ?></a></td>
                  <td><?php echo $item->recipient; ?></a></td>
                  <td><?php echo $item->timestamp; ?></a></td>
                  <?php if( $item->new_user_id > 0 ): ?>
                  <td>
                    <img src='<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitehomepagevideo/externals/images/caption_true.gif' border='0'  /></td>
                    <?php else :?>
                  <td>
                    <img src='<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitehomepagevideo/externals/images/caption_false.gif' border='0'  />
                  </td>
                  <?php endif; ?>
                </tr>  
                <?php endforeach; ?>
              <?php endif; ?>
            </tbody>
          </table>
        </form>
      </div>
  <?php endif ;?>




  <?php if ($this->userToDisplay == 2 ): ?>
    <div class="admin_table_form">
      <form id='multimodify_form' method="post" action="<?php echo $this->url(array('action' => 'multi-modify')); ?>" onSubmit="multiModify()">
        <table class='admin_table'>
          <thead>
            <tr>       
              <th style='width: 1%;'><a href="javascript:void(0);" onclick="javascript:changeOrder('user_id', 'DESC');"><?php echo $this->translate("ID") ?></a></th>
              <th><a href="javascript:void(0);" onclick="javascript:changeOrder('displayname', 'ASC');"><?php echo $this->translate("Display Name") ?></a></th>
              <th><a href="javascript:void(0);" onclick="javascript:changeOrder('username', 'ASC');"><?php echo $this->translate("User Name") ?></a></th>
              <th><a href="javascript:void(0);" onclick="javascript:changeOrder('email', 'ASC');"><?php echo $this->translate("Email Id") ?></a></th>
              <th><a href="javascript:void(0);" onclick="javascript:changeOrder('timestamp', 'ASC');"><?php echo $this->translate("Time") ?></a></th>
            </tr>
          </thead>
          <tbody>
            <?php if ($this->paginator->getTotalItemCount()): ?>
              <?php foreach ($this->paginator as $item) : ?>
                <?php $user = $this->item('user', $item->user_id); ?>
                <tr> 
                  <td ><?php echo $item->user_id; ?></td>
                  <td>
                  <?php
                    echo $this->htmlLink($user->getHref(), $this->string()->truncate($user->getTitle(), 10), array('target' => '_blank'))
                  ?>
                  <?php //echo $item->displayname; ?>
                  </td>
                  <td>
                    <?php echo $this->htmlLink($user->getHref(), $user->username, array('target' => '_blank')) ?>
                    <?php //echo $item->username; ?>
                    
                  </td>
                  <td><?php echo $item->email; ?></td>
                  <td><?php echo $item->timestamp; ?></td>
                </tr>  
              <?php endforeach; ?>
            <?php endif; ?>
          </tbody>
        </table>
      </form>
    </div>
  <?php endif ;?>
</div> 

<script type="text/javascript"> 
  var showUserType = <?php echo $this->userToDisplay ?>;
    window.addEventListener('DOMContentLoaded', function(){
      // Remove extra windows.
      if( showUserType == 1 ) {
        scriptJquery('#filter_form').find('#displayname').parent().remove();
        scriptJquery('#filter_form').find('#username').parent().remove();
        // scriptJquery('#filter_form').getElements('div')[1].remove();
      }  
    });

</script>