Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345836;
	b=40FYyXX3yVzXxRi+Zvbj29s3gPPnmU27jNOtziHccHXKsQ2fW+t/6OsduepV6yNga1k5
	 F5NYmvwX8CMLFWVTZxLQRTmobpjTHJbpP9GNcmm0NTbvG7JtPmQJ5mlO8bxSSSX2rvmAz
	 RV44L7qmRKPNlGQt/gYTPBmay2U2l4m3R8rzEBIzxCmD+DTI8lswdMQzo6MY5DDgmDW0w
	 wzeQG0l40X9adaLt7BF9Nsinc0SXB0kz8PSHJh5TL9BjiMLXUp/3k9r9Zi8pfCz+YarHL
	 YI4XnDtBpSUew4fHDKLjihw7HXiLeoH9E/PDTGdXFcnRP0Ub/+W1Bf8AKwMxy1BT72g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:To:Cc:In-Reply-To:References:Date:
	 Message-Id:X-Mailer;
	bh=yveNXcvAY7+Qf7HXWLzInMFSYPBnVQdN6TUPu6sf+ZQ=;
	b=0Lt9e8YJpKHLTtalzuqfOQzQIUmaRpr0yvUZXZPJABfNSZb3cccPiEuiFVpMFMTjRaIB
	 bmgz5JK2SoHh3ZDoD8o4a1blhhjkpDPv0RKm4pWhJV+VDOBzltdiWMzltgpfwG+8u/3F4
	 gzHmNRYvy6+1bCs7ZQLUUWtgLRbkbJsVLcoi1K0uTCfO5RhTJCTg828OwuYXvJKXgyBZP
	 fUTJu2UfTZx74O/eVW4MmQ3Dc6b3ttikXq22c+hqTtOHH4QhHH+nxmNqsIQwrERTiHtdR
	 OfG0uXTwdPxz2bpfGzCpPfPR9fBKCZ2NFto9XuuBuhKrTMe2kJTHPogFrlQusccW0KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=SQbImOrT;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B43A606A31D
	for <dm-devel@lists.linux.dev>; Tue, 15 Dec 2026 14:43:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B43A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=SQbImOrT
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so6412425e9.0
        for <dm-devel@lists.linux.dev>; Tue, 15 Dec 2026 06:43:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797345834; x=1797950634; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:subject
         :content-transfer-encoding:content-type:mime-version:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yveNXcvAY7+Qf7HXWLzInMFSYPBnVQdN6TUPu6sf+ZQ=;
        b=SQbImOrTO0sW5qwYU/Wb0zl9YzatuszGvmD9VpN0vfyYySpBqbAMQfzkgWHeVuoJjO
         xw01L8f5dtfBqd9Y/4F82mQm3R0M4qBugGadoF9EXYDh1aMq7Nm4VAOxEFqnA0SnRTv5
         /kcm0srUwC/4AqF3q434vdBICi+yJrp0S97TtZpaicfPlqGaCAYwwtrDMFuu3FLJptM2
         Yqo0txmvP8BD1oXwk4bUKO4MrL/orvIwcOtEf/2kTmJwttFDgZ7Jc1uAp+fKK4UB2Ftp
         GoHdI22wEv2IzusudaqJ8MdGfz1Fav/8ml8enYsdBxwnyasRzVkYjZ2KycyGXN693PAy
         Y3NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345834; x=1797950634;
        h=message-id:date:references:in-reply-to:cc:to:subject
         :content-transfer-encoding:content-type:mime-version:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yveNXcvAY7+Qf7HXWLzInMFSYPBnVQdN6TUPu6sf+ZQ=;
        b=dYnwgJxUJRNJR1Chyr6+gI3Z8gx4ZEBPvVN8BCBEalCDVLyEnILoBIkgZCjOxRiea0
         9jg8fZ8uoYc9ERqR54JpcB3pNP1qeAWD7o+IzerTGZjAUdHsFZ47ktxi4U2Uc1stYN/Y
         XazwGjmHQUcvPptIjwvkW2iNe1jpL4BvMpLW2A1BcMzTHmvpC7yjOxxrwAVrr5ch3w2y
         Qm57kdbZl0yEo76oPQBPFLLeZryrzK7U2WZF1lvqdvbZtcwDRCfuQ+Ek2ASShIraDK7O
         Hh0yNSxa58xz/ClzU39ul09hOxjpe++7j/nG/35smWgyhN9PISwzfktNZqY4RA4oK5yN
         mqNw==
X-Gm-Message-State: AB4q+uHcxoG0IbGu9iR5r7z72A5ks/ldQqr0qV+WStpj2XCMtyX/bJMz
	2yA0MgVJ3zfpJl4/Q2mwq1JaQL2F0JmegiHoAxgWwGFW0EYo/yN6VIVYj8xOJgABdWc=
X-Gm-Gg: AZFdTZeSY1kGo9mF+eX3DbUGHypUJMHcCttaZ5bwmMsAe+dcyMBQJB6+DPE05OqStgJ
	IhJHsOTuQoI3SY8IP3UuED3GK1CICKqVtHO8xqN/czGZp8CSLlEIAKw7J0bk5561tFZ46RZTVTx
	Qs03ZpcmdbtlS93Aeaqc3cp9J9CwVR3QgY76Pl0EKA+wOIo4BKfigcEW0b7kyKe0WBugdIXJ8pz
	4X8scYx1h22yaD0/wtyFlIi3rd3bUcmHjPC0r3adAwxpsNNzuz75vzx541JlL8C081DZmBX/cKg
	yiEF8RKa3C+6qIlHOvJ4ch+DCgYL3fMCoCKX48HA12OncaZoZafGr6vdXvBWhO5jDATTppi+6Tt
	whLHttpjq7GvrLgvUyTTQ4BtXinbqVbsLC0V8U/22pb94HO2Ky0kwoA0WiHu1xF/T9P3pYIzTLO
	WibfJCBY6Xi9wH8JjUTPMtHOFnclId8FT0ZPPuwUH52JjkpMRkzRI71m9TlAG+P8Qiul8cvsRaJ
	Shroj3QzcgaKW+/g/rYbBkPat1LZ6rsw/MQKvKbDgRwQ7ZiXrRTl/kk5m0BdacJQWBP50CuAtSC
	PjmRyzKCDKpFLjBMQpGAEAU70Tpcxq4mkko7418PV4U3KZnQQdMHqmV6pQwH8uI6GtC2SOJfOBV
	4YeFI8dGi5q5JHYpXD1FkgIQWkPv2Q881dJCT9A==
X-Received: by 2002:a05:600c:1d1e:b0:4bb:5f07:10d7 with SMTP id 5b1f17b1804b1-4bd8c4ee649mr44979365e9.26.1797345833734;
        Tue, 15 Dec 2026 06:43:53 -0800 (PST)
Received: from localhost (p200300de37172700e7f885d729fa4be7.dip0.t-ipconnect.de. [2003:de:3717:2700:e7f8:85d7:29fa:4be7])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e95ae5fde7sm4135614f8f.7.2026.12.15.06.43.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 06:43:53 -0800 (PST)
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
Subject: Re: [PATCH v2 1/1] multipathd: add a flushing reload command
To: Ganesh Andhale <gandhale@redhat.com>
Cc: dm-devel@lists.linux.dev, bmarzins@redhat.com, mwilck@suse.com
In-Reply-To: <20261215084247.85990-2-gandhale@redhat.com>
References: <20261215084247.85990-1-gandhale@redhat.com>
 <20261215084247.85990-2-gandhale@redhat.com>
Date: Tue, 15 Dec 2026 15:43:49 +0100
Message-Id: <179734582980.56994.10944638738952760162.b4-review@b4>
X-Mailer: b4 0.17-dev

> Multipath maps keep their existing queue limits on a noflush reload,
> even if a user changes a queue limit on an underlying path device.
> A resize uses a flushing reload, but there is no command to request
> one when the map size stays the same. Users must remove and recreate
> the map to pick up the new limits in that case.
> 
> Add "reload map <map> flushio" to let users refresh queue limits on
> an existing map. Reuse the flushing reload path used by resize and
> preserve the behavior of plain reload. Document the risk of failing
> queued I/O and add a CLI parser test.
> 
> Signed-off-by: Ganesh Andhale <gandhale@redhat.com>
> ---
>  libmultipath/configure.c   |  1 +
>  libmultipath/configure.h   |  2 ++
>  libmultipath/print.c       |  2 ++
>  multipathd/callbacks.c     |  2 ++
>  multipathd/cli.c           |  1 +
>  multipathd/cli.h           |  2 ++
>  multipathd/cli_handlers.c  | 28 ++++++++++++++++++++--------
>  multipathd/fpin_handlers.c |  4 ++--
>  multipathd/main.c          | 18 ++++++++++--------
>  multipathd/main.h          |  3 ++-
>  multipathd/multipathd.8.in | 13 ++++++++++++-
>  tests/cli.c                |  3 +++
>  12 files changed, 59 insertions(+), 20 deletions(-)
>
> diff --git a/libmultipath/configure.c b/libmultipath/configure.c
> index 9d6aec4..ad2576f 100644
> --- a/libmultipath/configure.c
> +++ b/libmultipath/configure.c
> @@ -939,6 +939,7 @@ int domap(struct multipath *mpp, char *params, int is_daemon)
>  		r = dm_addmap_reload(mpp, params, 0);
>  		break;
>  
> +	case ACT_RELOAD_FLUSH:
>  	case ACT_RESIZE:
>  	case ACT_RESIZE_RENAME:
>  		if (mpp->ghost_delay_tick > 0 && pathcount(mpp, PATH_UP))
> diff --git a/libmultipath/configure.h b/libmultipath/configure.h
> index 45ac54f..01fc9a5 100644
> --- a/libmultipath/configure.h
> +++ b/libmultipath/configure.h
> @@ -11,6 +11,7 @@
>  #define ACT_RENAME_STR          "rename"
>  #define ACT_CREATE_STR          "create"
>  #define ACT_RESIZE_STR          "resize"
> +#define ACT_RELOAD_FLUSH_STR    "reload_flush"
>  
>  enum actions {
>  	ACT_UNDEF,
> @@ -26,6 +27,7 @@ enum actions {
>  	ACT_IMPOSSIBLE,
>  	ACT_RESIZE_RENAME,
>  	ACT_SWITCHPG_RENAME,
> +	ACT_RELOAD_FLUSH,
>  };
>  
>  /*
> diff --git a/libmultipath/print.c b/libmultipath/print.c
> index 5d64e01..6953c6d 100644
> --- a/libmultipath/print.c
> +++ b/libmultipath/print.c
> @@ -412,6 +412,8 @@ snprint_action (struct strbuf *buff, const struct multipath * mpp)
>  		return snprint_str(buff, ACT_RENAME_STR);
>  	case ACT_RELOAD:
>  		return snprint_str(buff, ACT_RELOAD_STR);
> +	case ACT_RELOAD_FLUSH:
> +		return snprint_str(buff, ACT_RELOAD_FLUSH_STR);
>  	case ACT_CREATE:
>  		return snprint_str(buff, ACT_CREATE_STR);
>  	case ACT_SWITCHPG:
> diff --git a/multipathd/callbacks.c b/multipathd/callbacks.c
> index 2027c3a..8637506 100644
> --- a/multipathd/callbacks.c
> +++ b/multipathd/callbacks.c
> @@ -48,6 +48,8 @@ void init_handler_callbacks(void)
>  	set_handler_callback(VRB_RESUME | Q1_MAP, HANDLER(cli_resume));
>  	set_handler_callback(VRB_RESIZE | Q1_MAP, HANDLER(cli_resize));
>  	set_handler_callback(VRB_RELOAD | Q1_MAP, HANDLER(cli_reload));
> +	set_handler_callback(VRB_RELOAD | Q1_MAP | Q2_FLUSH_IO,
> +			     HANDLER(cli_reload_flush));
>  	set_handler_callback(VRB_RESET | Q1_MAP, HANDLER(cli_reassign));
>  	set_handler_callback(VRB_REINSTATE | Q1_PATH, HANDLER(cli_reinstate));
>  	set_handler_callback(VRB_FAIL | Q1_PATH, HANDLER(cli_fail));
> diff --git a/multipathd/cli.c b/multipathd/cli.c
> index 0d679c8..6e8a3b6 100644
> --- a/multipathd/cli.c
> +++ b/multipathd/cli.c
> @@ -188,6 +188,7 @@ load_keys (void)
>  	r += add_key(keys, "resize", VRB_RESIZE, 0);
>  	r += add_key(keys, "reset", VRB_RESET, 0);
>  	r += add_key(keys, "reload", VRB_RELOAD, 0);
> +	r += add_key(keys, "flushio", KEY_FLUSH_IO, 0);

Your wording is somewhat inconsistent. Why use "flushio" here while
we use "flush" everywhere else?

Nit: KEY_FLUSH_IO is a qualifier, but it is registered here in the
verb block (between "reload" and "forcequeueing"). Please move it
after "pathlist".

>  	r += add_key(keys, "forcequeueing", VRB_FORCEQ, 0);
>  	r += add_key(keys, "disablequeueing", VRB_DISABLEQ, 0);
>  	r += add_key(keys, "restorequeueing", VRB_RESTOREQ, 0);
> diff --git a/multipathd/cli.h b/multipathd/cli.h
> index 3e60738..8de7d5b 100644
> --- a/multipathd/cli.h
> +++ b/multipathd/cli.h
> @@ -63,6 +63,7 @@ enum {
>  	KEY_GROUP		= 82,
>  	KEY_KEY			= 83,
>  	KEY_PATHLIST		= 84,
> +	KEY_FLUSH_IO		= 85,
>  };
>  
>  /*
> @@ -96,6 +97,7 @@ enum {
>  	Q2_GROUP		= KEY_GROUP << 16,
>  	Q2_KEY			= KEY_KEY << 16,
>  	Q2_PATHLIST		= KEY_PATHLIST << 16,
> +	Q2_FLUSH_IO		= KEY_FLUSH_IO << 16,
>  
>  	/* byte 3: qualifier 3 */
>  	Q3_FMT			= KEY_FMT << 24,
> diff --git a/multipathd/cli_handlers.c b/multipathd/cli_handlers.c
> index f5a13c4..fc62396 100644
> --- a/multipathd/cli_handlers.c
> +++ b/multipathd/cli_handlers.c
> @@ -800,14 +800,14 @@ cli_del_maps (void *v, struct strbuf *reply, void *data)
>  }
>  
>  static int
> -cli_reload(void *v, struct strbuf *reply, void *data)
> +do_reload(void *v, struct vectors *vecs, bool flush)
>  {
> -	struct vectors * vecs = (struct vectors *)data;
> -	char * mapname = get_keyparam(v, KEY_MAP);
> +	char *mapname = get_keyparam(v, KEY_MAP);
>  	struct multipath *mpp;
>  
>  	mapname = convert_dev(mapname, 0);
> -	condlog(2, "%s: reload map (operator)", mapname);
> +	condlog(2, "%s: reload map%s (operator)", mapname,
> +		flush ? " with flush" : "");
>  	mpp = find_mp_by_str(vecs->mpvec, mapname);
>  
>  	if (!mpp)
> @@ -820,7 +820,19 @@ cli_reload(void *v, struct strbuf *reply, void *data)
>  	}
>  
>  	mpp->force_udev_reload = 1;
> -	return reload_and_sync_map(mpp, vecs);
> +	return reload_and_sync_map(mpp, vecs, flush);

In the man page change below, you warn that this will fail all queued IO.
If  count_active_paths(mpp) == 0 at the time the command is issued,
we should refuse this operation.

> +}
> +
> +static int
> +cli_reload(void *v, struct strbuf *reply, void *data)
> +{
> +	return do_reload(v, data, false);
> +}
> +
> +static int
> +cli_reload_flush(void *v, struct strbuf *reply, void *data)
> +{
> +	return do_reload(v, data, true);
>  }
>  
>  static int
> @@ -1503,7 +1515,7 @@ static int cli_set_marginal(void * v, struct strbuf *reply, void * data)
>  	}
>  	pp->marginal = 1;
>  
> -	return reload_and_sync_map(pp->mpp, vecs);
> +	return reload_and_sync_map(pp->mpp, vecs, false);
>  }
>  
>  static int cli_unset_marginal(void * v, struct strbuf *reply, void * data)
> @@ -1530,7 +1542,7 @@ static int cli_unset_marginal(void * v, struct strbuf *reply, void * data)
>  	}
>  	pp->marginal = 0;
>  
> -	return reload_and_sync_map(pp->mpp, vecs);
> +	return reload_and_sync_map(pp->mpp, vecs, false);
>  }
>  
>  static int cli_unset_all_marginal(void * v, struct strbuf *reply, void * data)
> @@ -1561,7 +1573,7 @@ static int cli_unset_all_marginal(void * v, struct strbuf *reply, void * data)
>  		vector_foreach_slot (pgp->paths, pp, j)
>  			pp->marginal = 0;
>  
> -	return reload_and_sync_map(mpp, vecs);
> +	return reload_and_sync_map(mpp, vecs, false);
>  }
>  
>  #define HANDLER(x) x
> diff --git a/multipathd/fpin_handlers.c b/multipathd/fpin_handlers.c
> index 92a61bb..681452e 100644
> --- a/multipathd/fpin_handlers.c
> +++ b/multipathd/fpin_handlers.c
> @@ -125,7 +125,7 @@ empty:
>  	/* walk backwards because reload_and_sync_map() can remove mpp */
>  	vector_foreach_slot_backwards(vecs->mpvec, mpp, i) {
>  		if (mpp->fpin_must_reload) {
> -			ret = reload_and_sync_map(mpp, vecs);
> +			ret = reload_and_sync_map(mpp, vecs, false);
>  			if (ret == 2)
>  				condlog(2, "map removed during reload");
>  			else
> @@ -426,7 +426,7 @@ static int  fpin_chk_wwn_setpath_marginal(uint16_t host_num,  struct vectors *ve
>  	/* walk backwards because reload_and_sync_map() can remove mpp */
>  	vector_foreach_slot_backwards(vecs->mpvec, mpp, i) {
>  		if (mpp->fpin_must_reload) {
> -			ret = reload_and_sync_map(mpp, vecs);
> +			ret = reload_and_sync_map(mpp, vecs, false);
>  			if (ret == 2)
>  				condlog(2, "map removed during reload");
>  			else
> diff --git a/multipathd/main.c b/multipathd/main.c
> index 17b35bf..24577de 100644
> --- a/multipathd/main.c
> +++ b/multipathd/main.c
> @@ -1768,7 +1768,7 @@ uev_update_path (struct uevent *uev, struct vectors * vecs)
>  			if (mpp->wait_for_udev != UDEV_WAIT_DONE)
>  				mpp->wait_for_udev = UDEV_WAIT_RELOAD;
>  			else {
> -				retval = reload_and_sync_map(mpp, vecs);
> +				retval = reload_and_sync_map(mpp, vecs, false);
>  				if (retval == 2)
>  					condlog(2, "%s: map removed during reload", pp->dev);
>  				else
> @@ -2362,7 +2362,7 @@ static bool update_prio(struct multipath *mpp, bool refresh_all)
>  }
>  
>  static int reload_map(struct vectors *vecs, struct multipath *mpp,
> -		      int is_daemon)
> +		      int is_daemon, bool flush)
>  {
>  	char *params __attribute__((cleanup(cleanup_charp))) = NULL;
>  	int r;
> @@ -2372,23 +2372,25 @@ static int reload_map(struct vectors *vecs, struct multipath *mpp,
>  		condlog(0, "%s: failed to setup map", mpp->alias);
>  		return 1;
>  	}
> -	mpp->action = ACT_RELOAD;
> +	mpp->action = flush ? ACT_RELOAD_FLUSH : ACT_RELOAD;
>  
>  	r = domap(mpp, params, is_daemon);
>  	if (r == DOMAP_FAIL || r == DOMAP_RETRY) {
> -		condlog(3, "%s: domap (%u) failure "
> -			"for reload map", mpp->alias, r);
> +		condlog(3, "%s: domap (%u) failure for %s map",
> +			mpp->alias, r,
> +			flush ? "reload-flush" : "reload");


Nit: the same action has three spellings: "reload_flush"
(ACT_RELOAD_FLUSH_STR), "reload-flush" here, and "reload map with flush"
in do_reload(). Consider using just one spelling.

>  		return 1;
>  	}
>  
>  	return 0;
>  }
>  
> -int reload_and_sync_map(struct multipath *mpp, struct vectors *vecs)
> +int reload_and_sync_map(struct multipath *mpp, struct vectors *vecs,
> +			bool flush)
>  {
>  	int ret = 0;
>  
> -	if (reload_map(vecs, mpp, 1))
> +	if (reload_map(vecs, mpp, 1, flush))
>  		ret = 1;
>  	if (setup_multipath(vecs, mpp) != 0)
>  		return 2;
> @@ -3230,7 +3232,7 @@ static void checker_finished(struct vectors *vecs, unsigned int ticks,
>  			if (mpp->wait_for_udev != UDEV_WAIT_DONE) {
>  				mpp->need_reload = false;
>  				mpp->wait_for_udev = UDEV_WAIT_RELOAD;
> -			} else if (reload_and_sync_map(mpp, vecs) == 2) {
> +			} else if (reload_and_sync_map(mpp, vecs, false) == 2) {
>  				/* multipath device deleted */
>  				i--;
>  				continue;
> diff --git a/multipathd/main.h b/multipathd/main.h
> index b66208e..c35dfd4 100644
> --- a/multipathd/main.h
> +++ b/multipathd/main.h
> @@ -45,7 +45,8 @@ void handle_signals(bool);
>  int refresh_multipath(struct vectors * vecs, struct multipath * mpp);
>  int setup_multipath(struct vectors * vecs, struct multipath * mpp);
>  int update_multipath(struct vectors *vecs, char *mapname);
> -int reload_and_sync_map(struct multipath *mpp, struct vectors *vecs);
> +int reload_and_sync_map(struct multipath *mpp, struct vectors *vecs,
> +			bool flush);
>  
>  bool handle_path_wwid_change(struct path *pp, struct vectors *vecs);
>  bool check_path_wwid_change(struct path *pp);
> diff --git a/multipathd/multipathd.8.in b/multipathd/multipathd.8.in
> index 71228fa..7034646 100644
> --- a/multipathd/multipathd.8.in
> +++ b/multipathd/multipathd.8.in
> @@ -296,7 +296,18 @@ of its path devices.
>  .
>  .TP
>  .B reload map|multipath $map
> -Reload a multipath device.
> +Reload a multipath device. A regular reload leaves the map's queue limits
> +unchanged when the underlying path devices' queue limits change.

"A regular reload" is confusing. Just say "This leaves ...", or discard this
hunk entirely - after all, you haven't changed this functionality.

> +.
> +.TP
> +.B reload map|multipath $map flushio
> +Reload a multipath device and flush outstanding I/O so the map refreshes
> +its queue limits from the underlying paths.

Suggestion:

"Reload a multipath device and flush outstanding I/O. In contrast to a regular
reload, the flushing reload causes the map's queue limits to be adapted to the
limits of the path devices.

> +.IP
> +.B Note:
> +I/O cannot remain queued during a flushing reload. If the map is configured
> +to queue I/O when no usable paths are available, the reload can cause that
> +I/O to fail.

Suggestion:

"A flushing reload causes all queued I/O that can't be immediately flushed to fail.
Be sure that at least one healthy path is available when sending this command,
in particular if no_path_retry is to set to anything but 'fail'."

>  .
>  .TP
>  .B fail path $path
> diff --git a/tests/cli.c b/tests/cli.c
> index fbcca09..033f487 100644
> --- a/tests/cli.c
> +++ b/tests/cli.c
> @@ -169,6 +169,8 @@ client_2param(show_map_xy_raw_format_h, "show map xy raw form %h",
>  client_test(show_map_xy_format_h_raw, "show map xy form %h raw", 0,
>  	    VRB_LIST|(KEY_MAP<<8)|(KEY_FMT<<16)|(KEY_RAW<<24), false);
>  client_param(list_path_sda, "list path sda", VRB_LIST|Q1_PATH, "sda");
> +client_param(reload_map_flushio, "reload map mpatha flushio",
> +	     VRB_RELOAD|Q1_MAP|Q2_FLUSH_IO, "mpatha");
>  client_param(add_path_sda, "add path sda", VRB_ADD|Q1_PATH, "sda");
>  client_test(list_list_path_sda, "list list path sda", 0,
>  	    VRB_LIST|(VRB_LIST<<8)|(KEY_PATH<<16), false);
> @@ -220,6 +222,7 @@ static int client_tests(void)
>  		cmocka_unit_test(client_test_show_map_xy_format_h_raw),
>  		cmocka_unit_test(client_param_list_path_sda),
>  		cmocka_unit_test(client_param_add_path_sda),
> +		cmocka_unit_test(client_param_reload_map_flushio),

Nit: the test is defined before client_param_add_path_sda but
registered after it.

Regards
Martin

-- 
Martin Wilck <mwilck@suse.com>
