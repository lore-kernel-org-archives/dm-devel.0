Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796939263;
	b=bNGMmM5AFVhgeYlUc4u3uH9ivmB8yZHj9NZQVtBeLCiWhZ8Efpgvuyh6dcvV6ICh7Q9q
	 MJNaDwHDcEVcSMzSymjMKm8qnkrEjNPmkWD/TGWfKyupfTKHBG1/Aw4h4156Gc94WVnDX
	 u/TAzxFrEOKcDVU/e1X2R0w4wwFvzpFDi0NJPUh4WDukW1EP/w4l41z3KaPyo0n2JIjNT
	 taeUGZ0J2D/ctjUxbrhaW6pxmkNVDIfN+G9PHcAXbdIIKccbgDRAx9niMxwXrKQFNJLqS
	 c4F6A8PknN7xcZbPzeT/uaYS3p682gbaSFU6dRovFADnaX3oRR+xEnP1/Nc+Lh3ddag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796939263;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:In-Reply-To:
	 X-Scanned-By:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=Lv6Hdh2zJSPPpsERTmgk+o7UOSB3PMQXxyCiZ+c2EGw=;
	b=Vv1Q3iCFi7FZm0AhlXTwIqjImjqgOSYHW9oV+XmctYDpLq1OxQyzmySvvNMaPVImFMq3
	 bhJB+3j3fcyIObCHsDEayaJvNJ/MExKII+KRY+Y3kRToit05zX2f/iPhKBTxL0jIY3z/e
	 A7elTmgbdd9o0Zu4En8sA2YlSojCydVV4vsks4SkRG1AaNKZVl2fQllVm/6ZYBK/Z9phG
	 iqvmWypiGETPv4I4TUp5LQBDGi+en1L9RYCZ1gjV0sjJz4SG+bmWeextupfV6eAILbmoi
	 sa4xhzGA6Jk/iM5oiwnReG01PENw1LJHHQg2zKgQfl0S2SGw7Ezz1llfXbf4/6svnmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RmI3DGBa;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C115606A31A
	for <dm-devel@lists.linux.dev>; Thu, 10 Dec 2026 21:47:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C115606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RmI3DGBa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796939262;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Lv6Hdh2zJSPPpsERTmgk+o7UOSB3PMQXxyCiZ+c2EGw=;
	b=RmI3DGBacrjj5ALOafH59GyBdKzsFE57URQCxOAPWcyzp6dWI5meXzm8MdUm9AGTLcUs3r
	EqnMK/b1V4+TuKelzifuCrvmxEWZqcJVu9bHpe/jCR+CbyD4i6O7dvVhiyDi1frhMjjvLD
	iPJ60oeAIjK/N715HWf6NpqqR1mqdRs=
X-MC-Rep: binary re single
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-464-NyNwjOV3NDibKHkyW9Pg8g-1; Thu,
 10 Dec 2026 21:47:38 +0000
X-MC-Unique: NyNwjOV3NDibKHkyW9Pg8g-1
X-Mimecast-MFC-AGG-ID: NyNwjOV3NDibKHkyW9Pg8g_1796939257
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 032C319560A7;
	Thu, 10 Dec 2026 21:47:37 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (bmarzins-01.fast.eng.rdu2.dc.redhat.com [10.6.23.12])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 83743420;
	Thu, 10 Dec 2026 21:47:36 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (localhost [127.0.0.1])
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.17.1) with ESMTPS id 6BALlZUi2013338
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 16:47:35 -0500
Received: (from bmarzins@localhost)
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.18.1/Submit) id 6BALlXko2013327;
	Thu, 10 Dec 2026 16:47:33 -0500
Date: Thu, 10 Dec 2026 16:47:33 -0500
From: Benjamin Marzinski <bmarzins@redhat.com>
To: Martin Wilck <martin.wilck@suse.com>
Cc: Christophe Varoqui <christophe.varoqui@opensvc.com>,
        device-mapper development <dm-devel@lists.linux.dev>
Subject: Re: [PATCH v2 4/4] multipathd: add commands to wait for reconfigures
 to complete
Message-ID: <axsd9fPkUanDDb58@redhat.com>
References: <20261202045918.224384-1-bmarzins@redhat.com>
 <20261202045918.224384-5-bmarzins@redhat.com>
 <179685033926.875024.4370095061565814601.b4-review@b4>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <179685033926.875024.4370095061565814601.b4-review@b4>
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: w5WExISsJrMukLusFQvcNl1ZsHh0Ebliljcq6U89Jhg_1796939257
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Dec 09, 2026 at 10:05:39PM +0100, Martin Wilck wrote:
> > Add the "reconfigure wait" and "reconfigure all wait" multipathd
> > commands. These work just like the non-wait options, but they do not
> > return until after the next reconfigure completes. Also add a way to
> > splice wait lists, so that multipathd can keep track of which waiters
> > scheduled a reconfigure before the current reconfigure runs, to deal
> > with the possiblity of overlapping reconfigures.
> > 
> > Signed-off-by: Benjamin Marzinski <bmarzins@redhat.com>
> >
> > diff --git a/multipathd/callbacks.c b/multipathd/callbacks.c
> > index 2027c3a..6064751 100644
> > --- a/multipathd/callbacks.c
> > +++ b/multipathd/callbacks.c
> > @@ -44,6 +44,9 @@ void init_handler_callbacks(void)
> >  	set_unlocked_handler_callback(VRB_RECONFIGURE, HANDLER(cli_reconfigure));
> >  	set_unlocked_handler_callback(VRB_RECONFIGURE | Q1_ALL,
> >  				      HANDLER(cli_reconfigure_all));
> > +	set_unlocked_handler_callback(VRB_RECONFIGURE | Q1_WAIT, HANDLER(cli_reconfigure_wait));
> 
> 
> > +	set_unlocked_handler_callback(VRB_RECONFIGURE | Q1_ALL | Q2_WAIT,
> > +				      HANDLER(cli_reconfigure_all_wait));
> >  	set_handler_callback(VRB_SUSPEND | Q1_MAP, HANDLER(cli_suspend));
> >  	set_handler_callback(VRB_RESUME | Q1_MAP, HANDLER(cli_resume));
> >  	set_handler_callback(VRB_RESIZE | Q1_MAP, HANDLER(cli_resize));
> > diff --git a/multipathd/cli.c b/multipathd/cli.c
> > index 0d679c8..25dce4e 100644
> > --- a/multipathd/cli.c
> > +++ b/multipathd/cli.c
> > @@ -228,6 +228,7 @@ load_keys (void)
> >  	r += add_key(keys, "setprhold", VRB_SETPRHOLD, 0);
> >  	r += add_key(keys, "unsetprhold", VRB_UNSETPRHOLD, 0);
> >  	r += add_key(keys, "pathlist", KEY_PATHLIST, 1);
> > +	r += add_key(keys, "wait", KEY_WAIT, 0);
> >  
> >  	if (r) {
> >  		free_keys(keys);
> > diff --git a/multipathd/cli.h b/multipathd/cli.h
> > index 6d599ca..1c6c42e 100644
> > --- a/multipathd/cli.h
> > +++ b/multipathd/cli.h
> > @@ -64,6 +64,7 @@ enum {
> >  	KEY_GROUP		= 82,
> >  	KEY_KEY			= 83,
> >  	KEY_PATHLIST		= 84,
> > +	KEY_WAIT		= 85,
> >  };
> >  
> >  /*
> > @@ -85,6 +86,7 @@ enum {
> >  	Q1_ALL			= KEY_ALL << 8,
> >  	Q1_DAEMON		= KEY_DAEMON << 8,
> >  	Q1_STATUS		= KEY_STATUS << 8,
> > +	Q1_WAIT			= KEY_WAIT << 8,
> >  
> >  	/* byte 2: qualifier 2 */
> >  	Q2_FMT			= KEY_FMT << 16,
> > @@ -97,6 +99,7 @@ enum {
> >  	Q2_GROUP		= KEY_GROUP << 16,
> >  	Q2_KEY			= KEY_KEY << 16,
> >  	Q2_PATHLIST		= KEY_PATHLIST << 16,
> > +	Q2_WAIT			= KEY_WAIT << 16,
> >  
> >  	/* byte 3: qualifier 3 */
> >  	Q3_FMT			= KEY_FMT << 24,
> > diff --git a/multipathd/cli_handlers.c b/multipathd/cli_handlers.c
> > index e5c43bd..86f050a 100644
> > --- a/multipathd/cli_handlers.c
> > +++ b/multipathd/cli_handlers.c
> > @@ -1021,7 +1021,7 @@ static int cli_reconfigure(void *v, struct strbuf *reply,
> >  {
> >  	condlog(2, "reconfigure (operator)");
> >  
> > -	schedule_reconfigure(FORCE_RELOAD_WEAK);
> > +	schedule_reconfigure(FORCE_RELOAD_WEAK, NULL);
> >  	return 0;
> >  }
> >  
> > @@ -1030,7 +1030,25 @@ int cli_reconfigure_all(void *v, struct strbuf *reply,
> >  {
> >  	condlog(2, "reconfigure all (operator)");
> >  
> > -	schedule_reconfigure(FORCE_RELOAD_YES);
> > +	schedule_reconfigure(FORCE_RELOAD_YES, NULL);
> > +	return 0;
> > +}
> > +
> > +static int cli_reconfigure_wait(void *v, struct strbuf *reply,
> > +				struct list_head *wait_node, void *data)
> > +{
> > +	condlog(2, "reconfigure wait (operator)");
> > +
> > +	schedule_reconfigure(FORCE_RELOAD_WEAK, wait_node);
> > +	return 0;
> > +}
> > +
> > +static int cli_reconfigure_all_wait(void *v, struct strbuf *reply,
> > +			            struct list_head *wait_node, void *data)
> 
> 
> > +{
> > +	condlog(2, "reconfigure all wait (operator)");
> > +
> > +	schedule_reconfigure(FORCE_RELOAD_YES, wait_node);
> >  	return 0;
> >  }
> >  
> > diff --git a/multipathd/main.c b/multipathd/main.c
> > index 1bb8eac..7f96204 100644
> > --- a/multipathd/main.c
> > +++ b/multipathd/main.c
> > @@ -135,6 +135,8 @@ static enum daemon_status running_state = DAEMON_INIT;
> >  static bool delayed_reconfig;
> >  /* Don't access this variable without holding config_lock */
> >  static enum force_reload_types reconfigure_pending = FORCE_RELOAD_NONE;
> > +/* Don't access this variable without holding config_lock */
> > +LIST_HEAD(config_wait_list);
> 
> Should this variable be static?

Yep.
 
> 
> >  pid_t daemon_pid;
> >  static pthread_mutex_t config_lock = PTHREAD_MUTEX_INITIALIZER;
> >  static pthread_cond_t config_cond;
> > @@ -336,7 +338,8 @@ void remove_map_callback(struct multipath *mpp)
> >  		unblock_reconfigure();
> >  }
> >  
> > -void schedule_reconfigure(enum force_reload_types requested_type)
> > +void schedule_reconfigure(enum force_reload_types requested_type,
> > +			  struct list_head *wait_node)
> >  {
> >  	pthread_mutex_lock(&config_lock);
> >  	pthread_cleanup_push(config_cleanup, NULL);
> > @@ -360,6 +363,9 @@ void schedule_reconfigure(enum force_reload_types requested_type)
> >  	default:
> >  		break;
> >  	}
> > +	if (wait_node && running_state != DAEMON_SHUTDOWN &&
> > +	    reconfigure_pending == type)
> 
> I don't quite understand "reconfigure_pending == type". AFAICS, this condition is
> true if reconfigure_pending was already FORCE_RELOAD_YES when the function was called,
> even if the current daemon state is not IDLE, CONFIGURE, or RUNNING. SHUTDOWN
> is explicitly excluded, soe START and INIT remain. I guess this is
> not wrong because these states don't matter for reconfigure, but it is at
> least confusing. Setting a boolean in the switch and using it in the condition
> above would improve readability.

It just means that you asked for a reconfigure and there is a compatible
type of reconfigure pending, so there's something to wait for. I can
change it so that you only wait if you actually set reconfigure pending.
I believe that's currently functionally equivalent.  I'm not totally
sure what changing this gets us, but I suppose I can imagine a future
where there is some other non-SHUTDOWN state where we aren't allowed to
set reconfigure_pending, but where a reconfigure could already be
pending. And in this state, that pending reconfigure is not going to
happen, so there's no point in waiting on it. Presumably, any existing
waiters would time out. There's currently no way to wake them and tell
them that they failed, although I suppose I could add that.

> > +		wait_for_event(wait_node, &config_wait_list);
> >  	pthread_cleanup_pop(1);
> >  }
> >  
> > @@ -3657,7 +3663,7 @@ handle_signals(bool nonfatal)
> >  		return;
> >  	if (reconfig_sig) {
> >  		condlog(3, "reconfigure (signal)");
> > -		schedule_reconfigure(FORCE_RELOAD_WEAK);
> > +		schedule_reconfigure(FORCE_RELOAD_WEAK, NULL);
> >  	}
> >  	if (log_reset_sig) {
> >  		condlog(3, "reset log (signal)");
> > @@ -4160,15 +4166,19 @@ child (__attribute__((unused)) void *param)
> >  		pthread_testcancel();
> >  		if (!need_to_delay_reconfig(vecs)) {
> >  			enum force_reload_types reload_type;
> > +			LIST_HEAD(tmp_wait_list);
> >  
> >  			pthread_mutex_lock(&config_lock);
> >  			reload_type = reconfigure_pending == FORCE_RELOAD_YES ?
> >  				FORCE_RELOAD_YES : FORCE_RELOAD_WEAK;
> >  			reconfigure_pending = FORCE_RELOAD_NONE;
> >  			delayed_reconfig = false;
> > +			splice_wait_list(&config_wait_list, &tmp_wait_list);
> >  			pthread_mutex_unlock(&config_lock);
> >  
> >  			rc = reconfigure(vecs, reload_type);
> > +
> > +			wakeup_event_waiter(&tmp_wait_list);
> 
> Should we also wake up waiters when reconfigure() has failed?
> 

Good question. Maybe I should add the ability to set an error on wakeup.
Otherwise, we either wake them up and they think the reconfigure passed,
or they have to wait to timeout.

> 
> >  		} else {
> >  			pthread_mutex_lock(&config_lock);
> >  			delayed_reconfig = true;
> > diff --git a/multipathd/main.h b/multipathd/main.h
> > index b66208e..76d0919 100644
> > --- a/multipathd/main.h
> > +++ b/multipathd/main.h
> > @@ -34,7 +34,8 @@ void exit_daemon(void);
> >  const char *daemon_status(bool *pending_reconfig);
> >  enum daemon_status wait_for_state_change_if(enum daemon_status oldstate,
> >  					    unsigned long ms);
> > -void schedule_reconfigure(enum force_reload_types requested_type);
> > +void schedule_reconfigure(enum force_reload_types requested_type,
> > +			  struct list_head *wait_node);
> >  int need_to_delay_reconfig (struct vectors *);
> >  int ev_add_path (struct path *, struct vectors *, int);
> >  int ev_remove_path (struct path *, struct vectors *, int);
> > diff --git a/multipathd/multipathd.8.in b/multipathd/multipathd.8.in
> > index 632cbe4..88440c7 100644
> > --- a/multipathd/multipathd.8.in
> > +++ b/multipathd/multipathd.8.in
> > @@ -274,13 +274,27 @@ group index, starting with 1.
> >  .B reconfigure
> >  Rereads the configuration, and reloads all changed multipath devices. This
> >  also happens at startup, when the service is reload, or when a SIGHUP is
> > -received.
> > +received. This command schedules the reconfiguration and returns immediately.
> > +.
> > +.TP
> > +.B reconfigure wait
> > +Rereads the configuration, and reloads all changed multipath devices. This
> > +also happens at startup, when the service is reload, or when a SIGHUP is
> > +received. This command waits for the reconfiguration to complete before
> > +returning.
> 
> We should add that a client timeout may occur before this command completes.
> While this holds generally and not just for this command, it's more likely
> to occur for this command than for others.

Makes sense.
 
> >  .
> >  .TP
> >  .B reconfigure all
> >  Rereads the configuration, and reloads all multipath devices regardless of
> >  whether or not they have changed. This also happens when \fImultipath -r\fR is
> > -run.
> > +run. This command schedules the reconfiguration and returns immediately.
> > +.
> > +.TP
> > +.B reconfigure all wait
> > +Rereads the configuration, and reloads all multipath devices regardless of
> > +whether or not they have changed. This also happens when \fImultipath -r\fR is
> > +run. This command waits for the reconfiguration to complete before returning.
> 
> Same remark as above.

Yep

-Ben
 
> Regards
> Martin
> 
> -- 
> Martin Wilck <mwilck@suse.com>

