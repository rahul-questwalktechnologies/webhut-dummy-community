<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepwa
 * @copyright  Copyright 2018-2019 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 2018-11-20 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<h2><?php echo $this->translate("Mobile / Tablet Plugin - Progressive Web Apps") ?></h2>

<?php if( engine_count($this->navigation) ): ?>
  <div class='seaocore_admin_tabs tabs clr'>
    <?php
    // Render the menu
    //->setUlClass()
    echo $this->navigation()->menu()->setContainer($this->navigation)->render()
    ?>
  </div>
<?php endif; ?>

<h3>
  <?php echo $this->translate("Theme Editor") ?>
</h3>

<script type="text/javascript">
  var modifications = [];
  window.onbeforeunload = function () {
    if (modifications.length > 0) {
      return '<?php echo $this->translate("If you leave the page now, your changes will be lost. Are you sure you want to continue?") ?>';
    }
  }
  var pushModification = function (type) {
    modifications.push(type);
  }
  var removeModification = function (type) {
    modifications.pop(type);
  }
  var changeThemeFile = function (file) {
    var url = '<?php echo $this->url() ?>?file=' + file;
    window.location.href = url;
  }
  var saveFileChanges = function () {
    var request = scriptJquery.ajax({
      url: '<?php echo $this->url(array('action' => 'save')) ?>',
      method: 'POST',
      dataType: 'json',
      data: {
        'theme_id': document.getElementById('theme_id').value,
        'file': document.getElementById('file').value,
        'body': document.getElementById('body').value,
        'format': 'json'
      },
      complete: function (responseJSON) {
        if (responseJSON.status) {
          removeModification('body');
          scriptJquery('.admin_themes_header_revert').css('display', 'inline');
          alert('<?php echo $this->string()->escapeJavascript($this->translate("Your changes have been saved!")) ?>');
        } else {
          alert('<?php echo $this->string()->escapeJavascript($this->translate("An error has occurred. Changes could NOT be saved.")) ?>');
        }
      }
    });
    en4.core.request.send(request);
  }
  var revertThemeFile = function () {
    var answer = confirm('<?php echo $this->string()->escapeJavascript($this->translate("CORE_VIEWS_SCRIPTS_ADMINTHEMES_INDEX_REVERTTHEMEFILE")) ?>');
    if (!answer) {
      return;
    }

    var request = scriptJquery.ajax({
      url: '<?php echo $this->url(array('action' => 'revert')) ?>',
      data: {
        'theme_id': '<?php echo $this->activeTheme->theme_id ?>',
        'format': 'json'
      },
      complete: function () {
        removeModification('body');
        window.location.replace(window.location.href);
      }
    });
    en4.core.request.send(request);
  }
</script>


<div class="admin_theme_editor_wrapper">
  <form action="<?php echo $this->url(array('action' => 'save')) ?>" method="post">
    <div class="admin_theme_edit">

      <div class="admin_theme_header_controls">
        <h3>
          <?php echo $this->translate('Active Theme') ?>
        </h3>
        <div>
          <?php if( !$this->activeTheme->default ): ?>
            <?php
            echo $this->htmlLink(array('route' => 'admin_default', 'module' => 'sitepwa', 'controller' => 'themes', 'action' => 'update-colors', 'name' => $this->activeTheme->name), $this->translate('Update Colors'), array(
              'class' => 'buttonlink admin_themes_header_clone',
            ))
            ?>
          <?php endif; ?>
          <?php
          echo $this->htmlLink('javascript:void(0);', $this->translate('Revert'), array(
            'class' => 'buttonlink admin_themes_header_revert',
            'onclick' => 'revertThemeFile();',
            'style' => !empty($this->modified[$this->activeTheme->name]) ? '' : 'display:none;'))
          ?>
          <?php
          echo $this->htmlLink(array('route' => 'admin_default', 'module' => 'sitepwa', 'controller' => 'themes', 'action' => 'clone', 'name' => $this->activeTheme->name), $this->translate('New Custom Theme'), array(
            'class' => 'buttonlink admin_themes_header_clone',
          ))
          ?>
          <?php
          echo $this->htmlLink('javascript:void(0);', $this->translate('Save Changes'), array(
            'onclick' => 'saveFileChanges();return false;',
            'class' => 'buttonlink admin_themes_header_save',
          ))
          ?>
        </div>
      </div>


      <?php if( $this->writeable[$this->activeTheme->name] ): ?>
        <div class="admin_theme_editor_edit_wrapper">

          <div class="admin_theme_editor_selected">
            <?php foreach( $this->themes as $theme ): ?>
              <?php if( $theme->name !== $this->activeTheme->name ): ?>
                <?php continue; ?>
              <?php endif; ?>
              <?php
              // @todo meta key is deprecated and pending removal in 4.1.0; b/c removal in 4.2.0
              $thumb = $this->layout()->staticBaseUrl . 'application/modules/Core/externals/images/anonymous.png';
              if( !empty($this->manifest[$theme->name]['package']['thumb']) ) {
                $thumb = $this->manifest[$theme->name]['package']['thumb'];
              }
              ?>
              <div class="theme_wrapper_selected"><img src="<?php echo $thumb ?>" alt="<?php echo $theme->name ?>"></div>
              <div class="theme_selected_info">
                <h3><?php echo $theme->title ?></h3>
                <?php if( !empty($this->manifest[$theme->name]['package']['author']) ): ?>
                  <h4><?php echo $this->translate('by %s', $this->manifest[$theme->name]['package']['author']) ?></h4>
                <?php endif; ?>
                <div class="theme_edit_file">
                  <h4>
                    <?php echo $this->translate("Editing File:") ?>
                  </h4>
                  <?php echo $this->formSelect('choosefile', $this->activeFileName, array('onchange' => 'changeThemeFile(this.value);'), $this->activeFileOptions) ?>
                </div>
              </div>
              <?php break; ?>
            <?php endforeach; ?>
          </div>
          <div class="sitepwa_admin_theme_editor_wapper">
            <div class="admin_theme_editor">
              <?php echo $this->formTextarea('body', $this->activeFileContents, array('onkeypress' => 'pushModification("body")', 'spellcheck' => 'false')) ?>
            </div>
            <button class="activate_button" type="submit" onclick="saveFileChanges();
                return false;"><?php echo $this->translate("Save Changes") ?></button>

            <?php echo $this->formHidden('file', $this->activeFileName, array()) ?>
            <?php echo $this->formHidden('theme_id', $this->activeTheme->theme_id, array()) ?>
          </div>
        </div>
      <?php else: ?>
        <div class="admin_theme_editor_edit_wrapper">
          <div class="tip">
            <span>

              <?php echo $this->translate('CORE_VIEWS_SCRIPTS_ADMINTHEMES_INDEX_STYLESHEETSPERMISSION', $this->activeTheme->name) ?>

            </span>
          </div>
        </div>
      <?php endif; ?>
    </div>
  </form>


  <div class="admin_theme_chooser sitepwa_theme_chooser">

    <div class="sitepwa_admin_theme_header_controls">
      <h3>
        <?php echo $this->translate("Available Themes") ?>
      </h3>
    </div>
    <div class="admin_theme_editor_chooser_wrapper">
      <?php if( engine_count($this->typeThemes['custom']) > 0 ): ?>
        <div class="admin_theme_editor_chooser_wrapper_custom">
          <div class="admin_theme_header_controls">
            <h3><?php echo $this->translate("Customized Themes") ?></h3>
          </div>
          <ul class="admin_themes">
            <?php
            // @todo meta key is deprecated and pending removal in 4.1.0; b/c removal in 4.2.0
            $alt_row = true;
            foreach( $this->typeThemes['custom'] as $theme ):
              $thumb = $this->layout()->staticBaseUrl . 'application/modules/Core/externals/images/anonymous.png';
              if( !empty($this->manifest[$theme->name]['package']['thumb']) ) {
                $thumb = $this->manifest[$theme->name]['package']['thumb'];
              }
              ?>
              <li>
                <div class="theme_wrapper">
                  <img src="<?php echo $thumb ?>" alt="<?php echo $theme->name ?>">

                  <?php if( $theme->name !== $this->activeTheme->name && !$theme->default ): ?>
                    <a href="<?php echo $this->url(array('module' => 'sitepwa', 'action' => 'delete', 'name' => $theme->name)); ?>" class="delete-theme smoothbox">
                      <i class="fa fa-times" aria-hidden="true"></i>
                    </a>
                  <?php endif; ?>
                </div>
                <div class="theme_chooser_info">
                  <h3><?php echo $theme->title ?></h3>
                  <?php if( !empty($this->manifest[$theme->name]['package']['author']) ): ?>
                    <h4><?php echo $this->translate('by %s', $this->manifest[$theme->name]['package']['author']) ?></h4>
                  <?php endif; ?>
                  <?php if( $theme->name !== $this->activeTheme->name ): ?>
                    <form action="<?php echo $this->url(array('action' => 'change')) ?>" method="post">
                      <button type="submit" class="activate_button"><?php echo $this->translate('Activate Theme') ?></button>
                      <?php echo $this->formHidden('theme', $theme->name, array('id' => '')) ?>
                    </form>                    
                  <?php else: ?>
                    <div class="current_theme">
                      (<?php echo $this->translate("this is your current theme") ?>)
                    </div>
                  <?php endif; ?>
                    <button onclick="window.location.href = '<?php echo $this->url(array( 'module' => 'sitepwa', 'controller' => 'themes', 'action' => 'update-colors', 'name' => $theme->name), 'admin_default', true) ?>'" class="update_button">Update Colors</button>
                </div>
              </li>
              <?php $alt_row = !$alt_row; ?>
            <?php endforeach; ?>
          </ul>
        </div>
      <?php endif; ?>

      <?php if( engine_count($this->typeThemes['light']) > 0 ): ?>
        <div class="admin_theme_editor_chooser_wrapper_light_default">
          <div class="admin_theme_header_controls">
            <h3><?php echo $this->translate("Default Light Themes") ?></h3>
          </div>
          <ul class="admin_themes">
            <?php
            // @todo meta key is deprecated and pending removal in 4.1.0; b/c removal in 4.2.0
            $alt_row = true;
            foreach( $this->typeThemes['light'] as $theme ):
              $thumb = $this->layout()->staticBaseUrl . 'application/modules/Core/externals/images/anonymous.png';
              if( !empty($this->manifest[$theme->name]['package']['thumb']) ) {
                $thumb = $this->manifest[$theme->name]['package']['thumb'];
              }
              ?>
              <li>
                <div class="theme_wrapper">
                  <img src="<?php echo $thumb ?>" alt="<?php echo $theme->name ?>">

                  <?php if( $theme->name !== $this->activeTheme->name && !$theme->default ): ?>
                    <a href="<?php echo $this->url(array('module' => 'sitepwa', 'action' => 'delete', 'name' => $theme->name)); ?>" class="delete-theme smoothbox">
                      <i class="fa fa-times" aria-hidden="true"></i>
                    </a>
                  <?php endif; ?>
                </div>
                <div class="theme_chooser_info">
                  <h3><?php echo $theme->title ?></h3>
                  <?php if( !empty($this->manifest[$theme->name]['package']['author']) ): ?>
                    <h4><?php echo $this->translate('by %s', $this->manifest[$theme->name]['package']['author']) ?></h4>
                  <?php endif; ?>
                  <?php if( $theme->name !== $this->activeTheme->name ): ?>
                    <form action="<?php echo $this->url(array('action' => 'change')) ?>" method="post">
                      <button type="submit" class="activate_button"><?php echo $this->translate('Activate Theme') ?></button>
                      <?php echo $this->formHidden('theme', $theme->name, array('id' => '')) ?>
                    </form>
                  <?php else: ?>
                    <div class="current_theme">
                      (<?php echo $this->translate("this is your current theme") ?>)
                    </div>
                  <?php endif; ?>




                </div>
              </li>
              <?php $alt_row = !$alt_row; ?>
            <?php endforeach; ?>
          </ul>
        </div>
      <?php endif; ?>
      <?php if( engine_count($this->typeThemes['dark']) > 0 ): ?>
        <div class="admin_theme_editor_chooser_wrapper_dark_default">
          <div class="admin_theme_header_controls">
            <h3><?php echo $this->translate("Default Dark Themes") ?></h3>
          </div>
          <ul class="admin_themes">
            <?php
            // @todo meta key is deprecated and pending removal in 4.1.0; b/c removal in 4.2.0
            $alt_row = true;
            foreach( $this->typeThemes['dark'] as $theme ):
              $thumb = $this->layout()->staticBaseUrl . 'application/modules/Core/externals/images/anonymous.png';
              if( !empty($this->manifest[$theme->name]['package']['thumb']) ) {
                $thumb = $this->manifest[$theme->name]['package']['thumb'];
              }
              ?>
              <li>
                <div class="theme_wrapper">
                  <img src="<?php echo $thumb ?>" alt="<?php echo $theme->name ?>">

                  <?php if( $theme->name !== $this->activeTheme->name && !$theme->default ): ?>
                    <a href="<?php echo $this->url(array('module' => 'sitepwa', 'action' => 'delete', 'name' => $theme->name)); ?>" class="delete-theme smoothbox">
                      <i class="fa fa-times" aria-hidden="true"></i>
                    </a>
                  <?php endif; ?>
                </div>
                <div class="theme_chooser_info">
                  <h3><?php echo $theme->title ?></h3>
                  <?php if( !empty($this->manifest[$theme->name]['package']['author']) ): ?>
                    <h4><?php echo $this->translate('by %s', $this->manifest[$theme->name]['package']['author']) ?></h4>
                  <?php endif; ?>
                  <?php if( $theme->name !== $this->activeTheme->name ): ?>
                    <form action="<?php echo $this->url(array('action' => 'change')) ?>" method="post">
                      <button type="submit" class="activate_button"><?php echo $this->translate('Activate Theme') ?></button>
                      <?php echo $this->formHidden('theme', $theme->name, array('id' => '')) ?>
                    </form>
                  <?php else: ?>
                    <div class="current_theme">
                      (<?php echo $this->translate("this is your current theme") ?>)
                    </div>
                  <?php endif; ?>
                </div>
              </li>
              <?php $alt_row = !$alt_row; ?>
            <?php endforeach; ?>
          </ul>
        </div>
      <?php endif; ?>

    </div>

  </div>

</div>

<script type="text/javascript">
  //<![CDATA[
  var updateCloneLink = function () {
    var value = scriptJquery('.theme_name input:checked');
    if (!value)
      return;
    else
      var newValue = value[0].value;
    var link = scriptJquery('a.admin_themes_header_clone');
    if (link.length) {
      link.attr('href', link[0].href.replace(/\/name\/[^\/]+/, '/name/' + newValue));
    }
  }
  //]]>
</script>
