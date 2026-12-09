Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850353;
	b=myseu4nuMLjwDni9+P9EXhhgc65iflBUjQiHgUlGuVVHQY/E7udRsJPPGbUi/qcgPnwQ
	 8J5C/GCQIAsalv5YjTsGKru7LucuOUApDuYpnGIBrR/azM8jPxI0UxD/aN9aYfVVUigVw
	 tnnKHLDrHQq9NmIUEeazlMKj27ycr928v8WY0+RG8/XC4ESUDUQr95EaODg3tL26si+hA
	 osUuqJrRZMclHPcAEBE6JrvtzSBbFIEoY1oW1jYW6j22AvnIGbmmVwqLHHJoa2hqvvC0H
	 zPDT8+TGXXkKDW6TgirObVRe2TcFsksp0YDnxTyFm7moISSM5bwSo7880gxBe6cM6uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850353;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:To:Cc:In-Reply-To:References:Date:
	 Message-Id:X-Mailer;
	bh=AX/i5ZHRwNl33Sdfmj7KcAD4OZz5F3XHi9D3s9VGFb8=;
	b=g0tG7CUre6LwNSvjkjIFLGNp98f7f0z9E6M3DPYGMTGvPiMM9PTOTAz2tO6A8i6OvAAG
	 EebHOrxRLoQBBzulP7hjWYdSyT/j4/CaSpv8GG2oYAviem+qSl+QDai8CYzhSFDmgFSxp
	 cQgR56QXTnDOKHT0YBC+zP3dNTyFvzaD9fdfpcoqf5DkP3E/WmyJXztEuuGlph8Sno5X3
	 df3EjsRVXwQoyF1EbpXlecQBjweMNtouijutmg8sFmyfjmSEmsvxMPmta3SXSYIUbwdC3
	 XT+zrmIgsulqKNpzIOeWG6zdNeJQnbl+WjAzKvg3n5uXwH6PoG2Ueqb5+QmTY60oofQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b="VOnhi/2p";
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C40A606A323
	for <dm-devel@lists.linux.dev>; Wed,  9 Dec 2026 21:05:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C40A606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=VOnhi/2p
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso856014f8f.1
        for <dm-devel@lists.linux.dev>; Wed, 09 Dec 2026 13:05:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796850351; x=1797455151; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:subject
         :content-transfer-encoding:content-type:mime-version:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AX/i5ZHRwNl33Sdfmj7KcAD4OZz5F3XHi9D3s9VGFb8=;
        b=VOnhi/2p73AuY+fTW/LpIz4JQCmwz+fAVE1E7miWV4rOWvLWtPYsOJzppVCwNj6+7b
         KYwFHkRV6vfaodKqNFGlYMZjbenj3nlkmCnFp0weGcYTt+1rMZ3RhPNPPTeksg9nczNr
         DiCJZhfaGZBCk2lrghq2+te9aJnLMIe7YkX0bOdQe47a6IuGpD0YuL0aUd1HepEpuH8E
         u5BR75qrlJC2sfSgvvTCVlGUzDI9x3ZGMAr92E9LmUvZhepf2sOVP28Cpl+0OcJSq03f
         DMMtELGIYsbe+dVNYpf3ZgRW1wlwCHyZ1jB+8lBCt37/W0o0I+QPLqfaU+zBQQHxh34P
         rhiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796850351; x=1797455151;
        h=message-id:date:references:in-reply-to:cc:to:subject
         :content-transfer-encoding:content-type:mime-version:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AX/i5ZHRwNl33Sdfmj7KcAD4OZz5F3XHi9D3s9VGFb8=;
        b=poK5IBI/+BcHZ2Kr3vEmM5XJ9bMVH48Fc28RQpMBT/2hLyhgLik2TE9UbWTm5bCWj2
         euxQMFliUHA1WN/IxXU4UH1zxnafHRQ86syGGsrWOKA/OPmc45Y0jNTTHUDB/1KM7sGQ
         zt0h6eWVeyB981KGKgko+xpJw7l0qDxK7Z2vZGtaEtW/paC3rbwAcI9iyuPPrFcV9k6E
         efait2RDe/PcEfmFv+iNXPsOj8Lf7hPWJyubMjoGXO592kPHChe56RYRz0x8p0+Duv0L
         TXcnuRTG7niQhUYhp/QCXRwnFDG8c/hd58HYvdEArXK2NtotEin5lH+h4TqjPp/gpugX
         4Esg==
X-Forwarded-Encrypted: i=1; AL+hErHYrPghFVzl4dypS37bbiNSmB94Rap2vdTUg593p8yKrnHmKUS70hrjRzfq7kgQPGQKDX3rFwjogg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGRY1D74Cppr5HbkTMOrGZWLMuUhUzp+0jmOS6doIeWC5lJ+bva
	DGLsaF6+uqKbleD74c4oOlPv/k4y0yNY4QAxCjn/mEWb1TVvTXww7oVjn/nQ6uEyCwc=
X-Gm-Gg: AZFdTZdw+V2VaEOd+y4M9WLs1+CtekC+XH9sRwiHYsu22ataPBOGphxqBqKnALbSukP
	uQa3rUrKQ2FiwnGu3ju7RKKtr2svwRsjoFCEyycZOcKna9AWXeDx6jNyQruJ1G3sOADOAW2HA+x
	vaVD7/pdKg4XKuJClsW0nMKcLqXOIQIBqesBDU9EnN3uStdITxJkDjPwNd2N/8sxLAenR+p96h8
	kX2cawqx9/bqfnYDRztAx1tZoGL9XldIgXmhIaj8KZMnOyb1MSKIOvgH09TM06aHFfTelO5vlsW
	AsdOwXC44PvF2EcFd2+0i59J2MyFrSYffLDnTQaVY9ZxOFlgsChHJyDPZ58EndWBBTdNO7ukctO
	tyatwuuCyBn6wC4/nqLM43llhHQe1VoxskuH6k5aY94pJeQJU47KpHd+LfU7Qye4tJ4mVoNNnJU
	ap1D4ZmiJlW/EL1gKJ2iYKblWQ/5HRtJrAPOI/2hFwucDSUwcxCGR5TfaU4oA9VSRyM81C7YmXn
	2FluUrx+a/7cuWxGHJeCSd8rHRx8pbGZ1+inu6LzQAYAlK/c9cduUpGuPaH3VEWwuOh+7osm9K8
	qfbyrQUjb/y/q2Y1fWQIHHfu2X+p5KTvJvKvYxVZwA0D4LDb/8fSpaa5BKy8P5CFcQadXQKOTmE
	1TeK0urxjqbnyYXrY
X-Received: by 2002:a05:6000:2992:20b0:4d4:1345:611c with SMTP id ffacd0b85a97d-4e040259d7amr5380696f8f.2.1796850350723;
        Wed, 09 Dec 2026 13:05:50 -0800 (PST)
Received: from localhost (p200300de37172700e7f885d729fa4be7.dip0.t-ipconnect.de. [2003:de:3717:2700:e7f8:85d7:29fa:4be7])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e027be57c3sm7916882f8f.20.2026.12.09.13.05.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 13:05:50 -0800 (PST)
From: Martin Wilck <martin.wilck@suse.com>
X-Google-Original-From: Martin Wilck <mwilck@suse.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 4/4] multipathd: add commands to wait for
 reconfigures to complete
To: Benjamin Marzinski <bmarzins@redhat.com>
Cc: Christophe Varoqui <christophe.varoqui@opensvc.com>, 
 device-mapper development <dm-devel@lists.linux.dev>, 
 Martin Wilck <Martin.Wilck@suse.com>
In-Reply-To: <20261202045918.224384-5-bmarzins@redhat.com>
References: <20261202045918.224384-1-bmarzins@redhat.com>
 <20261202045918.224384-5-bmarzins@redhat.com>
Date: Wed, 09 Dec 2026 22:05:39 +0100
Message-Id: <179685033926.875024.4370095061565814601.b4-review@b4>
X-Mailer: b4 0.16.0

> Add the "reconfigure wait" and "reconfigure all wait" multipathd
> commands. These work just like the non-wait options, but they do not
> return until after the next reconfigure completes. Also add a way to
> splice wait lists, so that multipathd can keep track of which waiters
> scheduled a reconfigure before the current reconfigure runs, to deal
> with the possiblity of overlapping reconfigures.
> 
> Signed-off-by: Benjamin Marzinski <bmarzins@redhat.com>
>
> diff --git a/multipathd/callbacks.c b/multipathd/callbacks.c
> index 2027c3a..6064751 100644
> --- a/multipathd/callbacks.c
> +++ b/multipathd/callbacks.c
> @@ -44,6 +44,9 @@ void init_handler_callbacks(void)
>  	set_unlocked_handler_callback(VRB_RECONFIGURE, HANDLER(cli_reconfigure));
>  	set_unlocked_handler_callback(VRB_RECONFIGURE | Q1_ALL,
>  				      HANDLER(cli_reconfigure_all));
> +	set_unlocked_handler_callback(VRB_RECONFIGURE | Q1_WAIT, HANDLER(cli_reconfigure_wait));


> +	set_unlocked_handler_callback(VRB_RECONFIGURE | Q1_ALL | Q2_WAIT,
> +				      HANDLER(cli_reconfigure_all_wait));
>  	set_handler_callback(VRB_SUSPEND | Q1_MAP, HANDLER(cli_suspend));
>  	set_handler_callback(VRB_RESUME | Q1_MAP, HANDLER(cli_resume));
>  	set_handler_callback(VRB_RESIZE | Q1_MAP, HANDLER(cli_resize));
> diff --git a/multipathd/cli.c b/multipathd/cli.c
> index 0d679c8..25dce4e 100644
> --- a/multipathd/cli.c
> +++ b/multipathd/cli.c
> @@ -228,6 +228,7 @@ load_keys (void)
>  	r += add_key(keys, "setprhold", VRB_SETPRHOLD, 0);
>  	r += add_key(keys, "unsetprhold", VRB_UNSETPRHOLD, 0);
>  	r += add_key(keys, "pathlist", KEY_PATHLIST, 1);
> +	r += add_key(keys, "wait", KEY_WAIT, 0);
>  
>  	if (r) {
>  		free_keys(keys);
> diff --git a/multipathd/cli.h b/multipathd/cli.h
> index 6d599ca..1c6c42e 100644
> --- a/multipathd/cli.h
> +++ b/multipathd/cli.h
> @@ -64,6 +64,7 @@ enum {
>  	KEY_GROUP		= 82,
>  	KEY_KEY			= 83,
>  	KEY_PATHLIST		= 84,
> +	KEY_WAIT		= 85,
>  };
>  
>  /*
> @@ -85,6 +86,7 @@ enum {
>  	Q1_ALL			= KEY_ALL << 8,
>  	Q1_DAEMON		= KEY_DAEMON << 8,
>  	Q1_STATUS		= KEY_STATUS << 8,
> +	Q1_WAIT			= KEY_WAIT << 8,
>  
>  	/* byte 2: qualifier 2 */
>  	Q2_FMT			= KEY_FMT << 16,
> @@ -97,6 +99,7 @@ enum {
>  	Q2_GROUP		= KEY_GROUP << 16,
>  	Q2_KEY			= KEY_KEY << 16,
>  	Q2_PATHLIST		= KEY_PATHLIST << 16,
> +	Q2_WAIT			= KEY_WAIT << 16,
>  
>  	/* byte 3: qualifier 3 */
>  	Q3_FMT			= KEY_FMT << 24,
> diff --git a/multipathd/cli_handlers.c b/multipathd/cli_handlers.c
> index e5c43bd..86f050a 100644
> --- a/multipathd/cli_handlers.c
> +++ b/multipathd/cli_handlers.c
> @@ -1021,7 +1021,7 @@ static int cli_reconfigure(void *v, struct strbuf *reply,
>  {
>  	condlog(2, "reconfigure (operator)");
>  
> -	schedule_reconfigure(FORCE_RELOAD_WEAK);
> +	schedule_reconfigure(FORCE_RELOAD_WEAK, NULL);
>  	return 0;
>  }
>  
> @@ -1030,7 +1030,25 @@ int cli_reconfigure_all(void *v, struct strbuf *reply,
>  {
>  	condlog(2, "reconfigure all (operator)");
>  
> -	schedule_reconfigure(FORCE_RELOAD_YES);
> +	schedule_reconfigure(FORCE_RELOAD_YES, NULL);
> +	return 0;
> +}
> +
> +static int cli_reconfigure_wait(void *v, struct strbuf *reply,
> +				struct list_head *wait_node, void *data)
> +{
> +	condlog(2, "reconfigure wait (operator)");
> +
> +	schedule_reconfigure(FORCE_RELOAD_WEAK, wait_node);
> +	return 0;
> +}
> +
> +static int cli_reconfigure_all_wait(void *v, struct strbuf *reply,
> +			            struct list_head *wait_node, void *data)


> +{
> +	condlog(2, "reconfigure all wait (operator)");
> +
> +	schedule_reconfigure(FORCE_RELOAD_YES, wait_node);
>  	return 0;
>  }
>  
> diff --git a/multipathd/main.c b/multipathd/main.c
> index 1bb8eac..7f96204 100644
> --- a/multipathd/main.c
> +++ b/multipathd/main.c
> @@ -135,6 +135,8 @@ static enum daemon_status running_state = DAEMON_INIT;
>  static bool delayed_reconfig;
>  /* Don't access this variable without holding config_lock */
>  static enum force_reload_types reconfigure_pending = FORCE_RELOAD_NONE;
> +/* Don't access this variable without holding config_lock */
> +LIST_HEAD(config_wait_list);

Should this variable be static?


>  pid_t daemon_pid;
>  static pthread_mutex_t config_lock = PTHREAD_MUTEX_INITIALIZER;
>  static pthread_cond_t config_cond;
> @@ -336,7 +338,8 @@ void remove_map_callback(struct multipath *mpp)
>  		unblock_reconfigure();
>  }
>  
> -void schedule_reconfigure(enum force_reload_types requested_type)
> +void schedule_reconfigure(enum force_reload_types requested_type,
> +			  struct list_head *wait_node)
>  {
>  	pthread_mutex_lock(&config_lock);
>  	pthread_cleanup_push(config_cleanup, NULL);
> @@ -360,6 +363,9 @@ void schedule_reconfigure(enum force_reload_types requested_type)
>  	default:
>  		break;
>  	}
> +	if (wait_node && running_state != DAEMON_SHUTDOWN &&
> +	    reconfigure_pending == type)

I don't quite understand "reconfigure_pending == type". AFAICS, this condition is
true if reconfigure_pending was already FORCE_RELOAD_YES when the function was called,
even if the current daemon state is not IDLE, CONFIGURE, or RUNNING. SHUTDOWN
is explicitly excluded, soe START and INIT remain. I guess this is
not wrong because these states don't matter for reconfigure, but it is at
least confusing. Setting a boolean in the switch and using it in the condition
above would improve readability.


> +		wait_for_event(wait_node, &config_wait_list);
>  	pthread_cleanup_pop(1);
>  }
>  
> @@ -3657,7 +3663,7 @@ handle_signals(bool nonfatal)
>  		return;
>  	if (reconfig_sig) {
>  		condlog(3, "reconfigure (signal)");
> -		schedule_reconfigure(FORCE_RELOAD_WEAK);
> +		schedule_reconfigure(FORCE_RELOAD_WEAK, NULL);
>  	}
>  	if (log_reset_sig) {
>  		condlog(3, "reset log (signal)");
> @@ -4160,15 +4166,19 @@ child (__attribute__((unused)) void *param)
>  		pthread_testcancel();
>  		if (!need_to_delay_reconfig(vecs)) {
>  			enum force_reload_types reload_type;
> +			LIST_HEAD(tmp_wait_list);
>  
>  			pthread_mutex_lock(&config_lock);
>  			reload_type = reconfigure_pending == FORCE_RELOAD_YES ?
>  				FORCE_RELOAD_YES : FORCE_RELOAD_WEAK;
>  			reconfigure_pending = FORCE_RELOAD_NONE;
>  			delayed_reconfig = false;
> +			splice_wait_list(&config_wait_list, &tmp_wait_list);
>  			pthread_mutex_unlock(&config_lock);
>  
>  			rc = reconfigure(vecs, reload_type);
> +
> +			wakeup_event_waiter(&tmp_wait_list);

Should we also wake up waiters when reconfigure() has failed?


>  		} else {
>  			pthread_mutex_lock(&config_lock);
>  			delayed_reconfig = true;
> diff --git a/multipathd/main.h b/multipathd/main.h
> index b66208e..76d0919 100644
> --- a/multipathd/main.h
> +++ b/multipathd/main.h
> @@ -34,7 +34,8 @@ void exit_daemon(void);
>  const char *daemon_status(bool *pending_reconfig);
>  enum daemon_status wait_for_state_change_if(enum daemon_status oldstate,
>  					    unsigned long ms);
> -void schedule_reconfigure(enum force_reload_types requested_type);
> +void schedule_reconfigure(enum force_reload_types requested_type,
> +			  struct list_head *wait_node);
>  int need_to_delay_reconfig (struct vectors *);
>  int ev_add_path (struct path *, struct vectors *, int);
>  int ev_remove_path (struct path *, struct vectors *, int);
> diff --git a/multipathd/multipathd.8.in b/multipathd/multipathd.8.in
> index 632cbe4..88440c7 100644
> --- a/multipathd/multipathd.8.in
> +++ b/multipathd/multipathd.8.in
> @@ -274,13 +274,27 @@ group index, starting with 1.
>  .B reconfigure
>  Rereads the configuration, and reloads all changed multipath devices. This
>  also happens at startup, when the service is reload, or when a SIGHUP is
> -received.
> +received. This command schedules the reconfiguration and returns immediately.
> +.
> +.TP
> +.B reconfigure wait
> +Rereads the configuration, and reloads all changed multipath devices. This
> +also happens at startup, when the service is reload, or when a SIGHUP is
> +received. This command waits for the reconfiguration to complete before
> +returning.

We should add that a client timeout may occur before this command completes.
While this holds generally and not just for this command, it's more likely
to occur for this command than for others.

>  .
>  .TP
>  .B reconfigure all
>  Rereads the configuration, and reloads all multipath devices regardless of
>  whether or not they have changed. This also happens when \fImultipath -r\fR is
> -run.
> +run. This command schedules the reconfiguration and returns immediately.
> +.
> +.TP
> +.B reconfigure all wait
> +Rereads the configuration, and reloads all multipath devices regardless of
> +whether or not they have changed. This also happens when \fImultipath -r\fR is
> +run. This command waits for the reconfiguration to complete before returning.

Same remark as above.

Regards
Martin

-- 
Martin Wilck <mwilck@suse.com>
