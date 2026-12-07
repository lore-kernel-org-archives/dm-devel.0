Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682973;
	b=2CpnD3kObE63TzRBdPEhyexpiigV3K0ucsZEwSOvJVG44emra6+tmKXXi/vkHjEqEPXQ
	 hFb1HkqBjn/hAWphz7vFWlTI85cM94FbUw/yEblZ/Bk2sVlTVLc4wYP7QfcrnU7IeG1bb
	 ha6dlxcH5XSNJUdsj04IP65Ipys06Hpvh1QrDayhSLGAMdcwVovQ9cPWd8Ptei8EeU1cz
	 dGKMdrptCDXAEeIFWPsi24QPVn9J7rc/Q3KvHtIf/YSPWIlp7Mn27FTvo4IbpG1kQNLoX
	 yxZVJIj3V1+ntJY50ar6+YjEtPPtdgP54WquAymtHxDsDoRRVp0YCLSPmRnMA3olHqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:To:Cc:In-Reply-To:References:Date:
	 Message-Id:X-Mailer;
	bh=rMBI6DtqxNEczWZIkIi9ph16/lDaibUdwgsML1toJAo=;
	b=n+bfEkeWesnVemVsAf4FT8f+GMOLsve0ZeW7ZKYsaAKdx3DiZe0lVIKSfTRKnoFZ3rJd
	 2xwXXi6V369/cjj/DnEhBsy7snUnjodJ/Ig9yr4ZMxz4QFWsu3opHizQRoDORAUqBwYg8
	 8frMGuNuwkPgg5h76tFMADm2XYlEIkPkTZd04XEmIsTnRNr0u7Bl/3beeK55XbOQto4jZ
	 IENkZ/Wafu6QJO3Qywysmzh84g2d23HFu6WWe1eDzP3Eu1sakyHzYyjCA+Ktuel7pwgl1
	 7i1te7+6eqotfQZnDgILp3d4rY6sKwA6mp5Iay+VuVKRAuzuCP6DqCXMCrlsYI9GRMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=K27R1FH5;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69E4B606A33F
	for <dm-devel@lists.linux.dev>; Mon,  7 Dec 2026 22:36:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69E4B606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=K27R1FH5
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so124606f8f.2
        for <dm-devel@lists.linux.dev>; Mon, 07 Dec 2026 14:36:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796682972; x=1797287772; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:subject
         :content-transfer-encoding:content-type:mime-version:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rMBI6DtqxNEczWZIkIi9ph16/lDaibUdwgsML1toJAo=;
        b=K27R1FH5wqD5bGDaSTdlrFqJh5skUUqRqqKPv3E5av0Z3Ov6S90jGxcSZ6B66639in
         7BY1koJ5aOz3dbDpoKg7XOZTM/G4kfv5Pyy86MZV0kqWMR76Kt6HpAFMt3pvv8bcPIEj
         I7RGuJcIjE5RY56FAkPqnnmnCk+06nnxWc9owX94VmSyMaz61b1GNOOfoI5QnW+PqLcE
         eDgSMbKb0QTmk2dk79xQajhbaHcWwIrb8kw7/CtoCuaR80GzOvREOdnCLb/gdMiujzmx
         1HiUmkudov1PA+u5hGA4RryAdIj7hDS7UBZ+Us/D//lOgC6pmAb0+v66V9tUQmXcV8R9
         ARwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796682972; x=1797287772;
        h=message-id:date:references:in-reply-to:cc:to:subject
         :content-transfer-encoding:content-type:mime-version:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rMBI6DtqxNEczWZIkIi9ph16/lDaibUdwgsML1toJAo=;
        b=iYc+o9xeDNVmqSSjd4bQOtc2ikI+ioq92FhmV5PhuYOyee+W1SADU6ytXSCoIaApwB
         tlV8HFyspzMUWiFtR/mp9TwRXdl0OhGov7SSVrgE8uqoAdUXtmYLl8NQQvHHfbym6p84
         8NzR5cglk2myHU5mI8meN7Pjzih5WiRZBSQYQFPBN0yKFdVEqMs+/L7QyMcpFRjxYpml
         rlSFqZKVyscVi/Xu5vRoHduuykiA5mWAXSVsWHGx/vxKesmNUnQreolF+AM14KHqCThg
         mWJKMx+Mr9Q1qNsBQASV5bcrWn0A2VUPZHysi++AvfK6cfYdYZYMvO1PVhgyoJUf3SB/
         1qng==
X-Gm-Message-State: APuU4Z/hEih4R5oBDmbx5TwbaK2SbCB4WR84h3Z7fAXlAAvoLsrn/0CL
	XnkqJYGwXqBDuwLExFWDU2a1A1LQ1ecsmaraYiwFJoTVq61Bed08Agn4v+iIwSQeJjq2swbNI3g
	ymjyxJZE=
X-Gm-Gg: AZFdTZffzy4N8IBESt35fQ3w9RsK/B/hOw1TDWD8Onrdyil9XfbQ4tvPQJ8PP15o2xW
	l1wgXEcmwyN0odg4S2M+JKQkHGuxLD0sAyuecJRMTqY45/mMWq4L1Etrgd2bNy3Y+QCK2bqzvzS
	sf722HH1VtOmPa7ZAtwqxxlSR03obJEX5OnoGp/kbpT5zhKLHFefSHCvFUpN8mbqE5aEWPHbaQE
	/qvS2S2hbO5+adgL1LtBfT75Xk9Tz+0oAJgmupeKWf/UPL0zcHBMp9SiY2x3xNSFBdKCyjVKPct
	hx2+c4OdW6ZK7wAblgpofQU8xDJZtjLKGh/MgC4KkXL5wOj/nXYZVW/ecowwabSPM1JZUPChblA
	J3zC/ygb+IuZnW2I2zY1c3sZfwD224sjjw7MVSy+EcrF9JBSeuisf0lAcPk8N6GJjdDGcsCz92k
	8SSK5grWLTIZirOC78HUYBGAx41vxCWtK1XnCNZ2RjRQ1P7C6qh6pROLYgweH13/DJRt+OiBh2S
	t6FUyVqhvQH+ypF1cIpP+drC3y1n/vA8etgZkZLAVLf7kzX2em5hE00/jIOt9Azx4waiZwK3hS8
	SJYfCaZu/oTsE3IsFqGcgYdUR6gsRNQMDLsA5M+o7xIb1ZWawKK9skhIXys0/ZPGJytqA84K4T0
	Wc85i2j4AlA+RUzByuw==
X-Received: by 2002:a05:600c:c0ca:b0:4a1:dda8:eb73 with SMTP id 5b1f17b1804b1-4bbeb8d0c7bmr175154515e9.27.1796682971607;
        Mon, 07 Dec 2026 14:36:11 -0800 (PST)
Received: from localhost (p200300de37172700e7f885d729fa4be7.dip0.t-ipconnect.de. [2003:de:3717:2700:e7f8:85d7:29fa:4be7])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4d16e1a59a3sm27279875f8f.7.2026.12.07.14.36.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 14:36:11 -0800 (PST)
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
Subject: Re: [PATCH v5 1/1] multipathd: recheck WWIDs of re-added paths
 with the device
To: Brian Bunker <brian@purestorage.com>
Cc: dm-devel@lists.linux.dev, Benjamin Marzinski <bmarzins@redhat.com>, 
 Martin Wilck <mwilck@suse.com>, 
 Christophe Varoqui <christophe.varoqui@opensvc.com>
In-Reply-To: <20261130202558.28849-2-brian@purestorage.com>
References: <20261130202558.28849-1-brian@purestorage.com>
 <20261130202558.28849-2-brian@purestorage.com>
Date: Mon, 07 Dec 2026 23:36:06 +0100
Message-Id: <179668296665.299620.13311889336460698341.b4-review@b4>
X-Mailer: b4 0.16.0

> multipathd takes a path's WWID from udev. When a change uevent reports
> a different WWID, uev_update_path() removes the path from its map and
> re-adds it through uev_add_path(), which places it in whatever map owns
> the new WWID. The removal can block for seconds while the map is
> suspended, so by the time the path is re-added, the WWID in the uevent
> may no longer be what the device reports. If it is wrong, the path goes
> into the map of a different LUN and I/O for one LUN is silently sent to
> another.
> 
> If recheck_wwid is set and the path is up, confirm the WWID with the
> device over SG_IO before such a re-add puts the path into a map, as
> recheck_wwid already does when a failed path comes back. If the device
> doesn't confirm it, or its WWID can't be read, leave the path out of
> the map: orphan it, clear its WWID and mark it INIT_MISSING_UDEV, so
> the checker retriggers udev after retrigger_delay and the path is
> re-added from fresh data. A path that isn't up is checked by
> recheck_wwid once it comes up.
> 
> To tell these re-adds from ordinary adds, turn the need_do_map argument
> of uev_add_path() and ev_add_path() into enum path_add_mode, with a new
> PATH_ADD_REINIT value that behaves like PATH_ADD_MAP. It is passed only
> for the re-add at the end of uev_update_path() after udev reported a
> changed WWID. The re-add after a udev retrigger, and ordinary adds, are
> unchanged, so udev data obtained by a retrigger is trusted.
> 
> Split check_path_wwid() out of check_path_wwid_change() so that a
> failure to read the device's WWID can be told apart from a match.
> check_path_wwid_change() still returns true only on a mismatch.
> 
> Document the new case under recheck_wwid in multipath.conf(5).
> 
> Signed-off-by: Brian Bunker <brian@purestorage.com>

I agree with Ben that this is looking very good now. But I still have
some comments.



> [...]
> 
> @@ -1297,8 +1312,7 @@ sysfs_get_ro (struct path *pp)
>   * 0: added
>   * 1: error
>   */
> -int
> -ev_add_path (struct path * pp, struct vectors * vecs, int need_do_map)
> +int ev_add_path(struct path *pp, struct vectors *vecs, enum path_add_mode mode)
>  {
>  	struct multipath * mpp;
>  	char *params __attribute__((cleanup(cleanup_charp))) = NULL;
> @@ -1315,6 +1329,30 @@ ev_add_path (struct path * pp, struct vectors * vecs, int need_do_map)
>  		condlog(0, "%s: failed to get path uid", pp->dev);
>  		goto fail; /* leave path added to pathvec */
>  	}
> +	/*
> +	 * This path is being re-added because udev reported a different WWID
> +	 * than it had before. The uevent may have been queued long before we
> +	 * got here, and adding a path to the map of a different LUN corrupts
> +	 * data. If recheck_wwid is set and the path is up, confirm the WWID
> +	 * with the device first. If the device doesn't confirm it, or can't
> +	 * be read, leave the path out and let the checker retrigger udev to
> +	 * get a fresh WWID. A path that isn't up is checked by recheck_wwid
> +	 * when it comes up.
> +	 */
> +	if (mode == PATH_ADD_REINIT && pp->recheck_wwid == RECHECK_WWID_ON &&
> +	    (pp->state == PATH_UP || pp->state == PATH_GHOST) &&

Claude brought up the question what we should ldo here if pp->state is
PATH_PENDING.  I think it has a point. We come here from via
uev_add_path()->pathinfo(), which waits only 1 ms for obtaining a new path's
state. It's quite likely that we'll encounter PATH_PENDING here.

One thing we could do is wait a little longer for the checker,
using the same logic as in get_state(). During a failover, that may still
not be long enough. What then?

AFAICS, the best option in that case would be not adding it to the map,
and setting pp->add_when_online, to have ev_add_path() be called again
by the checker when the path comes up.


> +	    check_path_wwid(pp) != WWID_CHECK_MATCH) {
> +		struct config *conf;
> +
> +		condlog(2, "%s: not adding path, wwid '%s' not confirmed by device",
> +			pp->dev, pp->wwid);
> +		memset(pp->wwid, 0, WWID_SIZE);
> +		pp->initialized = INIT_MISSING_UDEV;
> +		conf = get_multipath_config();
> +		pp->tick = conf->retrigger_delay;
> +		put_multipath_config(conf);
> +		goto fail;
> +	}
>
> [...]
> 
> diff --git a/multipathd/main.h b/multipathd/main.h
> index b66208e..e3b4268 100644
> --- a/multipathd/main.h
> +++ b/multipathd/main.h
> @@ -36,7 +36,18 @@ enum daemon_status wait_for_state_change_if(enum daemon_status oldstate,
>  					    unsigned long ms);
>  void schedule_reconfigure(enum force_reload_types requested_type);
>  int need_to_delay_reconfig (struct vectors *);
> -int ev_add_path (struct path *, struct vectors *, int);
> +/*
> + * PATH_ADD_REINIT is PATH_ADD_MAP for a path that is being re-added
> + * because udev reported a different WWID than it had before. If
> + * recheck_wwid is set and the path is up, its WWID is confirmed with
> + * the device before the path is put into a map.
> + */
> +enum path_add_mode {
> +	PATH_ADD_NO_MAP,
> +	PATH_ADD_MAP,
> +	PATH_ADD_REINIT,
> +};

While I agree that keeping needs_reinit in ev_add_path()is more obvious,
I am not so happy with this enum.

First of all, with PATH_ADD_MAP, the map isn't necessarily added
but more often than not, just reloaded. Moreover, "load the map" and "recheck
the WWID" are orthogonal concepts. I understand that the way the logic
currently works, PATH_ADD_REINIT sort of implies PATH_ADD_MAP (in case of a
match). But still I'd prefer something like this:

enum add_path_flags {
    ADD_PATH_LOAD_MAP   = (1 << 0),
    ADD_PATH_CHECK_WWID = (1 << 1),
};

then pass it as a flags argument and check (flags & ADD_PATH_LOAD_MAP) or
(flags & ADD_PATH_CHECK_WWID). I also prefer ADD_PATH_x over PATH_ADD_x,
because these flags are evaluated by ev_add_path()). But if you have good
reasons to call it PATH_ADD_x, I'm fine with that, too.

Regards
Martin

-- 
Martin Wilck <mwilck@suse.com>
