Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798750656;
	b=G2SbVzaukq17AMzELdZQRpWKbHzf0cXOTREKVH7Wja/Y7U9PEydmWINWrVdrx3kW21R0
	 H0f8oOIVKDatsGhntgC52wu30ATH0+E20hAV+O9zso8SMlOlZ610iYN03vEXJozA4riXD
	 6uXihuNumW8aN0DRcOahBAvZKtEfIz35pSlrrtkx+IjxFqNkiGvzw+OCsPFkD5UO9jt50
	 gT5waveGjrnKVYh6TIYhvflWHN27M07K3c867pIbHhK1VCGw4KENWnCp65RjLLsyTqVh9
	 12uf0maxjekBucwLs6GnuxEL5DLNLdubAfVHqOIJSSKLVUWouYBSvci0uOWB1ufQKfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750656;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8nSFuY5ZGP75VKfcG8XDx+ntd9iK2M9zpARIvMp+C50=;
	b=GAUTfShoTIvD+IpZsyXLEaUW3zpVnRTZ+ZS/47t3T/FgWBILaWzz7TFq4w4UAylxP6dp
	 oynQq4Iu1p6Wl0wpf1D/3of91OpN8qlwLuJUs2GkBwSsc2jcWGaP67LNFawYGKgJoYAjM
	 8ZiXRu2rzBS13TY5v1vIjmn3C8iMY8XZkx0gVMAOuLGRU9DBzHBcwiz4J5Rv/UG2SaXGV
	 QWw63Zcaxzzri4ehVMq9LWbeciMhjhsSdSeJweFwIxxsfuhgQaKCakB9fFxIqrOTUemVt
	 +xp+DfsXsuB2Wmly/kJ/Q0C1GtvGODvbufSbjU8hXKAn9CuiXg+dWjALrEh6+fTh9dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NFOR7/Ln";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD4D3606A31F
	for <dm-devel@lists.linux.dev>; Thu, 31 Dec 2026 20:57:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NFOR7/Ln
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29F4F1F000C4;
	Thu, 31 Dec 2026 20:57:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798750656;
	bh=8nSFuY5ZGP75VKfcG8XDx+ntd9iK2M9zpARIvMp+C50=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NFOR7/Ln0QeEWdneiX7Xg9EGSucIu6SfIfwtClz3C9fIUYewgb9Izfsj0RrCs8grd
	 oRO4f1zGaHcrd64uEewoqOr+UI4y1cfFpvgTMpYse0iiHhKkpod/l6yBbj/AhpwKHp
	 VL6U3czXrHumzqQ+RUs/J6XR9pD77+yobVbZAg+ysIWzNP+y2EcoljRAMbaCO9qREn
	 FI+ZJD4Qu/sQDEPvyiSQnM5XZpkMR/lwpXyZB6UPbhUgwEudUtuu04b8ysbaI5lkl3
	 wUZqsqNj2NFz01zWDLWE7d7sP288QkKwyWJ/UiY25Ga+DGI2dnvMPRefijACEFWalF
	 gEpzRMeZhEVeQ==
Message-ID: <sashiko-outbox-294264@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dm log userspace: cancel flush work unconditionally on
 dtr
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuansheng Yang" <0xbeac@gmail.com>, "Alasdair Kergon" <agk@redhat.com>, "Mike
 Snitzer" <snitzer@kernel.org>, "Mikulas Patocka" <mpatocka@redhat.com>, "Benjamin
 Marzinski" <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev
In-Reply-To: <20261231203133.3228639-1-0xbeac@gmail.com>
References: <20261231203133.3228639-1-0xbeac@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 20:57:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dm log userspace: userspace_dtr() drops pending delayed
  clear-region flushes
--

commit f47a72523dce3990998c022352419bd768b1cbf7
Author: Yuansheng Yang <0xbeac@gmail.com>

dm log userspace: cancel flush work unconditionally on dtr

This commit changes userspace_dtr() to call cancel_delayed_work_sync()
unconditionally on flush_log_work and changes userspace_postsuspend() to
call flush_delayed_work() unconditionally, removing the sched_flush
checks in both functions.

> diff --git a/drivers/md/dm-log-userspace-base.c b/drivers/md/dm-log-users=
pace-base.c
> index 48daa41728d64..886ae5d69e644 100644
> --- a/drivers/md/dm-log-userspace-base.c
> +++ b/drivers/md/dm-log-userspace-base.c
> @@ -335,10 +335,7 @@ static void userspace_dtr(struct dm_dirty_log *log)
>  	struct log_c *lc =3D log->context;
> =20
>  	if (lc->integrated_flush) {
> -		/* flush workqueue */
> -		if (atomic_read(&lc->sched_flush))
> -			flush_delayed_work(&lc->flush_log_work);
> -
> +		cancel_delayed_work_sync(&lc->flush_log_work);
>  		destroy_workqueue(lc->dmlog_wq);
>  	}

[Severity: Medium]
Does switching from flush_delayed_work() to cancel_delayed_work_sync()
here drop pending clear-region flushes queued after postsuspend?

During suspend, mirror_presuspend() flushes ms->kmirrord_wq before
dm_wait_for_completion() drains in-flight writes.  As those writes
complete, mirror_end_io() calls dm_rh_dec() and re-queues do_mirror() on
ms->kmirrord_wq.

mirror_postsuspend() calls userspace_postsuspend() without flushing
ms->kmirrord_wq, so do_mirror() can run afterward or when mirror_dtr()
flushes ms->kmirrord_wq right before free_context() -> userspace_dtr(),
calling userspace_flush() and arming lc->flush_log_work.

With cancel_delayed_work_sync(), that pending DM_ULOG_FLUSH is discarded
before DM_ULOG_DTR, leaving clean mirror regions marked dirty in the
userspace log and forcing unnecessary resync on the next activation.

Calling flush_delayed_work(&lc->flush_log_work) unconditionally here
would still prevent the armed-timer use-after-free without dropping
pending flushes, since mirror_dtr() has already destroyed
ms->kmirrord_wq and do_flush() does not requeue itself.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231203133.3228=
639-1-0xbeac@gmail.com?part=3D1
