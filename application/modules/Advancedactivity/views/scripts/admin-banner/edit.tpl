<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Advancedactivity
 * @copyright  Copyright 2011-2012 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: create.tpl 6590 2012-26-01 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<h2>
<?php echo $this->translate("ADVANCED_ACTIVITY_PLUGIN_NAME") . " " . $this->translate("Plugin") ?>
</h2>

    <?php if (engine_count($this->navigation)): ?>
    <div class='seaocore_admin_tabs'>
        <?php
        // Render the menu
        //->setUlClass()
        echo $this->navigation()->menu()->setContainer($this->navigation)->render()
        ?>
    </div>
<?php endif; ?>
 <?php 
 $this->navigationAAF = $navigationAAF = Engine_Api::_()->getApi('menus', 'core')->getNavigation('advancedactivity_admin_main_settings', array(), 'advancedactivity_admin_main_settings_banner');
   
 ?> 

<?php if (engine_count($this->navigationAAF)): ?>
  <div class='seaocore_admin_tabs'>
    <?php echo $this->navigation()->menu()->setContainer($this->navigationAAF)->render() ?>
  </div>
<?php endif; ?>
<div class="seaocore_settings_form">
    <div class='settings'>
<?php echo $this->form->render($this); ?>
    </div>
</div>
<script>
    var set = true;
    en4.core.runonce.add(function(){
        toggleBannerGradient('<?php echo $this->item->gradient ? 1 : 0 ?>');
            if(scriptJquery('#banner').length){
                showPreview('<?php echo $this->image ?>','<?php echo $this->item->background_color ?>','<?php echo $this->item->color ?>'); 
                scriptJquery('#banner').on("change", function(event){

                var files = event.target.files;

                for(var i = 0; i< files.length; i++)
                {
                    var file = files[i];

                    if(!file.type.match('image'))
                      continue;

                    var bannerReader = new FileReader();

                    bannerReader.on("load",function(event){
                        var bannerImage = event.target;
                        showPreview(bannerImage.result,null,null);
                    });
                    bannerReader.readAsDataURL(file);
                }                               

            });
        }
        if(scriptJquery('#background_color').length){
           scriptJquery('#background_color').on('input',function(e){ showPreview(null,e.target.value,null); });
           scriptJquery('#background_color').val('<?php echo $this->item->background_color ?>');
        }
        if(scriptJquery('#color').length){
           scriptJquery('#color').on('input',function(e){ showPreview(null,null,e.target.value); });
           scriptJquery('#color').val('<?php echo $this->item->color ?>');
        }
        <?php if(!empty($this->item->gradient)):  ?>
            scriptJquery('#preview_banner').css('background','<?php echo $this->item->gradient ?>');
        <?php endif; ?>
       });
       function showPreview(image,bgcolor,color){
           if(!scriptJquery('#preview_banner')) { 
                var div = document.createElement("div");
                div.id = 'preview_banner';
                div.innerHTML = "<span style='font-weight:600'>"+en4.core.language.translate('Preview will look like this.')+"</span>";
                div.css({ 'background': '#09e89e','color':'#ffffff','width':'67%','padding':'110px 30px','float':'right','background-size': 'cover','text-align':'center','box-sizing':'border-box','font-size':'25px','font-weight':'bold','margin-top':'-35px'});
                scriptJquery("#gradient_enabled-element").insertBefore(div,null);
            }else {
                var div = scriptJquery('#preview_banner');
            }
            
            if(image){
                div.css({ 'background-image': 'url('+image+')','padding':'110px 30px','width':'67%','background-size': 'cover','text-align':'center','box-sizing':'border-box','font-size':'25px','font-weight':'bold'});
                set = false;
            }else if(bgcolor && set){
                div.css({ 'background': bgcolor});
            }
            if(color){
                div.css({ 'color': color});
            } 
       }
       function toggleBannerGradient(toggle){
            if(toggle == 1){
                scriptJquery('#gradient-wrapper').css({'display':'block'});
                scriptJquery('#banner-wrapper').css({'display':'none'});
                scriptJquery('#banner').val(null);
            } else {
                scriptJquery('#gradient-wrapper').css({'display':'none'});
                scriptJquery('#banner-wrapper').css({'display':'block'});
                scriptJquery('#gradient').val(null);
            }
            // if(scriptJquery('#preview_banner').length) scriptJquery('#preview_banner').css({ 'background': '#09e89e'});
       }

    
</script>