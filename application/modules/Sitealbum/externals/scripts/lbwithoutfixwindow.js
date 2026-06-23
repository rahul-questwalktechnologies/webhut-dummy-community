var locationHref=window.location.href;
var defaultLoad=true,defaultLBAlbumPhotoContent="";
var scrollPosition={left:0,top:0};
en4.core.runonce.add(function() {
  defaultLBAlbumPhotoContent = scriptJquery("#white_content_default_album").html();
    
  scriptJquery('#white_content_default_album').on('click', function(event) {
    event.stopPropagation();
  });
});
function openLightBoxAlbum(imagepath, url){
  scrollPosition['top'] = scriptJquery(window).scrollTop();
  scrollPosition['left'] = scriptJquery(window).scrollLeft(); 
  document.getElementsByClassName('photo_lightbox')[2].style.display='block';
  console.log(scrollPosition);
   if(siteablum_loading_image ==0){    
		 document.getElementById('media_image_div_sitealbum').innerHTML= "&nbsp;<img  class='lightbox_loader_img' src='"+en4.core.staticBaseUrl+"application/modules/Seaocore/externals/images/icons/loader.gif'  />";
   }else{
    document.getElementById('media_image_div_sitealbum').innerHTML= "&nbsp;<img class='lightbox_photo' src="+imagepath+"  />";
   }
    setHtmlScroll("hidden");
  photopaginationSitealbum(url,0);
}


var closeLightBoxAlbum = function()
{
  defaultLoad=true;
  document.getElementById('album_light').style.display='none';
  setHtmlScroll("auto");
  window.scroll(scrollPosition['left'],scrollPosition['top']); // horizontal and vertical scroll targets
  //    if(scriptJquery('#album_lightbox').length)
  //      scriptJquery('#album_lightbox').innerHTML ="";
  //
  //    if(document.getElementById('photo_lightbox_text')){
  //      document.getElementById('photo_lightbox_text').innerHTML="";
  //      document.getElementById('photo_lightbox_text').style.display="none";
  //    }
  //    if(document.getElementById('photo_lightbox_user_options'))
  //      document.getElementById('photo_lightbox_user_options').style.display="none";
  //    if(document.getElementById('sitealbum_photo_scroll'))
  //      document.getElementById('sitealbum_photo_scroll').style.display="none";
  //    if(document.getElementById('photo_lightbox_user_right_options'))
  //      document.getElementById('photo_lightbox_user_right_options').style.display="none";
  //    if(document.getElementById('photo_view_comment'))
  //      scriptJquery('#photo_view_comment').innerHTML="";
  //    if(document.getElementById('album_lightbox'))
  //      scriptJquery('#album_lightbox').innerHTML="";


  if (history.replaceState)
    history.replaceState( {}, document.title, locationHref );
  else{  
    window.location.hash="0";
  }

  if(document.getElementById('canReloadSitealbum').value==1){
    window.location.reload(true);
  }
  scriptJquery("#white_content_default_album").html(defaultLBAlbumPhotoContent);
};

var photopaginationSitealbum = function(url,isajax)
{ 
  if(scriptJquery('#ads').length && scriptJquery('#ads_hidden').length){
    scriptJquery('#ads_hidden').html(scriptJquery('#ads').html());
  }
  var photoUrl=url.replace("/sitealbums/", "/albums/");
  photoUrl=photoUrl.replace("/light-box-view/album_id/", "/view/album_id/");
  if (history.replaceState)
    history.replaceState( {}, document.title, photoUrl );
  else{
    window.location.hash =photoUrl;
  }
  scriptJquery(".photo_lightbox_photo_detail").each(function(el){ 
    scriptJquery(this).empty();  
  });    
  scriptJquery(".photo_lightbox_content").each(function(el){ 
    scriptJquery(this).empty();  
  });
  scriptJquery(".photo_lightbox_user_right_options").each(function(el){
    scriptJquery(this).empty();
  });
  if(isajax){
    setHtmlScroll("auto");
    setImageScrollAlbum("hidden");
    if(document.getElementById('media_image_div_sitealbum'))
			document.getElementById('media_image_div_sitealbum').innerHTML="<img src='"+en4.core.staticBaseUrl+"application/modules/Seaocore/externals/images/icons/loader.gif'  class='lightbox_loader_img' />";
  }    
  en4.core.request.send(scriptJquery.ajax({
    dataType:'html',
    url : url,
    data : {
      format : 'html',
      isajax : isajax
    },
    success : function(responseHTML) {
      if(isajax){   
        setHtmlScroll("hidden");
        setImageScrollAlbum("auto");
        scriptJquery('#white_content_default_album').html(responseHTML);
      } else{       
        scriptJquery('#image_div_album').html(responseHTML);
      }
      if(scriptJquery('#ads').length && scriptJquery('#ads_hidden').length){
        scriptJquery('#ads').html(scriptJquery('#ads_hidden').html());
        scriptJquery('#ads_hidden').html('');
      }
    }
   }), {"force":true});
};

function setHtmlScroll(cssCode) {
  scriptJquery('#html').css('overflow',cssCode);
    
}

function setImageScrollAlbum(cssCode) {
  scriptJquery('.photo_lightbox_white_content_wrapper').css('overflow',cssCode);

}
  
function showeditDescriptionSitealbum(){
  if(document.getElementById('edit_sitealbum_description')){
    if(document.getElementById('link_sitealbum_description').style.display=="block"){
      document.getElementById('link_sitealbum_description').style.display="none";
      document.getElementById('edit_sitealbum_description').style.display="block";
      scriptJquery('#editor_sitealbum_description').focus();
    }else{
      document.getElementById('link_sitealbum_description').style.display="block";
      document.getElementById('edit_sitealbum_description').style.display="none";
    }

    if(document.getElementById('sitealbum_description_loading'))
      document.getElementById('sitealbum_description_loading').style.display="none";
  }
}

function saveeditPhotoDescriptionSA(photo_id)
{
  var str =document.getElementById('editor_sitealbum_description').value.replace('/\n/g','<br />');
  var str_temp =document.getElementById('editor_sitealbum_description').value;
  
  if(document.getElementById('sitealbum_description_loading'))
    document.getElementById('sitealbum_description_loading').style.display="";

  document.getElementById('edit_sitealbum_description').style.display="none";
  en4.core.request.send(scriptJquery.ajax({
    dataType:'html',
    url :en4.core.baseUrl + 'sitealbum/photo/edit-description',
    data : {
      format : 'html',
      text_string : str_temp,
      photo_id : photo_id
    },
    success : function(responseHTML) {

      if(str=='')
        str_temp='<a href="javascript:void(0);" onclick="showeditDescriptionSitealbum()" > '+en4.core.language.translate('Add a caption')+'</a>';
      document.getElementById('sitealbum_description').html(str_temp.replace(/\n/gi, "<br /> \n"));
      showeditDescriptionSitealbum();
    }
    }), {"force":true});
}

var loadingImageSitealbum= function(){
  if(document.getElementById('media_image_div_sitealbum'))
		scriptJquery('#media_photo').attr('src',en4.core.staticBaseUrl+"application/modules/Seaocore/externals/images/icons/loader.gif");
  scriptJquery('#media_photo').css('marginTop','245px');
   
};

function featuredPhoto(subject_guid)
{
  en4.core.request.send(scriptJquery.ajax({
    dataType:'html',
    method : 'post',
    'url' : en4.core.baseUrl + 'sitealbum/photo/featured',
    'data' : {
      format : 'html',
      'subject' : subject_guid
    },
    success : function(responseHTML) {
      if(scriptJquery('#featured_sitealbum_photo').css('display')=='none'){
        scriptJquery('#featured_sitealbum_photo').css('display','');
        scriptJquery('#un_featured_sitealbum_photo').css("display","none");
      }else{
        scriptJquery('#un_featured_sitealbum_photo').css('display','');
        scriptJquery('#featured_sitealbum_photo').css("display","none");
      }
    }
   }), {"force":true});

  return false;

}

/*  
 EDIT THE TITLE
 */
function showeditPhotoTitleSA(){
  if(document.getElementById('edit_seaocore_title')){
    if(document.getElementById('link_seaocore_title').style.display=="block"){
      document.getElementById('link_seaocore_title').style.display="none";
      document.getElementById('edit_seaocore_title').style.display="block";
      scriptJquery('#editor_seaocore_title').focus();
    } else{
      document.getElementById('link_seaocore_title').style.display="block";
      document.getElementById('edit_seaocore_title').style.display="none";
    }

    if(document.getElementById('seaocore_title_loading'))
      document.getElementById('seaocore_title_loading').style.display="none";
  }
}  

function saveeditPhotoTitleSA(photo_id,resourcetype)
{

  var str = document.getElementById('editor_seaocore_title').value.replace('/\n/g','<br />');
  var str_temp = document.getElementById('editor_seaocore_title').value;

  if(document.getElementById('seaocore_title_loading'))
    document.getElementById('seaocore_title_loading').style.display="";
  document.getElementById('edit_seaocore_title').style.display="none";
  en4.core.request.send(scriptJquery.ajax({
    dataType:'html',
    url :en4.core.baseUrl + 'sitealbum/photo/edit-title',
    data : {
      format : 'html',
      text_string : str_temp,
      photo_id : photo_id,
      resource_type : resourcetype
    },
    success : function(responseHTML) {
      if(str=='')
        str_temp='<a href="javascript:void(0);" onclick="showeditPhotoTitleSA()" >'+en4.core.language.translate('Add a title')+' </a>';
      document.getElementById('seaocore_title').html(str_temp);
      showeditPhotoTitleSA();
    }
   }), {"force":true});
}  
function showSmoothBox(url)
{
  Smoothbox.open(url);
  parent.Smoothbox.close;
} 