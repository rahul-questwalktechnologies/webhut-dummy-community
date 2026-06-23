
<h2>
  <?php echo $this->translate('GIF Player Plugin') ?>
</h2>

<?php if( engine_count($this->navigation) ): ?>
  <div class='tabs'>
    <?php
    // Render the menu
    //->setUlClass()
    echo $this->navigation()->menu()->setContainer($this->navigation)->render()
    ?>
  </div>
<?php endif; ?><script type="text/javascript">
    var fetchLevelSettings = function (level_id) {
      window.location.href = en4.core.baseUrl + 'admin/sitegifplayer/level/index/id/' + level_id;
    }
</script>
<div class='clear'>
  <div class='settings'>
    <?php echo $this->form->render($this); ?>
  </div>
</div>