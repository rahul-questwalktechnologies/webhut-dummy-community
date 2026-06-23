/* $Id: core.js 2011-05-05 9:40:21Z SocialEngineAddOns Copyright 2010-2011 BigStep Technologies Pvt. Ltd. $ */
en4.sitepagepoll = {

  urls : {
    vote : 'sitepagepolls/vote/',
    login : 'login'
  },

  data : {},

  addSitepagepollData : function(identity, data) {
    if( typeof(data) != 'object' ) {
      data = {};
    }
    data = new Hash(data);
    en4.sitepagepoll.data[identity] = data;
    return en4.sitepagepoll;
  },

  getPollDatum : function(identity, key, defaultValue) {
    if( !defaultValue ) {
      defaultValue = false;
    }
    if( !(identity in en4.sitepagepoll.data) ) {
      return defaultValue;
    }
    if( !(key in en4.sitepagepoll.data[identity]) ) {
      return defaultValue;
    }
    return en4.sitepagepoll.data[identity][key];
  },

  toggleResults : function(identity) {
    var sitepagepollContainer = scriptJquery('#sitepagepoll_form_' + identity);
    if( 'none' == sitepagepollContainer.find('.sitepagepoll_options div.sitepagepoll_has_voted').css('display') ) {
      sitepagepollContainer.find('.sitepagepoll_options div.sitepagepoll_has_voted').show();
      sitepagepollContainer.find('.sitepagepoll_options div.sitepagepoll_not_voted').hide();
      sitepagepollContainer.find('.sitepagepoll_toggleResultsLink').text(en4.core.language.translate('Show Question'));
    } else {
      sitepagepollContainer.find('.sitepagepoll_options div.sitepagepoll_has_voted').hide();
      sitepagepollContainer.find('.sitepagepoll_options div.sitepagepoll_not_voted').show();
      sitepagepollContainer.find('.sitepagepoll_toggleResultsLink').text(en4.core.language.translate('Show Result'));
    }
  },

  renderResults : function(identity, answers, votes) {
    if( !answers || 'object' != typeof(answers) ) {
      return;
    }
    var sitepagepollContainer = scriptJquery('#sitepagepoll_form_' + identity);
    answers.forEach(function(option) {
      var div = scriptJquery('#sitepagepoll-answer-' + option.poll_option_id);
      var pct = votes > 0
              ? Math.floor(100*(option.votes / votes))
              : 1;
      if (pct < 1)
          pct = 1;

      // set width to 70% of actual width to fit text on same line
      div.css('width', (.7*pct)+'%');
      div.nextAll('div.sitepagepoll_answer_total')[0]
         .innerHTML = (option.votesTranslated + ' (' + en4.core.language.translate('%1$s%%', (option.votes ? pct : '0')) + ')');
      if((!en4.sitepagepoll.getPollDatum(identity, 'canChangeVote') )) {
        sitepagepollContainer.find('.sitepagepoll_radio input').attr('disabled', true);
      }
    });
  },

  vote: function(identity, option) {
    if( !en4.user.viewer.id ) {
      window.location.href = en4.sitepagepoll.urls.login + '?return_url=' + encodeURIComponent(window.location.href);
      return;
    }
    //if( en4.core.subject.type != 'sitepagepoll' ) {
    //  return;
    //}

    if( typeof(option) != 'element' ) {
      if (!option.value || option.value == undefined) {
        return;
      }
    }

    var sitepagepollContainer = scriptJquery('#sitepagepoll_form_' + identity);
    var value = option.value;

    scriptJquery('sitepagepoll_radio_' + option.value).toggleClass('sitepagepoll_radio_loading');
    var token = en4.sitepagepoll.data[identity].csrfToken;
    var self = en4.sitepagepoll;
    var request = scriptJquery.ajax({
      url: en4.sitepagepoll.urls.vote,
      method: 'post',
      dataType: 'json',
      data : {
       'format' : 'json',
        'poll_id' : identity,
        'option_id' : value,
        'token': token
      },
      complete: function(responseJSON) {
        if (responseJSON['responseJSON'])  
          responseJSON = responseJSON['responseJSON'];
        
        scriptJquery('#sitepagepoll_radio_' + option.value).toggleClass('sitepagepoll_radio_loading');
        if( typeof(responseJSON) == 'object' && responseJSON.error ) {
          Smoothbox.open(scriptJquery.crtEle('div', {
            'html' : responseJSON.error
              + '<br /><br /><button onclick="parent.Smoothbox.close()">'
              + en4.core.language.translate('Close')
              + '</button>'
          }));
        } else {
          sitepagepollContainer.find('.sitepagepoll_vote_total')[0]
            .innerHTML = (en4.core.language.translate(['%1$s vote', '%1$s votes', responseJSON.votes_total], responseJSON.votes_total));
          en4.sitepagepoll.renderResults(identity, responseJSON.sitepagepollOptions, responseJSON.votes_total);
          en4.sitepagepoll.toggleResults(identity);
          self.data[identity].csrfToken = responseJSON.token;
        }
        if( !en4.sitepagepoll.getPollDatum(identity, 'canChangeVote') ) {
          sitepagepollContainer.find('.sitepagepoll_radio input').attr('disabled', true);
        }
      }.bind(en4.sitepagepoll)
    });
    
    en4.core.request.send(request);
  }

};
