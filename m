Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011125;
	b=VmtWvewaSxIeZxbpJGJqGIabm0Gvuv0Cg7VcBqLBwon/fqqryD25BMbZDY8t9Tv1d1hM
	 GBMXrEHQ+gaO0VyHjn9WAFuNiZM+Da5WX4eIJ7Km5fXpXkiikuEHE3LLW2w8W/HF4IRKd
	 txcusiezD+06y3ZSsd6kcR38yTT9ltoKbBABUYx6NPlCk9Vn5nJ0Fe4H3xLs/NUS1OW8S
	 nA1ERyef5Uv5qerO0GH5mov7uMBOLOpxuh+q0Qum9W9swmXSA+urC7Mmg5BLg9IjKzjS+
	 J6f6ABg2CFR4WpeTtASNqADLvoVF/okoWiSSYpnCXLGK5sxBtO9ogt+O2xq0VgEc30A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:To:Cc:In-Reply-To:References:Date:
	 Message-Id:X-Mailer;
	bh=PjYSup0or9/U3XQ5iltCPf0QiKyOD1FQHdK+f8wLJww=;
	b=SeRSGV8e9oqs/PI1+tgxViBxpoOTA9BDiMSSL7P1jAPttavOyKS6hLgOqOeYg029FqOi
	 OJAhK0WZ+LMM2n3NH8A3j2nVDo/cHp2ycZaAoMgT6aYm+yxRDheNZtFzKoNgEskVVihkz
	 06GI6bsKO9sAEmIHhKOpK+gn3ceU0wK39Po2gUm+k6jHBF4FIn0JFqHmHLkwlR/Yyw/Va
	 wo3xEdAALZFXt32ryeC6SQjrZLW83+7pYR8+0Zo9Qpw+9k1nHT8qtvuiUo9EOakgbKx05
	 Zt6Ln7URI9hIKkwjVxS2FqeaM9uXVM961hVQD8sdM4t4FQ6Ae4Bg2/OweNNmLb8K7Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=XAQoIFm0;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A87FF606A327
	for <dm-devel@lists.linux.dev>; Fri, 11 Dec 2026 17:45:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A87FF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=XAQoIFm0
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so11224525e9.3
        for <dm-devel@lists.linux.dev>; Fri, 11 Dec 2026 09:45:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797011123; x=1797615923; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:subject
         :content-transfer-encoding:content-type:mime-version:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PjYSup0or9/U3XQ5iltCPf0QiKyOD1FQHdK+f8wLJww=;
        b=XAQoIFm0Sd2zAlpxeiqctC/LLMMl9eeASXwLmcQIGVsVz6y1H19ykbBTtsoOKAjd4o
         TbkShCR5n5b1jXMvFcY5wkDCP8XndGfFp15T5eYVQDO23uHTuU9GWoAhOUNcX3i8p9aX
         FC2Ni770fC9XhiFoNr7b/lxT5Y2DIIG5hH6v0X3NPcedr5wav5VjbIupFoU2lVzSf5Fn
         6DZUcABKOla636sOJ+pq9cWqLy2tq9VbcCxKUbGe6ZzQrMit0F1XW34exkV6+PMXgpZu
         5/QqZeXq4Dp44xXykQD99XbPDTYo0ts4LXrdA+rXxNFubYsAenoFyY4g9fI6jF269HuD
         ivkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011123; x=1797615923;
        h=message-id:date:references:in-reply-to:cc:to:subject
         :content-transfer-encoding:content-type:mime-version:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PjYSup0or9/U3XQ5iltCPf0QiKyOD1FQHdK+f8wLJww=;
        b=aH49guYQf6Ov3fm7noPegFijebBLP54tUtcpLmTUgpcasix7479yfAV/AYzKzyBVkD
         a5tiKDjTjs0iw3LiMzEcfBRaZTJ6xVHXyAax64vI0mMjILxt+NKVugH2A69vDMqpzrpo
         rbjipnx1Sv2lTpgtfIbuVnq55Qd3DliCHUwl/G24gXvZbODwm4O9fMqvmzwrQMgcyzgS
         tYb0S7Q4QR8Xc+vF6iVsoeMzKvMWCjSMRlfjmKG0Ixv4mHeqjllT1EXEvGPCQW8OqQBo
         KU84pOOCqUEsdh31anS9nzel6vKej1+27aMR98BC3iCzH4dgj/cfe3TjT6eOXK0d8zPh
         FKWw==
X-Gm-Message-State: APuU4Z/hNcxWHNwrGcjvT2704cl2vtubErrnggfZm9WRrfoxYlrmVixg
	XJjB9jcMiW7IQ+u6OwoUALh4T/5djuhU0cn8y2zbqW4oq6iQvB6tOF6CqBneLVZz55O+CMRx3Ko
	a0NOLxAQ=
X-Gm-Gg: AZFdTZeFBeP5iAoxY+CGeHyIDpbfK0P9R8lf/SUlqFJ1D2bpWTbBxGUrFhb/7/4M+Ag
	GYcy3YKN3dwBmQHuTt7QxlD61tJUAdoqjFxWVhzBLE8+AS5EeOb7JgIIXlrYwJl4b4HPJXjcSVR
	hEf0q7bP/ih+Z4eSeEMBQhVukT4xDXNrqoAbLkaYDGKPiRMVXvysj6pgu05ERBm+HbML3nWZIDf
	tZMZLhIgYjqGUk3eeAVJ3hZ53Nkqb4/+5kBl5E7N3WRsvdtAcJWXBLllOSNO2pQinvtOcezK5+m
	hxGNOFkTNdGsDjIQFvoj0t+u7PVC1JdTqu6dDkqi5rjCxHJlbupDPgc0UvwD7oBh0uitjAg8M+A
	UT6zIXr1xG6ob+kZAsgehuIwNID1dBVEOnIWWtdrLD6B3XIWoqbswU7s4yNQye7E3fFRkG37VQI
	W0l6H2hcoAqLDzEgCqZcDBJ8XiIWHAPlz7uqHbqOtTgSJQS9z3QWZfV2TZf7Pmp60j/bpi7hsKR
	cBgGcrnFM1MAa0pOMM5P/yQ9MdHUppKBtuM7ZhFJ91yxzdi/iyFkP1wYg9kqk4at7JDAwFA8Jct
	6FDe8eKjAKz6TYoJC1KwqeWrq7ttsejxN2NdZsfwISmMWxmAx/HyXdMKiA4DiZ5zeXwy2vVoJpe
	/fRQoj7/RNWMoJb3V
X-Received: by 2002:a05:600c:6995:b0:4bc:268c:ba9b with SMTP id 5b1f17b1804b1-4bc27a46af9mr69388765e9.30.1797011122905;
        Fri, 11 Dec 2026 09:45:22 -0800 (PST)
Received: from localhost (p200300de37172700e7f885d729fa4be7.dip0.t-ipconnect.de. [2003:de:3717:2700:e7f8:85d7:29fa:4be7])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e3430b7ceasm6970867f8f.58.2026.12.11.09.45.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 09:45:22 -0800 (PST)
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
Subject: Re: [PATCH v6 1/1] multipathd: recheck WWIDs of re-added paths
 with the device
To: Brian Bunker <brian@purestorage.com>
Cc: dm-devel@lists.linux.dev, Benjamin Marzinski <bmarzins@redhat.com>, 
 Martin Wilck <mwilck@suse.com>, 
 Christophe Varoqui <christophe.varoqui@opensvc.com>
In-Reply-To: <20261209223621.78026-2-brian@purestorage.com>
References: <20261209223621.78026-2-brian@purestorage.com>
Date: Fri, 11 Dec 2026 18:45:18 +0100
Message-Id: <179701111891.19739.17527202704524177621.b4-review@b4>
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
> If recheck_wwid is set, confirm the WWID with the
> device over SG_IO before such a re-add puts the path into a map, as
> recheck_wwid already does when a failed path comes back. If the device
> doesn't confirm it, or its WWID can't be read, leave the path out of
> the map: orphan it, clear its WWID and mark it INIT_MISSING_UDEV, so
> the checker retriggers udev after retrigger_delay and the path is
> re-added from fresh data. If the path state is still pending, don't
> wait for it: leave the path out and set add_when_online, so the checker
> checks the WWID and adds the path once it is up. A path that is down is
> checked by recheck_wwid once it comes up.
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
> ---
>  multipath/multipath.conf.5.in |  8 ++--
>  multipathd/cli_handlers.c     |  2 +-
>  multipathd/main.c             | 82 +++++++++++++++++++++++++++--------
>  multipathd/main.h             | 13 +++++-
>  4 files changed, 83 insertions(+), 22 deletions(-)
>
> diff --git a/multipath/multipath.conf.5.in b/multipath/multipath.conf.5.in
> index a577dfc..52a7aa1 100644
> --- a/multipath/multipath.conf.5.in
> +++ b/multipath/multipath.conf.5.in
> @@ -1382,9 +1382,11 @@ The default is: \fB\(dqNONE\(dq\fR
>  If set to \fIyes\fR, when a failed path is restored, its wwid is rechecked. If
>  the wwid has changed, the path is removed from the current multipath device,
>  and re-added as a new path. Multipathd will also recheck a path's wwid if it is
> -manually re-added. This option only works for SCSI devices that are configured
> -to use the default uid_attribute, \fIID_SERIAL\fR, or sysfs for getting their
> -wwid.
> +manually re-added, and before re-adding a path whose wwid udev reported as
> +changed. If the path isn't up yet, it is added once it comes up. If the
> +device doesn't confirm the new wwid, or its wwid can't be read, the path is
> +left out of the multipath device and udev is asked to report its wwid again. This option only works for SCSI devices that are configured to use

over-long line.

> +the default uid_attribute, \fIID_SERIAL\fR, or sysfs for getting their wwid.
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
> index 9bce4d6..07489ea 100644
> --- a/multipathd/main.c
> +++ b/multipathd/main.c
> [...]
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
> @@ -1315,6 +1328,39 @@ ev_add_path (struct path * pp, struct vectors * vecs, int need_do_map)
>  		condlog(0, "%s: failed to get path uid", pp->dev);
>  		goto fail; /* leave path added to pathvec */
>  	}
> +	/*
> +	 * This path is being re-added because udev reported a different WWID
> +	 * than it had before. The uevent may have been queued long before we
> +	 * got here, and adding a path to the map of a different LUN corrupts
> +	 * data. If recheck_wwid is set, confirm the WWID with the device
> +	 * first. If the device doesn't confirm it, or it can't be read, leave
> +	 * the path out and let the checker retrigger udev to get a fresh
> +	 * WWID. If the path state isn't known yet, don't wait for it: leave
> +	 * the path out and let the checker add it once it is up, after it has
> +	 * checked the WWID. A path that is down is checked by recheck_wwid
> +	 * when it comes up.
> +	 */
> +	if ((flags & ADD_PATH_CHECK_WWID) && pp->recheck_wwid == RECHECK_WWID_ON) {
> +		if (pp->state == PATH_PENDING) {
> +			condlog(3, "%s: path state pending, adding path when online",
> +				pp->dev);
> +			pp->add_when_online = true;
> +			return 0;
> +		}

Thanks for taking care of my remark. I may have led you into the wrong direction,
though; sorry about that. This alone is not sufficient and possibly even
dangerous. If adopt_paths() is called in any other code path, for example if
an uevent for another path with the same WWID arrives, the path will be
happily added to a map using the WWID that we don't trust, which is exactly
what we wanted to avoid.

I think we've basically two options here.

1. treat this path as uninitialized: clear pp->wwid and set pp->initialized = INIT_MISSING_UDEV,
pp->tick = retrigger_delay. This would avoid the path being falsely assigned to
a map. The obvious question then is whether we can trust the udev-provided
WWID the next time around (we will after resetting pp->wwid). 

2. attempt the WWID double-check even in PATH_PENDING state: that might be
worth trying. You'll know better than me, but it might be possible to run a
VPD INQUIRY on a LUN if the LUN is not ready for I/O yet; after all the LUN
itself doesn't need to handle the INQUIRY. This won't work if the storage
server is completely offline or the fabric is broken, of course. But we're
already treating a corner case, we shouldn't be over-zealous.

A 3rd option would be to introduce another path flag that would avoid adding
the path to a map until the path is fully up and the WWID can be
double-checked safely. But IMO that's too much complexity.

Personally my favourite is now 2), possibly with extending the wait time for
the checker a bit more, as noted in the previous review.

I'd like to see Ben's opinion on this, too.

-- 
Martin Wilck <mwilck@suse.com>
