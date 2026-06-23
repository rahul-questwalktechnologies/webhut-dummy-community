<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepagemember
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: join.tpl 2013-03-18 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */

?>


<div style="background-color: #f4faff;height:98vh;max-height:100%;" >
    <div style="padding-top: 40px;">

        <div style="color: black;display: flex;justify-content: center;font-size: 35px;font-weight: bold;"><?php echo $this->translate('Welcome to') ?> </div>
        <div style="color: black;display: flex;justify-content: center;font-size: 35px;font-weight: bold;    margin-top: -15px;"><?php echo $this->translate('your community') ?></div>
        <div style="letter-spacing: 0.24px;color: #000000;opacity: 1;display: flex;justify-content: center;font-size: 15px;padding: 4px 0px;text-align: center;"><?php echo $this->translate('lorin ipsum lorin ipsum lorin ipsum lorin ipsum lorin ipsum lorin') ?><br><?php echo $this->translate('ipsum lorin ipsum lorin ipsum lorin ipsum lorin ipsum') ?></div>
    </div>

    <div style="width:100%;height: calc(100% - 200px);display: flex;justify-content: center;align-items: center;position: relative;max-height: 600px;" >
        <!-- page 1 -->
        <div id="zero"  style="width: 100%;transition:  1s ease-in-out;height: 100%;position: absolute;transform: translate(0%, 0px);" >
        <?php include APPLICATION_PATH ."/application/modules/Elpis/widgets/login-rightside-carousel/style_one.tpl"; ?>
        </div>
        <!-- page 2 -->
        <div id="one" style="width: 100%;transition:  0s ease-in-out;height: 100%;position: absolute;transform: translate(100%, 0px);" >
        <?php include APPLICATION_PATH ."/application/modules/Elpis/widgets/login-rightside-carousel/style_two.tpl"; ?>
        </div>
        <!-- page 3 -->
        <div id="two"  style="width: 100%;transition:  0s ease-in-out;height: 100%;position: absolute;transform: translate(100%, 0px);" >
        <?php include APPLICATION_PATH ."/application/modules/Elpis/widgets/login-rightside-carousel/style_three.tpl"; ?>
        </div>


        <div id="dot_con" class="con1" style="display: flex;justify-content: center;gap: 5px;align-items: end;z-index: 1;position: absolute;height: 95%;" >
            <div onclick="changeSide(this.attributes,this.id)" temvr="two" id="dot1" class="dot" style="background-color: #0B578C;" ></div>
            <div onclick="changeSide(this.attributes,this.id)" temvr="zero" id="dot2" class="dot" ></div>
            <div onclick="changeSide(this.attributes,this.id)" temvr="one" id="dot3" class="dot" ></div>
        </div>

    </div>

</div>

<script type="text/javascript">

    function changeSide(temvr , id){
        var vr = temvr[1].value;
        document.getElementById('dot1').style.backgroundColor = 'white';
        document.getElementById('dot2').style.backgroundColor = 'white';
        document.getElementById('dot3').style.backgroundColor = 'white';
        document.getElementById(id).style.backgroundColor = '#0B578C';

        if (vr=="zero") {
            document.getElementById("one").style.transition="1s ease-in-out";
            document.getElementById("zero").style.transform="translate(-100%, 0px)";
            document.getElementById("two").style.transition="0s ease-in-out";
            document.getElementById("two").style.transform="translate(100%, 0px)";
            document.getElementById("one").style.transform="translate(0%, 0px)";
        }
        if (vr=="one") {
            document.getElementById("two").style.transition="1s ease-in-out";
            document.getElementById("one").style.transform="translate(-100%, 0px)";
            document.getElementById("zero").style.transition="0s ease-in-out";
            document.getElementById("zero").style.transform="translate(100%, 0px)";
            document.getElementById("two").style.transform="translate(0%, 0px)";
        }
        if (vr=="two") {
            document.getElementById("zero").style.transition="1s ease-in-out";
            document.getElementById("two").style.transform="translate(-100%, 0px)";
            document.getElementById("one").style.transition="0s ease-in-out";
            document.getElementById("one").style.transform="translate(100%, 0px)";
            document.getElementById("zero").style.transform="translate(0%, 0px)";
        }
    }

    function changechangeStep(){
        if (document.getElementById('dot_con').classList.contains("con1") ) {
            document.getElementById('dot1').click();
            document.getElementById('dot_con').classList.add("con2");
            document.getElementById('dot_con').classList.remove("con1");
            return;
        }
        if (document.getElementById('dot_con').classList.contains("con2")) {
            document.getElementById('dot2').click();
            document.getElementById('dot_con').classList.add("con3");
            document.getElementById('dot_con').classList.remove("con2");
            return;
        }
        if (document.getElementById('dot_con').classList.contains("con3")) {
            document.getElementById('dot3').click();
            document.getElementById('dot_con').classList.add("con1");
            document.getElementById('dot_con').classList.remove("con3");
            return;
        }
    }    

    setInterval(changechangeStep, 500000);

</script>
<style type="text/css">
    .dot {
        width: 10px;
        height: 10px;
        border: 1px solid black;
        border-radius: 50%;
        transition: 1s ease-in-out ;
    }
    .dot:hover {
        background-color: #0B578C;
    }
    .generic_layout_container.layout_main {
        display: flex !important;
        flex-direction: row-reverse;
        justify-content: space-between;
    }
    .layout_page_user_auth_login> div >.generic_layout_container.layout_right, .layout_page_user_signup_index> div >.generic_layout_container.layout_right {
        min-width: 50% !important;
        padding: 0;
        width: unset !important;
        max-width: 100% !important;
    }
    @media (max-width: 850px){
         .generic_layout_container.layout_main {
            flex-direction: column-reverse;
            height: fit-content;
         }
    }
        @media (min-width: 850px){
        .generic_layout_container.layout_middle {
            height: 95vh;
            overflow: scroll;
        }
    }
    .generic_layout_container.layout_main {
        width: 100%;
        max-width: 1300px;
    }
    .layout_page_user_auth_login ,.layout_page_user_signup_index {
        display: flex;
        width: 100%;
        justify-content: center;
    }
    .layout_page_user_auth_login> div >.generic_layout_container.layout_right > div {
        height: 100%;
        background: #f4faff;
    }
    span#global_content_simple {
        width: 100%;
    }
    .generic_layout_container.layout_elpis_login_rightside_carousel {
        overflow: hidden;
        padding: 0;
    }
    .centre_block {
        width: 100%;
        aspect-ratio: 2/1;
        background-position: center;
        background-size: contain;
        margin: 50px 10px;
        background-repeat: no-repeat;
    }
    .centre_block_con{
        display: flex;
        width: 100%;
        justify-content: center;
        align-items: center;
    }

/* For WebKit browsers */
::-webkit-scrollbar {
    display: none;
}
.global_form div.form-element {
    min-width: 100% !important;
    max-width: 100% !important;
}
button#submit {
    width: 100%;
}
.user_login_page .user_login_form form {
    padding: 0 !important;
    box-sizing: border-box;
}
.user_login_page .user_login_form {
    padding: 80px 40px !important;
}
</style>   