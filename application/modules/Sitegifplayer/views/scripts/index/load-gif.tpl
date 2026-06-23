<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitereaction
 * @copyright  Copyright 2015-2016 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: install.php 6590 2016-07-07 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<div class="gifs_layer gif_dnone" id="gifs_layer_dummy">
  <div class="gifs_arrow"></div>
  <div class="gifs_layer_content">
    <div class="gifs_search_wpr">
      <div class="sitegifplayer_search_text">
        <span class="search_icon"></span>
        <label>
          <input data-settingno="<?php echo $this->settings('sitegifplayer.giphy.search', 1);?>" type="text" name="tag_search" placeholder="Search gifs">
        </label>
        <span class="gifs_search_clear gif_dnone"></span>
      </div>
    </div>
    <div id="gifs-comment-icons" class="gifs_wapper">
      <div id="gifs_icon_wapper" class="gifs_icon_wapper">
        <div id="gifs_icon_content" class="scroll_content gifs_icon_content">
          <div class="gif_icons tab_search_content">
            <div class="gif_search_icons scroll_content">
              <div class="gif_icons">
                <?php if( ($this->settings('sitegifplayer.giphy.search', 1) == 3) || ($this->settings('sitegifplayer.giphy.search', 1) == 1)): ?>
                  <?php
                  foreach( $this->giphyImages as $photo ):
                    ?>
                    <span class="icon" data-guid="" data-title="<?php echo strtolower($photo['title']) ?>" data-img="<?php echo $photo['imgPath'] ?>" data-code="<?php echo $photo['code']; ?>">
                    </span>
                  <?php endforeach; ?>
                <?php endif; ?>
                <?php if( !($this->settings('sitegifplayer.giphy.search', 1) == 1) ) : ?>
                  <?php
                  foreach( $this->paginator as $photo ):
                    ?>
                    <span class="icon admin_icons" data-guid="<?php echo $photo->getGuid() ?>" data-title="<?php echo strtolower($photo->getSearchKeywords()) ?>" data-img="<?php echo $photo->getPhotoUrl() ?>" data-code="<?php echo $photo->code; ?>">
                    </span>
                  <?php endforeach; ?>
                <?php endif; ?>
                <?php if( $this->settings('sitegifplayer.giphy.search', 1) == 2 ): ?>
                  <?php
                  foreach( $this->giphyImages as $photo ):
                    ?>
                    <span class="icon" data-guid="" data-title="<?php echo strtolower($photo['title']) ?>" data-img="<?php echo $photo['imgPath'] ?>" data-code="<?php echo $photo['code']; ?>">
                    </span>
                  <?php endforeach; ?>
                <?php endif; ?>
              </div>
              <div class="sitegifplayer_search_not_found gif_dnone">
                <i></i>
                <p>No GIF Found</p>
              </div>
              <div class="sitegifplayer_search_loading gif_dnone">
                <i class="sitegifplayer_spinner"></i>
                <p><?php echo $this->translate('Loading...'); ?></p>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
    <a class="gifs_layer_hide gif_dnone"> X </a>
  </div>