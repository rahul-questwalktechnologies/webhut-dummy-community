<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitereview
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: compare.tpl 6590 2013-04-01 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
 ?>

<?php if (empty($this->lists)): ?>
  <div id="sr_compareview">
    <a href="javascript: history.go(-1)" class="buttonlink fright sr_item_icon_back"><?php echo $this->translate("Go back to previous page") ?></a>
  </div>

  <div class='tip'>
    <span>
      <?php echo $this->translate('Please select some entries for the comparison.') ?>
    </span>
  </div>
<?php else: ?>
  <?php 
    $this->headTranslate(array('Compare All', 'Remove All', 'Compare', 'Show Compare Bar', 'Please select more than one entry for the comparison.', 'Hide Compare Bar'));
  $this->headLink()->prependStylesheet($this->layout()->staticBaseUrl . 'application/modules/Sitereview/externals/styles/style_sitereview.css');
  $this->headScript()
          ->appendFile($this->layout()->staticBaseUrl . 'application/modules/Sitereview/externals/scripts/core.js')->appendFile($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/scripts/seaomooscroll/SEAOMooHorizontalScrollBar.js')
          ;
  ?>
  <div id="sr_compareview">
    <div class="sr_listing_breadcrumb o_hidden">
    	<?php echo $this->translate("%s Compare"." ".$this->translate($this->category->getTitle()), $this->heading." &raquo;") ?>
    </div>
    
    <div class="sr_compareview_header o_hidden mbot10">
    	<a href="javascript: history.go(-1)" class="buttonlink fright sr_item_icon_back mtop5"><?php echo $this->translate("Go back to previous page") ?></a>
    	<span class="o_hidden"><?php echo $this->translate("Comparison chart") ?> </span>
		</div>
    
    <?php $addFieldId =1; ?>
    <div class="sr_comparison_content b_dark">
      <div class="comparisonHeader" id="comparisonHeader">
        <div class="scrollbarArea"></div>

        <div class="itemThumbnail compareField"></div>
        <div class="itemTitle compareField <?php echo "compare_row_".$addFieldId++ ?>" style="height: 30px; "></div>
        <?php if ($this->listingType->wishlist): ?>
          <div class="compareField compareFieldBlank" style="height: 12px; "></div>
        <?php endif; ?>
        <?php if ($this->compareSettingList->editor_rating && ($this->listingType->reviews == 1 || $this->listingType->reviews == 3)): ?>
          <div class="fieldGroup compareField" style="height: 15px; "><?php echo $this->translate("Editor Ratings") ?></div>    
          <div class="itemEditorRating compareField" style="height: 20px; "><?php echo $this->translate("Overall Rating") ?></div>
          <?php foreach ($this->ratingsParams as $param):?>
            <?php if(engine_in_array($param->ratingparam_id, $this->compareSettingListEditorRatingFields)):?>
              <div class="itemUserRating compareField" style="height: 20px; "><?php echo $this->translate($param->ratingparam_name) ?></div>
            <?php endif; ?>
          <?php endforeach; ?>
        <?php endif; ?>
        <?php if ($this->compareSettingList->user_rating && ($this->listingType->reviews == 2 || $this->listingType->reviews == 3)): ?>
          <div class="fieldGroup compareField" style="height: 15px; "><?php echo $this->translate("User Ratings") ?></div>
          <div class="itemUserRating compareField" style="height: 20px; "><?php echo $this->translate("Overall Rating") ?></div>
          <?php foreach ($this->ratingsParams as $param):?>
            <?php if(engine_in_array($param->ratingparam_id, $this->compareSettingListUserRatingFields)):?>
              <div class="itemUserRating compareField" style="height: 20px; "><?php echo $this->translate($param->ratingparam_name) ?></div>
            <?php endif; ?>
          <?php endforeach; ?>
        <?php endif; ?>
        <?php $row = 0; ?>
        <?php if ($this->compareSettingList->tags || ($this->compareSettingList->price && $this->listingType->price) || ($this->compareSettingList->location && $this->listingType->location)): ?>  
          <div class="fieldGroup compareField" style="height: 15px; "><?php echo $this->translate("Information") ?></div>
          <?php if ($this->compareSettingList->tags): ?>
            <div class=" compareField <?php echo "compare_row_".$addFieldId++ ?> <?php echo (($row++) % 2 == 1) ? 'alt' : '' ?>" ><?php echo $this->translate(strtoupper($this->listingType->title_singular).'_TAGS') ?></div>
          <?php endif; ?> 
          <?php if ($this->compareSettingList->price && $this->listingType->price): ?>
            <div class=" compareField <?php echo (($row++) % 2 == 1) ? 'alt' : '' ?>" style="height: 15px; "><?php echo $this->translate("Price") ?></div>
          <?php endif; ?>
          <?php if ($this->compareSettingList->location && $this->listingType->location): ?>
            <div class=" compareField <?php echo "compare_row_".$addFieldId++ ?>  <?php echo (($row++) % 2 == 1) ? 'alt' : '' ?>" ><?php echo $this->translate("Location") ?></div>
          <?php endif; ?>
        <?php endif; ?>
        <?php $row = 0; ?>
        <?php foreach ($this->customFields as $key => $field): ?>
          <?php if (engine_in_array($key, $this->compareSettingListCustomFields)): ?>
            <?php if ($field['type'] == 'heading'): ?>
              <div class="fieldGroup compareField <?php echo "compare_row_".$addFieldId++ ?> " style="min-height: 15px; "><?php echo $this->translate($field['lable']) ?></div>
              <?php $row = 0; ?>
            <?php elseif ($field['type'] == 'textarea'): ?>
              <div class="itemSummary compareField <?php echo "compare_row_".$addFieldId++ ?>  <?php echo (($row++) % 2 == 1) ? 'alt' : '' ?>" ><?php echo $this->translate($field['lable']) ?></div>         
            <?php else: ?>
              <div class=" compareField <?php echo "compare_row_".$addFieldId++ ?> <?php echo (($row++) % 2 == 1) ? 'alt' : '' ?>" ><?php echo $this->translate($field['lable']) ?></div>
            <?php endif; ?>
          <?php endif; ?>
        <?php endforeach; ?>

        <?php if ($this->compareSettingList->views || $this->compareSettingList->comments || $this->compareSettingList->likes || ($this->compareSettingList->reviews && $this->listingType->reviews > 1)): ?>        
          <div class="fieldGroup compareField" style="height: 15px; "><?php echo $this->translate("Statistics") ?></div>     
          <?php $row = 0; ?>
          <?php if ($this->compareSettingList->views): ?>
            <div class=" compareField  <?php echo (($row++) % 2 == 1) ? 'alt' : '' ?>" style="height: 15px; "><?php echo $this->translate("Views") ?></div>
          <?php endif; ?>
          <?php if ($this->compareSettingList->comments): ?>
            <div class=" compareField <?php echo (($row++) % 2 == 1) ? 'alt' : '' ?>" style="height: 15px; "><?php echo $this->translate("Comments") ?></div>
          <?php endif; ?>
          <?php if ($this->compareSettingList->likes): ?>
            <div class=" compareField <?php echo (($row++) % 2 == 1) ? 'alt' : '' ?>" style="height: 15px; "><?php echo $this->translate("Likes") ?></div>
          <?php endif; ?>
          <?php if ($this->compareSettingList->reviews && $this->listingType->reviews > 1): ?>
            <div class=" compareField <?php echo (($row++) % 2 == 1) ? 'alt' : '' ?>" style="height: 15px; "><?php echo $this->translate("Reviews") ?></div>
          <?php endif; ?>
        <?php endif; ?>
            
        <?php if ($this->compareSettingList->summary): ?>
          <div class="fieldGroup compareField" style="height: 15px; "><?php echo $this->translate("Summary") ?></div>
          <div class="compareFieldBlank itemSummary compareField <?php echo "compare_row_".$addFieldId++ ?>" ></div>
        <?php endif; ?>
          
        <?php if ($this->listingType->wishlist): ?>
          <div class="compareField compareFieldBlank" style="height: 12px; "></div>
        <?php endif; ?>  
          
        <div class="itemTitle compareField <?php echo "compare_row_".$addFieldId++ ?>" style="height: 30px; "></div>
        <div class="itemThumbnail compareField"></div>
        <div class="scrollbarArea"></div>
      </div>
      <div class="comparedListings scroll-pane" id="comparedListingsPanel" style="overflow-x: hidden; overflow-y: hidden; ">
    
        <div class="scrollbarArea" id ="scrollbar_before">		
        </div>
        <div id="scroll-areas-main" >
          <div id="scroll-areas" style="overflow: hidden;"> 
            <div class="scroll-content" id="scroll-content" style="margin-left: 0px; ">
              <?php foreach ($this->lists as $sitereview): ?>
                <?php $addFieldId =1; ?>
                <div class="scroll-content-item item<?php echo $sitereview->getIdentity() ?>" rel="<?php echo $this->compareSettingList->category_id ?>" style="width: 400px; ">
                  <div class="itemThumbnail compareField">
                    <div class="b_medium itemphoto">
                      <table>
                        <tr>
                          <td width="100%" height="100%" valign="middle" align="center">
                            <?php echo $this->htmlLink($sitereview->getHref(array('profile_link' => 1)), $this->itemPhoto($sitereview, 'thumb.normal', $sitereview->getTitle())); ?>
                          </td>
                        </tr>
                      </table>			
                      <span class="removeComparedListing" style="display: none;"><img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitereview/externals/images/closebox.png" width="25" height="25" id="compare_removeItem<?php echo $sitereview->getIdentity() ?>" rel="<?php echo $this->compareSettingList->category_id ?>" alt="<?php echo $this->translate("Remove item") ?>" class="removeListing"/></span>
                    </div>	
                  </div>
                  <div class="itemTitle compareField <?php echo "compare_row_".$addFieldId++ ?>" style="min-height: 30px; ">
                    <?php echo $this->htmlLink($sitereview->getHref(), $sitereview->getTitle()) ?>
                  </div>          

                  <?php if ($this->listingType->wishlist): ?>
                    <div class="compareField" style="height: 12px; ">
                      <?php echo $this->addToWishlist($sitereview, array('classIcon' => 'sr_wishlist_href_link', 'classLink' => ''));?>
                    </div>
                  <?php endif; ?>

                  <!--Editor Rating -->
                  <?php if ($this->compareSettingList->editor_rating && ($this->listingType->reviews == 1 || $this->listingType->reviews == 3)): ?>
                    <div class="fieldGroup compareField" style="height: 15px; "></div>
                    <div class="itemEditorRating compareField" style="height: 20px; "><?php echo $this->showRatingStar($sitereview->rating_editor,'editor','big-star', $sitereview->listingtype_id); ?>
                    </div>
                    <?php $ratings=$sitereview->ratingBaseCategory('editor');
                    foreach ($this->ratingsParams as $param):?>
                    <?php if(engine_in_array($param->ratingparam_id, $this->compareSettingListEditorRatingFields)):?>
                    <div class="itemUserRating compareField" style="height: 20px; ">
                      <?php
                      if (!isset($ratings[$param->ratingparam_id])):
                        $ratings[$param->ratingparam_id] = 0;
                      endif;
                      ?>
                      <?php echo $this->showRatingStar($ratings[$param->ratingparam_id],'editor','small-box', $sitereview->listingtype_id); ?>
                    </div>
                    <?php endif; ?>
                   <?php endforeach; ?>
                  <?php endif; ?>
                
                  <!-- User Ratings-->
                  <?php if ($this->compareSettingList->user_rating && ($this->listingType->reviews == 2 || $this->listingType->reviews == 3)): ?>
                    <div class="fieldGroup compareField" style="height: 15px; "></div>
                    <div class="itemUserRating compareField" style="height: 20px; ">
                    <?php echo $this->showRatingStar($sitereview->rating_users,'user','big-star', $sitereview->listingtype_id); ?></div>
                    <?php $ratings=$sitereview->ratingBaseCategory('user');
                    foreach ($this->ratingsParams as $param):?>
                    <?php if(engine_in_array($param->ratingparam_id, $this->compareSettingListUserRatingFields)):?>
                    <div class="itemUserRating compareField" style="height: 20px; ">
                      <?php
                      if (!isset($ratings[$param->ratingparam_id])):
                        $ratings[$param->ratingparam_id] = 0;
                      endif;
                      ?>
                      <?php echo $this->showRatingStar($ratings[$param->ratingparam_id],'user','small-box', $sitereview->listingtype_id); ?>
                    </div>
                    <?php endif; ?>
                   <?php endforeach; ?>
                  <?php endif; ?>
                  <!--  Info      -->

                  <?php $row = 0; ?>
                  <?php if ($this->compareSettingList->tags || ($this->compareSettingList->price  && $this->listingType->price) || ($this->compareSettingList->location && $this->listingType->location)): ?>  
                    <div class="fieldGroup compareField" style="height: 15px; "></div>
                    <?php if ($this->compareSettingList->tags): ?>
                      <div class="compareField <?php echo "compare_row_".$addFieldId++ ?> <?php echo (($row++) % 2 == 1) ? 'alt' : '' ?>" >
                        <?php $tagCount = 0;
                        foreach ($sitereview->tags()->getTagMaps() as $tagmap): ?><?php if (!empty($tagmap->getTag()->text)): ?><?php $tag = $tagmap->getTag(); ?><?php if(!empty($tagCount)): echo ", ";endif; ?><a href='<?php echo $this->url(array('action' => 'index'), "sitereview_general_listtype_" . $sitereview->listingtype_id); ?>?tag=<?php echo urlencode($tag->text) ?>&tag_id=<?php echo $tag->tag_id ?>'><?php echo $tag->text ?></a><?php $tagCount++; ?><?php endif;endforeach; ?>
                        <?php if (empty($tagCount)): echo "-";
                        endif; ?>           
                      </div>
                    <?php endif; ?>
                    <?php if ($this->compareSettingList->price  && $this->listingType->price): ?>
                      <div class="compareField <?php echo (($row++) % 2 == 1) ? 'alt' : '' ?>" style="height: 15px; "><?php echo $sitereview->price > 0 ? Engine_Api::_()->sitereview()->getPriceWithCurrency($sitereview->price) : '-' ?></div>
                    <?php endif; ?>
                    <?php if ($this->compareSettingList->location && $this->listingType->location): ?>
                      <div class="compareField <?php echo "compare_row_".$addFieldId++ ?> <?php echo (($row++) % 2 == 1) ? 'alt' : '' ?>" ><?php echo!empty($sitereview->location) ? $sitereview->location : '-' ?></div>
                    <?php endif; ?>
                  <?php endif; ?>
                  <?php
                    if($this->proifle_map_ids):
                      $fieldStructure = $this->fieldsApi->getFieldsStructurePartial($sitereview);
                      $row = 0;
                      $fieldsValues = array();
                      foreach ($fieldStructure as $map) :
                        $field = $map->getChild();
                         if (engine_in_array($field->field_id, $this->compareSettingListCustomFields)): 
                           if ($field->type != 'heading'): 
                             $fieldsValues[$field->field_id] = $this->compareProfileFields($sitereview, $fieldStructure, $map, $field); 
                           endif;
                         endif;
                      endforeach; 
                    ?>
                    <?php foreach ($this->customFields as $key => $field): ?>
                      <?php if (engine_in_array($key, $this->compareSettingListCustomFields)): ?>
                        <?php if ($field['type'] == 'heading'): ?>
                          <div class="fieldGroup compareField <?php echo "compare_row_".$addFieldId++ ?>" ></div>
                        <?php $row = 0; ?>
                        <?php else: ?>
                        <?php $str = isset ($fieldsValues[$key])? $fieldsValues[$key]:null; $str=strip_tags($str); ?>      
                          <?php if ($field['type'] == 'textarea'): ?>
                            <div class="itemSummary <?php echo "compare_row_".$addFieldId++ ?> compareField <?php echo (($row++) % 2 == 1) ? 'alt' : '' ?>" >
                              <?php echo!empty($str) ? $this->seacore_api->seaocoreTruncateText($str, 500) : '-'; ?>
                            </div>
                          <?php else: ?>
                            <div class="compareField <?php echo "compare_row_".$addFieldId++ ?> <?php echo (($row++) % 2 == 1) ? 'alt' : '' ?>" ><?php echo!empty($str) ? $str : '-'; ?></div>
                          <?php endif; ?>
                        <?php endif; ?>
                     <?php endif; ?>
                    <?php endforeach; ?>    
                  <?php endif; ?>
              <!--     Statics   -->
                  <?php $row = 0; ?>
                  <?php if ($this->compareSettingList->views || $this->compareSettingList->comments || $this->compareSettingList->likes || ($this->compareSettingList->reviews && $this->listingType->reviews > 1)): ?>
                    <div class="fieldGroup compareField" style="height: 15px; "></div>
                    <?php if ($this->compareSettingList->views): ?>
                      <div class="compareField <?php echo (($row++) % 2 == 1) ? 'alt' : '' ?>" style="height: 15px; "><?php echo $sitereview->view_count ?></div>
                    <?php endif; ?>
                    <?php if ($this->compareSettingList->comments): ?>
                      <div class="compareField <?php echo (($row++) % 2 == 1) ? 'alt' : '' ?>" style="height: 15px; "><?php echo $sitereview->comment_count ?></div>
                    <?php endif; ?>
                    <?php if ($this->compareSettingList->likes): ?>
                      <div class="compareField <?php echo (($row++) % 2 == 1) ? 'alt' : '' ?>" style="height: 15px; "><?php echo $sitereview->like_count ?></div>
                    <?php endif; ?>
                    <?php if ($this->compareSettingList->reviews && $this->listingType->reviews > 1): ?>
                      <div class="compareField <?php echo (($row++) % 2 == 1) ? 'alt' : '' ?>" style="height: 15px; "><?php echo $sitereview->review_count ?></div>
                    <?php endif; ?>
                  <?php endif; ?>
                  <!--  Summary      -->
                  <?php if ($this->compareSettingList->summary): ?>
                    <div class="fieldGroup compareField" style="height: 15px; "></div>
                    <div class="itemSummary compareField <?php echo "compare_row_".$addFieldId++ ?>" >
                      <?php echo $this->seacore_api->seaocoreTruncateText($sitereview->body, 500); ?>
                    </div>
                  <?php endif; ?>

                  <div class="compareField" style="height: 12px; ">
                    <?php echo $this->addToWishlist($sitereview, array('classIcon' => 'sr_wishlist_href_link', 'classLink' => ''));?>
                  </div>

                  <div class="itemTitle compareField <?php echo "compare_row_".$addFieldId++ ?>" style="min-height: 30px; ">
                    <?php echo $this->htmlLink($sitereview->getHref(), $sitereview->getTitle()) ?>
                  </div>
                  <div class="itemThumbnail compareField">
                    <div class="b_medium itemphoto">
                      <table>
                        <tr>
                          <td width="100%" height="100%" valign="middle" align="center">
                            <?php echo $this->htmlLink($sitereview->getHref(array('profile_link' => 1)), $this->itemPhoto($sitereview, 'thumb.normal', $sitereview->getTitle())); ?>
                          </td>
                        </tr>
                      </table>	
                      <span class="removeComparedListing" style="display: none;"><img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitereview/externals/images/closebox.png" width="25" height="25" id="compare_removeItem<?php echo $sitereview->getIdentity() ?>" rel="<?php echo $this->compareSettingList->category_id ?>" alt="<?php echo $this->translate("Remove item") ?>" class="removeListing"></span>
                    </div>
                  </div>
                </div>     
              <?php endforeach; ?>
            </div>
          </div>
        </div>
        <div class="scrollbarArea" id ="scrollbar_after">		
        </div>
      </div>
    </div>
  </div>

  <script type="text/javascript">
    var totalLsit=<?php echo $this->totalList ?>;
    var scrollBarContentArea;
    en4.core.runonce.add(function(){
      resetContent();    
      scriptJquery(".removeComparedListing").on('click', function(event){
        var el = scriptJquery(event.target); 
        el.closest('.scroll-content-item').fadeOut();     
        var list_id = el.attr('id').substr(18);   
        setTimeout(function(){        
          el.closest('.scroll-content-item').remove();
          totalLsit = totalLsit-1;
          resetContent();
          scrollBarContentArea.update();
        },500);
        if( scriptJquery('#listing'+list_id).length && compareSiterivewContent){
          compareSiterivewContent.removeListingFromComparison(event);
        }
      });
       setTimeout(function(){      
        scriptJquery('#comparisonHeader').find('.compareField').each(function(i,element){

          Object.entries(scriptJquery(element).attr('class').split(' ')).forEach(function([key,className]) {
          // scriptJquery(scriptJquery(element).attr('class').split(' ')).each(function(i,className){
            className = scriptJquery.trim(className);
            if( className.match(/^compare_row_[0-9]+$/) ) { 
              var MaxHeight=0; 
              scriptJquery('.'+className).each(function(i,el){

                if(MaxHeight <scriptJquery(el)[0].offsetHeight)
                  MaxHeight = scriptJquery(el)[0].offsetHeight;
              });

  //            if(!element.hasClass('itemSummary'))
                MaxHeight= MaxHeight-10;
  //            else
  //              MaxHeight= MaxHeight;

              scriptJquery('.'+className).css('height',MaxHeight+'px');
            }
          });
        });
      scriptJquery('#scroll-areas').css('height', scriptJquery('#scroll-content').height()+'px');
      scriptJquery('#scroll-areas').css('width', scriptJquery('#scroll-content').width()+'px');
        scrollBarContentArea = new SEAOMooHorizontalScrollBar('scroll-areas-main', 'scroll-areas', {
        'arrows': false,
        'horizontalScroll': true,
        'horizontalScrollElement':'scrollbar_after',
        'horizontalScrollBefore':true,
        'horizontalScrollBeforeElement':'scrollbar_before'
        });
      },700);           
    });

    var resetContent= function(){
      var width = (scriptJquery('#comparedListingsPanel').width() /totalLsit ); 
      width = width - 2;
      if(width < 180)  width = 180;
      width++;
      var numberOfItem=(scriptJquery('#comparedListingsPanel').width() /width);
      var numberOfItemFloor = Math.floor(numberOfItem);
      var extra = (width*(numberOfItem - numberOfItemFloor)/numberOfItemFloor);
      width = width +extra;
      scriptJquery('#scroll-content').css('width', (width*totalLsit)+'px');
      scriptJquery('#scroll-content').find('.scroll-content-item').each(function(i,el){
        scriptJquery(el).css('width', width+'px');
        if(numberOfItemFloor < totalLsit){
          scriptJquery(el).find('.removeComparedListing').each(function(i,elremove){
            scriptJquery(elremove).css('display', 'inline-block');
          });
        }else {
          scriptJquery('.scrollbarArea').css('display', 'none');
          if(totalLsit <= 2){
            scriptJquery(el).find('.removeComparedListing').each(function(i,elremove){
              scriptJquery(elremove).css('display', 'none');   
            });
          }
        }

      });
    }
    var tagAllAction = function(tag_id, tag){
      document.getElementById('tag').value = tag;
      document.getElementById('tag_id').value = tag_id;
      document.getElementById('filter_form_tagscloud').submit();
    }
  </script>

<?php endif; ?>