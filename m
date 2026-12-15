Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347266;
	b=Woc9fA+yvOSlERdYKeaGu6Tklz3aM2GsguyAIU3/VAROBLna9AFZatuijm0ZPy7HQuKX
	 CdHw7YziJjqKTmROFCUl+uXv9rIf5guHfGGQNjf3QOmbltkqsbctUFOCx8zER7f+zmvBE
	 ESIXyGiWSr6B9vPH0aXs5V3pE2C/EetVYGzshQ0ZcmYiJ+AXCHKFfMIMvd1FggZrfgZ8c
	 HiHtXF+x50+Ehgb0XVPPk6GFmv/v+VgwW8vK4BqPyCplr15RDWXwUtq1SeOkbXUkih3FK
	 i21jK5pbLNCsy0sWhv1yXyehppOYv9SWtSLwP/0K9A6hKtnzz6twDzfKA7mf5WdOfkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:To:Cc:In-Reply-To:References:Date:
	 Message-Id:X-Mailer;
	bh=FAJ2/mY3nTQzfcnKYYMu3OlHZvlWpoVZsaM7ppC+/cE=;
	b=Yd2sKnoN8BdOuFEY1OmktL/lwgSOTnkjXi+9KIGx23jKo7fTAn7eRL/O88jH/C8PZqYc
	 hzRvN1Je2ufoXrbYL87fbrcxxGaQoZBQGKTYcdBd8TtqHwuXVkfSQzVIazQx/ugjRiRIG
	 bF8bFTPqu+j87N4PJOpNGcHBYEz6Cg+h5LrkgZXjXgjIWqm8c5v9f6zOJkrnOVsQ/ef0m
	 P6kzW47H4HVrw0pu8JzqQlNRII2auOMkXzsxCFODJ00U25KrUPqtlapZVRWhgFh3SeZ+8
	 Pd7+Z1kUMg1i9V7FIutx6VnGpZT9xstzkHmEnRmrLJ+nqLMPm7Lao5ZUSEL4mnIbHtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=EzmVUxsC;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC26F606A33B
	for <dm-devel@lists.linux.dev>; Tue, 15 Dec 2026 15:07:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC26F606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=EzmVUxsC
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so9226205e9.1
        for <dm-devel@lists.linux.dev>; Tue, 15 Dec 2026 07:07:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797347262; x=1797952062; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:subject
         :content-transfer-encoding:content-type:mime-version:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FAJ2/mY3nTQzfcnKYYMu3OlHZvlWpoVZsaM7ppC+/cE=;
        b=EzmVUxsCuZHUMyjuc25mLYbDdoIZumek9brEiHy1/I7WSaXDERAZhGeZqCb/7KPyMV
         9KXQmIMjSxEn772UYzkc72SCyDHwKDAGPBXBOObJD62erFFs/IgsOS+Ac9Qul2sk2f00
         VlZ6H805Jq6mqRIJWgIkgKLbAgt3ISbLh2xcIJBQX7yLVpLzu8tmQ3ZtCcUl3o5nl/ak
         hGu2s9NoOp4hrxE3VWU3uY/ocp4Zl1oDg4tYG/vhjROl8X0HUb508G0z/houqTxq4UY8
         XIVGkC6sVWoIgxwoRo/qWxiBnhOTJ2yuJfLNr4t0FJ4cXyFFhgGDwxPX3IszdQFOMM7b
         6hPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347262; x=1797952062;
        h=message-id:date:references:in-reply-to:cc:to:subject
         :content-transfer-encoding:content-type:mime-version:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FAJ2/mY3nTQzfcnKYYMu3OlHZvlWpoVZsaM7ppC+/cE=;
        b=SIYOil7Z9SEtwdU1yMtLPW05FsdLuAcKrmQOTV/IIKhujaWee7g+NHhUJXRdGFKIvB
         usMQEB4bbbBp27e2c6DJurHKJ6gg+lt2Q/Uy9bEP99MMN4tkXh2In0y/F+eC3PcQobSJ
         r3VNEVlkaGyhXrf3OqDgeCIZS4FNEdr7eN/dAj4LCuBkFSy3eIgD8Z7pZuSEsZVaXC2v
         OxQDI1T2YHNBIZZUmWgEzlPJH1lVJVhWCDR9KkaVpV52MKToiOjQ9YsKclZCUH4CmjS2
         7zd3hvT9BLKKU/VQs2nm0mUy5auAXzsfUatrHG25kCzf6AmaL0m6uVNx5YhwFTA18KY1
         26kQ==
X-Gm-Message-State: AB4q+uEfvxnv/hZ/I1pTmlM6TRVZnI2rcwPpONDIhiY4PAdEs7xKETYR
	cHD3810dlZVjJ+pmM5wgYcmIIO64irdlhNH5VXYe0y1SU1HJXN2TzObvKEvn6D8k6x8=
X-Gm-Gg: AZFdTZfIHTZ+sEhapLdHv0hrrunslbsgjgg/e+RcbdZmmcwd1XZjTMQPZw673/w+JPK
	FPiey2WWooxieyWcvfKbnQRMhefKzWKfR8iHfV3Owe7YcNRzMez8iC0rzujCGvmY+BPyTMdgLPq
	MRghtUAfaeO48MOWRJmJWokITfhg2VLly+odaui8W4y4XaHofPAYoq0/JPIROg2O/Nw/GAMjf8+
	wZdw8rtidmkD6VJFxQGVbQ9i3E1sXdBMAihulXiCSRwcxMnk46njB4keQ6QvqJeUVqaOXS0cvty
	PCjCF/VpLNrZwxFfaQbOfDvus/+/l0XGiMguBQfBlYtrdmWROmGpzR5zeqVuxj+smG+DQPM1Nnu
	4ulkFW5CbT+xZKrWa+bxEeqPWOSutRsiV7elcDyVbPfrV3NptDkbfRi/x0GjiSu3MrVAWBkbbW+
	8/9biv/WqNiplTkBxh4Ixgj7s2LlNKBHc0y6cdy3IYWfOMHUCarEG5fCE8gL1vyPT+J2QcixUzA
	fh03m76Wo5wpUYCZLW4YlKAXX5JJXyBxPyKX3kV3Lqd4qjePbGARXd8thb5P31pW69Er3x38NIG
	dsNW4DIgSYEygiJ31r4NUBZ+uWYm+bVK7bPdbSa/Ox0YNphtl1CT1ZO+8lofOJpL7iSi9aPi/9+
	eSbnpaanwnjNBenR7H9dy3u6m3nEI900R+ZUwuZ0=
X-Received: by 2002:a05:600c:4f83:b0:4bc:1aec:987e with SMTP id 5b1f17b1804b1-4bc368b45f7mr168596105e9.20.1797347261931;
        Tue, 15 Dec 2026 07:07:41 -0800 (PST)
Received: from localhost (p200300de37172700e7f885d729fa4be7.dip0.t-ipconnect.de. [2003:de:3717:2700:e7f8:85d7:29fa:4be7])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e9f0d90fe0sm1366573f8f.26.2026.12.15.07.07.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:07:41 -0800 (PST)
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
Subject: Re: [PATCH v7 1/1] multipathd: recheck WWIDs of re-added paths
 with the device
To: Brian Bunker <brian@purestorage.com>
Cc: dm-devel@lists.linux.dev, Benjamin Marzinski <bmarzins@redhat.com>, 
 Martin Wilck <mwilck@suse.com>, 
 Christophe Varoqui <christophe.varoqui@opensvc.com>
In-Reply-To: <20261214234506.72037-2-brian@purestorage.com>
References: <20261214234506.72037-2-brian@purestorage.com>
Date: Tue, 15 Dec 2026 16:07:38 +0100
Message-Id: <179734725899.76906.1952238680020425308.b4-review@b4>
X-Mailer: b4 0.17-dev

> multipathd takes a path's WWID from udev. When a change uevent reports
> a different WWID, uev_update_path() removes the path from its map and
> re-adds it through uev_add_path(), which places it in whatever map owns
> the new WWID. The removal can block for seconds while the map is
> suspended, so by the time the path is re-added, the WWID in the uevent
> may no longer be what the device reports. If it is wrong, the path goes
> into the map of a different LUN and I/O for one LUN is silently sent to
> another.
> 
> If recheck_wwid is set, confirm the WWID with the device over SG_IO
> before such a re-add puts the path into a map, as recheck_wwid already
> does when a failed path comes back. If the device doesn't confirm it,
> or its WWID can't be read, leave the path out of the map: orphan it,
> clear its WWID and mark it INIT_MISSING_UDEV, so the checker retriggers
> udev after retrigger_delay and the path is re-added from fresh data.
> Do the same if the path state is still pending: the kernel treats a
> new path as usable, and waiting for the state or for SG_IO would stall
> the uevent handler. A path that is down is checked by recheck_wwid once
> it comes up.
> 
> To tell these re-adds from ordinary adds, turn the need_do_map argument
> of uev_add_path() and ev_add_path() into a set of enum add_path_flags:
> ADD_PATH_LOAD_MAP, as before, and the new ADD_PATH_CHECK_WWID. The
> latter is passed only for the re-add at the end of uev_update_path()
> after udev reported a changed WWID. The re-add after a udev retrigger,
> and ordinary adds, are unchanged, so udev data obtained by a retrigger
> is trusted.
> 
> Split check_path_wwid() out of check_path_wwid_change() so that a
> failure to read the device's WWID can be told apart from a match.
> check_path_wwid_change() still returns true only on a mismatch.
> 
> Document the new case under recheck_wwid in multipath.conf(5).
> 
> Signed-off-by: Brian Bunker <brian@purestorage.com>

Email threading doesn't work correctly for your patch series.
This confuses b4. The same has happened on your v6 series already.
v1, ..., v5 were ok.

> ---
>  multipath/multipath.conf.5.in |  9 +++--
>  multipathd/cli_handlers.c     |  2 +-
>  multipathd/main.c             | 70 ++++++++++++++++++++++++++---------
>  multipathd/main.h             | 13 ++++++-
>  4 files changed, 72 insertions(+), 22 deletions(-)
>
> diff --git a/multipath/multipath.conf.5.in b/multipath/multipath.conf.5.in
> index a577dfc..c3568e7 100644
> --- a/multipath/multipath.conf.5.in
> +++ b/multipath/multipath.conf.5.in
> @@ -1382,9 +1382,12 @@ The default is: \fB\(dqNONE\(dq\fR
>  If set to \fIyes\fR, when a failed path is restored, its wwid is rechecked. If
>  the wwid has changed, the path is removed from the current multipath device,
>  and re-added as a new path. Multipathd will also recheck a path's wwid if it is
> -manually re-added. This option only works for SCSI devices that are configured
> -to use the default uid_attribute, \fIID_SERIAL\fR, or sysfs for getting their
> -wwid.
> +manually re-added, and before re-adding a path whose wwid udev reported as
> +changed. If the device doesn't confirm the new wwid, its wwid can't be read, or
> +the path's state isn't known yet, the path is left out of the multipath device
> +and udev is asked to report its wwid again. This option only works for SCSI
> +devices that are configured to use the default uid_attribute, \fIID_SERIAL\fR,
> +or sysfs for getting their wwid.
>  .RS
>  .TP
>  The default is: \fBno\fR
> diff --git a/multipathd/cli_handlers.c b/multipathd/cli_handlers.c
> index f5a13c4..4b28917 100644
> --- a/multipathd/cli_handlers.c
> +++ b/multipathd/cli_handlers.c
> @@ -673,7 +673,7 @@ cli_add_path (void *v, struct strbuf *reply, void *data)
>  			return 1;
>  		}
>  	}
> -	return ev_add_path(pp, vecs, 1);
> +	return ev_add_path(pp, vecs, ADD_PATH_LOAD_MAP);
>  blacklisted:
>  	append_strbuf_str(reply, "blacklisted\n");
>  	condlog(2, "%s: path blacklisted", param);
> diff --git a/multipathd/main.c b/multipathd/main.c
> index 9bce4d6..29203b1 100644
> --- a/multipathd/main.c
> +++ b/multipathd/main.c
> @@ -1086,15 +1086,25 @@ handle_path_wwid_change(struct path *pp, struct vectors *vecs)
>  	return removed;
>  }
>  
> -bool
> -check_path_wwid_change(struct path *pp)
> +enum wwid_check_result {
> +	WWID_CHECK_MATCH,
> +	WWID_CHECK_MISMATCH,
> +	WWID_CHECK_FAILED,
> +};
> +
> +/*
> + * Compare pp->wwid with the WWID that the device reports over SG_IO.
> + * WWID_CHECK_FAILED means that the device's WWID couldn't be read, so
> + * nothing is known about whether it matches.
> + */
> +static enum wwid_check_result check_path_wwid(struct path *pp)
>  {
>  	char wwid[WWID_SIZE];
>  	int len = 0;
>  	size_t i;
>  
>  	if (!strlen(pp->wwid))
> -		return false;
> +		return WWID_CHECK_MATCH;
>  
>  	/* Get the real fresh device wwid by sgio. sysfs still has old
>  	 * data, so only get_vpd_sgio will work to get the new wwid */
> @@ -1103,7 +1113,7 @@ check_path_wwid_change(struct path *pp)
>  	if (len <= 0) {
>  		condlog(2, "%s: failed to check wwid by sgio: len = %d",
>  			pp->dev, len);
> -		return false;
> +		return WWID_CHECK_FAILED;
>  	}
>  
>  	/*Strip any trailing blanks */
> @@ -1115,10 +1125,15 @@ check_path_wwid_change(struct path *pp)
>  	if (strncmp(wwid, pp->wwid, WWID_SIZE)) {
>  		condlog(0, "%s: wwid '%s' doesn't match wwid '%s' from device",
>  			pp->dev, pp->wwid, wwid);
> -		return true;
> +		return WWID_CHECK_MISMATCH;
>  	}
>  
> -	return false;
> +	return WWID_CHECK_MATCH;
> +}
> +
> +bool check_path_wwid_change(struct path *pp)
> +{
> +	return check_path_wwid(pp) == WWID_CHECK_MISMATCH;
>  }
>  
>  /*
> @@ -1127,8 +1142,7 @@ check_path_wwid_change(struct path *pp)
>   */
>  static int uev_update_path (struct uevent *uev, struct vectors * vecs);
>  
> -static int
> -uev_add_path (struct uevent *uev, struct vectors * vecs, int need_do_map)
> +static int uev_add_path(struct uevent *uev, struct vectors *vecs, unsigned int flags)
>  {
>  	struct path *pp;
>  	int ret = 0, i;
> @@ -1180,7 +1194,7 @@ uev_add_path (struct uevent *uev, struct vectors * vecs, int need_do_map)
>  				     DI_ALL | DI_BLACKLIST);
>  			pthread_cleanup_pop(1);
>  			if (r == PATHINFO_OK && !prev_mpp)
> -				ret = ev_add_path(pp, vecs, need_do_map);
> +				ret = ev_add_path(pp, vecs, flags);
>  			else if (r == PATHINFO_OK &&
>  				 !strncmp(pp->wwid, prev_mpp->wwid, WWID_SIZE)) {
>  				/*
> @@ -1255,7 +1269,7 @@ uev_add_path (struct uevent *uev, struct vectors * vecs, int need_do_map)
>  		conf = get_multipath_config();
>  		pp->checkint = conf->checkint;
>  		put_multipath_config(conf);
> -		ret = ev_add_path(pp, vecs, need_do_map);
> +		ret = ev_add_path(pp, vecs, flags);
>  	} else {
>  		condlog(0, "%s: failed to store path info, "
>  			"dropping event",
> @@ -1297,8 +1311,7 @@ sysfs_get_ro (struct path *pp)
>   * 0: added
>   * 1: error
>   */
> -int
> -ev_add_path (struct path * pp, struct vectors * vecs, int need_do_map)
> +int ev_add_path(struct path *pp, struct vectors *vecs, unsigned int flags)
>  {
>  	struct multipath * mpp;
>  	char *params __attribute__((cleanup(cleanup_charp))) = NULL;
> @@ -1315,6 +1328,27 @@ ev_add_path (struct path * pp, struct vectors * vecs, int need_do_map)
>  		condlog(0, "%s: failed to get path uid", pp->dev);
>  		goto fail; /* leave path added to pathvec */
>  	}
> +	/*
> +	 * The path is re-added because udev reported a new WWID, possibly in
> +	 * an old uevent. Confirm it with the device before the path can end up
> +	 * in the map of another LUN. If that fails, or the path state isn't
> +	 * known yet, leave the path out and retrigger udev.
> +	 */
> +	if ((flags & ADD_PATH_CHECK_WWID) && pp->recheck_wwid == RECHECK_WWID_ON &&
> +	    (pp->state == PATH_PENDING ||
> +	     ((pp->state == PATH_UP || pp->state == PATH_GHOST) &&
> +	      check_path_wwid(pp) != WWID_CHECK_MATCH))) {
> +		struct config *conf;
> +
> +		condlog(2, "%s: not adding path, wwid '%s' not confirmed by device",
> +			pp->dev, pp->wwid);

In the PATH_PENDING case, this message is misleading.

> +		memset(pp->wwid, 0, WWID_SIZE);
> +		pp->initialized = INIT_MISSING_UDEV;
> +		conf = get_multipath_config();
> +		pp->tick = conf->retrigger_delay;
> +		put_multipath_config(conf);
> +		goto fail;
> +	}

So you decided not to extend the wait time for the PATH_PENDING case. I suppose this
means that more often than not we will hit exactly this case. The uev_update_path()
will detect a wwid mismatch, we the checker won't be finished when we reach this code,
and we will treat the path as a new one. Later the checker will retrigger an uevent.
When that uevent arrives, we will have forgotten the old WWID, and trust the new one
that udev reports, whether or not it's the same as before.

I guess this is fine for now, but please print a different message in the PATH_PENDING
case so that if we hit this situation and fail, we will able to diagnose it. With that,
I'll ack the patch.

Regards
Martin

-- 
Martin Wilck <mwilck@suse.com>
