<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitevideo
 * @copyright  Copyright 2015-2016 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 6590 2016-3-3 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php
$baseUrl = $this->layout()->staticBaseUrl;
$this->headLink()
        ->prependStylesheet($baseUrl . 'application/modules/Seaocore/externals/styles/styles.css')
        ->prependStylesheet($baseUrl . 'application/modules/Sitevideo/externals/styles/style_sitevideo.css');

$this->headScript()
        ->appendFile($this->layout()->staticBaseUrl . 'application/modules/Sitevideo/externals/scripts/core.js');
?>
<?php $this->headScript()->appendFile($baseUrl . 'application/modules/Seaocore/externals/scripts/favourite.js'); ?>
<?php $this->headScript()->appendFile($baseUrl . 'application/modules/Seaocore/externals/scripts/like.js'); ?>
<?php $this->headScript()->appendFile($baseUrl . 'application/modules/Sitevideo/externals/scripts/core.js'); ?>
<?php if ($this->is_ajax_load): ?>
    <?php if (empty($this->is_ajax)): ?>
        <div class="layout_core_container_tabs">
            <?php if ($this->tabCount > 1 || count($this->viewType) > 1): ?>
                <div class="tabs_alt tabs_parent tabs_parent_sitevideo_home">
                    <ul id="main_tabs" identity='<?php echo $this->identity ?>'>
                        <?php if (!empty($this->heading)) : ?>
                            <li>
                                <div class="" style="margin-top: 5px;">
                                    <h3>
                                        <?php echo $this->heading; ?>
                                    </h3>
                                </div>
                            </li>
                        <?php endif; ?>
                        <?php if ($this->tabCount > 1): ?>
                            <?php foreach ($this->tabs as $key => $tab): ?>
                                <li class="tab_li_<?php echo $this->identity ?> <?php echo $key == 0 ? 'active' : ''; ?>" rel="<?php echo $tab; ?>">
                                    <a  href='javascript:void(0);' ><?php echo $this->translate(ucwords(str_replace('_', ' ', $tab))); ?> </a>
                                </li>
                            <?php endforeach; ?>
                        <?php endif; ?>
                        <?php
                        for ($i = count($this->viewType) - 1; $i >= 0; $i--):
                            ?>
                            <li class="seaocore_tab_select_wrapper fright tab_select_wrapper_<?php echo $this->identity; ?>" rel='<?php echo $this->viewType[$i] ?>'>
                                <div class="seaocore_tab_select_view_tooltip"><?php echo $this->translate(ucwords(str_replace('_', ' ', $this->viewType[$i]))) ?></div>
                                <span id="<?php echo $this->viewType[$i] . "_" . $this->identity ?>"class="seaocore_tab_icon tab_icon_<?php echo $this->viewType[$i] == 'video_view' ? 'card_view' : $this->viewType[$i] ?> <?php echo $this->viewFormat == $this->viewType[$i] ? 'active' : ''; ?>" onclick="sitevideoTabSwitchview(scriptJquery(this));" ></span>
                            </li>
                        <?php endfor; ?>
                    </ul>
                </div>
            <?php endif; ?>
            <div id="dynamic_app_info_sitevideo_<?php echo $this->identity; ?>">
            <?php endif; ?>
            <?php if (engine_in_array('video_view', $this->viewType)): ?> 
                <div class="sitevideo_container" id="video_view_sitevideo_" style="<?php echo $this->viewFormat == 'video_view' ? $this->viewFormat : 'display:none;'; ?>">
                    <?php include APPLICATION_PATH . '/application/modules/Sitevideo/views/scripts/video/_video_view.tpl'; ?>
                </div>
            <?php endif; ?>

            <?php if (engine_in_array('grid_view', $this->viewType)): ?> 
                <div class="sitevideo_container" id="grid_view_sitevideo_" style="<?php echo $this->viewFormat == 'grid_view' ? $this->viewFormat : 'display:none;'; ?>">
                    <?php include APPLICATION_PATH . '/application/modules/Sitevideo/views/scripts/video/_grid_view.tpl'; ?>
                </div>
            <?php endif; ?>
            <?php if (engine_in_array('list_view', $this->viewType)): ?> 
                <div class="sitevideo_container" id="list_view_sitevideo_" style="<?php echo $this->viewFormat == 'list_view' ? $this->viewFormat : 'display:none;'; ?>">
                    <?php include APPLICATION_PATH . '/application/modules/Sitevideo/views/scripts/video/_list_view.tpl'; ?>
                </div>
            <?php endif; ?>
            <?php if ($this->showViewMore): ?>    
                <div class="seaocore_view_more mtop10">
                    <?php
                    echo $this->htmlLink('javascript:void(0);', $this->translate('View More'), array(
                        'id' => '',
                        'class' => 'buttonlink icon_viewmore'
                    ))
                    ?>
                </div>
                <div id="hideResponseRecentlyVideo_div_<?php echo $this->identity; ?>"> </div>
            <?php endif; ?>    
            <div class="seaocore_loading" id="" style="display: none;">
                <img src='<?php echo $this->layout()->staticBaseUrl ?>application/modules/Seaocore/externals/images/core/loading.gif' style='margin-right: 5px;' />
                <?php echo $this->translate("Loading ...") ?>
            </div>
            <?php if (empty($this->is_ajax)) : ?>
            </div>
        </div>
        <script type="text/javascript">
            function sendAjaxRequestSitevideo(params) {
                var url = en4.core.baseUrl + 'widget';

                if (params.requestUrl)
                    url = params.requestUrl;

                var request = scriptJquery.ajax({
                    url: url,
                    data: scriptJquery.extend(params.requestParams, {
                        format: 'html',
                        subject: en4.core.subject.guid,
                        is_ajax: true,
                        loaded_by_ajax: false,
                    }),
                    evalScripts: true,
                    success: function (responseHTML) {
                      if (params.requestParams.page == 1) {
                        params.responseContainer.parent().children().last().html('');
                        scriptJquery(responseHTML).appendTo(params.responseContainer);
                        scriptJquery('li.tab_select_wrapper_<?php echo $this->identity; ?> > span').each(function (i, el) {
                            scriptJquery(el).removeClass("active");
                        });
                        defaultFormat = '<?php echo $this->viewFormat ?>';
                        id = '<?php echo $this->identity; ?>';
                        scriptJquery(defaultFormat + "_" + id).addClass('active');

                      } else {
                        var element = scriptJquery.crtEle('div', {}).html(responseHTML);
                      
                        params.responseContainer.find('.seaocore_loading').css('display', 'none');

                        scriptJquery("#dynamic_app_info_sitevideo_<?php echo $this->identity ?>").find("#hideResponseRecentlyVideo_div_<?php echo $this->identity; ?>").html(responseHTML);

                        if (scriptJquery('.siteevideo_videos_view')[0] && element.find('.siteevideo_videos_view')) {

                          let videocontainer = scriptJquery("#dynamic_app_info_sitevideo_<?php echo $this->identity ?>").find("#hideResponseRecentlyVideo_div_<?php echo $this->identity; ?>").find('.siteevideo_videos_view').html();
                      
                          scriptJquery('.siteevideo_videos_view').html(scriptJquery('.siteevideo_videos_view').html() + videocontainer);
                        }
                        if (scriptJquery('.siteevideo_videos_grid_view')[0] && element.find('.siteevideo_videos_grid_view')) {

                          let videocontainer = scriptJquery("#dynamic_app_info_sitevideo_<?php echo $this->identity ?>").find("#hideResponseRecentlyVideo_div_<?php echo $this->identity; ?>").find('.siteevideo_videos_grid_view').html();
                      
                          scriptJquery('.siteevideo_videos_grid_view').html(scriptJquery('.siteevideo_videos_grid_view').html() + videocontainer);
                        }
                        if (scriptJquery('.siteevideo_list_view')[0] && element.find('.siteevideo_list_view')) {
                          let videocontainer = scriptJquery("#dynamic_app_info_sitevideo_<?php echo $this->identity ?>").find("#hideResponseRecentlyVideo_div_<?php echo $this->identity; ?>").find('.siteevideo_list_view').html();
                      
                          scriptJquery('.siteevideo_list_view').html(scriptJquery('.siteevideo_list_view').html() + videocontainer);
                        }
                        if (scriptJquery('.sitevideo_img_view')[0] && element.find('.sitevideo_img_view')) {
                          let videocontainer = scriptJquery("#dynamic_app_info_sitevideo_<?php echo $this->identity ?>").find("#hideResponseRecentlyVideo_div_<?php echo $this->identity; ?>").find('.sitevideo_img_view').html();
                      
                          scriptJquery('.sitevideo_img_view').html(scriptJquery('.sitevideo_img_view').html() + videocontainer);
                        }
                    }

                    scriptJquery("#dynamic_app_info_sitevideo_<?php echo $this->identity ?>").find("#hideResponseRecentlyVideo_div_<?php echo $this->identity; ?>").html("");
                    en4.core.runonce.trigger();
                    Smoothbox.bind(params.responseContainer);

                  }
                });
              en4.core.request.send(request);
            }
            en4.core.runonce.add(function () {
        <?php if (engine_count($this->tabs) > 1): ?>
                    scriptJquery('.tab_li_<?php echo $this->identity ?>').on('click', function (video) {
                        if (en4.core.request.isRequestActive())
                            return;
                        var element = scriptJquery(video.target);
                        if (element.prop("tagName").toLowerCase() == 'a') {
                            element = element.parents('li');
                        }
                        var type = element.attr('rel');

                        element.parents('ul').find('li').removeClass("active")
                        element.addClass("active");
                        var params = {
                            requestParams:<?php echo json_encode($this->params) ?>,
                            responseContainer: scriptJquery('#dynamic_app_info_sitevideo_' + '<?php echo $this->identity ?>')
                        }
                        params.requestParams.content_type = type;
                        params.requestParams.page = 1;
                        params.requestParams.content_id = '<?php echo $this->identity ?>';
                        params.responseContainer.empty();
                        jQuery('<div>', {
                            'class': 'seaocore_content_loader'
                        }).appendTo(params.responseContainer);
                        sendAjaxRequestSitevideo(params);
                    });
        <?php endif; ?>
            });
            function sitevideoTabSwitchview(element) {
                scriptJquery('li.tab_select_wrapper_<?php echo $this->identity; ?> > span').each(function (i, el) {
                    scriptJquery(el).removeClass("active");
                });
                element.addClass("active");
                if (element.prop("tagName").toLowerCase() == 'span') {
                    element = element.closest('li');
                }
                var type = element.attr('rel');
                var identity = element.closest('ul').attr('identity');
                scriptJquery('#dynamic_app_info_sitevideo_' + identity).find('.sitevideo_container').css('display', 'none');
                scriptJquery('#dynamic_app_info_sitevideo_' + identity).find("#" + type + "_sitevideo_").css('display','block');
            }
        </script>
    <?php endif; ?>
    <script type="text/javascript">
        en4.core.runonce.add(function () {
            var view_more_content = scriptJquery('#dynamic_app_info_sitevideo_<?php echo $this->identity ?>').find('.seaocore_view_more');
            view_more_content.css('display', '<?php echo ( $this->paginator->count() == $this->paginator->getCurrentPageNumber() || $this->totalCount == 0 ? 'none' : '' ) ?>');
            view_more_content.off('click');
            view_more_content.on('click', function () {
                if (en4.core.request.isRequestActive())
                    return;
                var params = {
                    requestParams:<?php echo json_encode($this->params) ?>,
                    responseContainer: scriptJquery('#dynamic_app_info_sitevideo_' +<?php echo sprintf('%d', $this->identity) ?>)
                }
                params.requestParams.content_type = "<?php echo $this->content_type ?>";
                params.requestParams.page =<?php echo sprintf('%d', $this->paginator->getCurrentPageNumber() + 1) ?>;
                params.requestParams.content_id = '<?php echo $this->identity ?>';
                view_more_content.css('display', 'none');
                params.responseContainer.find('.seaocore_loading').css('display', '');

                sendAjaxRequestSitevideo(params);
            });
        });
    </script>
<?php else : ?>
    <div id="layout_sitevideo_recently_view_random_videos_<?php echo $this->identity; ?>">
        <div class="layout_core_container_tabs">
            <?php if ($this->tabCount > 1 || count($this->viewType) > 1): ?>
                <div class="tabs_alt tabs_parent tabs_parent_sitevideo_home">
                    <ul id="main_tabs" identity='<?php echo $this->identity ?>'>
                        <?php if ($this->tabCount > 1): ?>
                            <?php foreach ($this->tabs as $key => $tab): ?>
                                <li class="tab_li_<?php echo $this->identity ?> <?php echo $key == 0 ? 'active' : ''; ?>" rel="<?php echo $tab; ?>">
                                    <a  href='javascript:void(0);' ><?php echo $this->translate(ucwords(str_replace('_', ' ', $tab))); ?> </a>
                                </li>
                            <?php endforeach; ?>
                        <?php endif; ?>
                        <?php
                        for ($i = count($this->viewType) - 1; $i >= 0; $i--):
                            ?>
                            <li class="seaocore_tab_select_wrapper fright tab_select_wrapper_<?php echo $this->identity; ?>" rel='<?php echo $this->viewType[$i] ?>'>
                                <div class="seaocore_tab_select_view_tooltip"><?php echo $this->translate(ucwords(str_replace('_', ' ', $this->viewType[$i]))) ?></div>
                                <span id="<?php echo $this->viewType[$i] . "_" . $this->identity ?>"class="seaocore_tab_icon tab_icon_<?php echo $this->viewType[$i] == 'video_view' ? 'card_view' : $this->viewType[$i] ?> <?php echo $this->viewFormat == $this->viewType[$i] ? 'active' : ''; ?>"  ></span>
                            </li>
                        <?php endfor; ?>
                    </ul>
                </div>
            <?php endif; ?>
            <div class="seaocore_content_loader"></div>
        </div>
    </div>
    <script type="text/javascript">
         window.addEventListener('DOMContentLoaded', function(){
            en4.sitevideo.ajaxTab.sendReq({
                loading: false,
                requestParams: scriptJquery.extend(<?php echo json_encode($this->paramsLocation); ?>, {'content_id': '<?php echo $this->identity; ?>'}),
                responseContainer: scriptJquery('#layout_sitevideo_recently_view_random_videos_<?php echo $this->identity; ?>')
            });
        });
    </script>
<?php endif; ?>