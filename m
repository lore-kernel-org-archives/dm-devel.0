Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303906;
	b=p+GoYnvmiwIExa8qkmsJ1z9GXYJ3Re9kPJJs06C/XhoBxqmXxJqklnA5pE8e07XVatyr
	 QE6zKx/thq7o9Na+x/Qvd83yIWU3H6S1KNTKKxUE/vypFO2LPbXxIctL6YyHp4zMDkLsf
	 NRpuxhQOfuHtujw4ZZIp245Z/oSiljvHGIYaxUbsJTjvaU8fm5d1s4bt0t4j5NMQBX5VF
	 7rbp4qxUdkht+5XzkTyFIH6B0Ugg09jIkalkMEf7HcYT9c3A7t0/V9Vp5n4AZrpX9s1i1
	 afe4Oj94pHBVeYCXblMzATpZ4qhDzME5RddcY9Sr8pwwL6mmR4JJmkB5Vyfr6p0nbSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303906;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YUfik5EBnACDcL0uqvjESFlu8mBDeP08cHy21tF/dUk=;
	b=h3UZ71Z6bJAMw+B2+Sc5wtOY2Us1kOgoloVTvQ/RpsW3JQkP6NG5+Y8gBLwnD/OpB8EZ
	 4Ep0voYYjdgJzJp4q8RGTI39RyAIfiweA0xHtqnNVc6GuYyNIZF1Sbun6P2hufysZtxD2
	 f/gTT7HgdDRw5JKpF86QuSSYmRpjQHeb1wcy1pRJrIpcTuB2n7Nt1+jOd935z2Vl07YLA
	 OALYBvgucGR/T8f2rbdjNcc4Kldhxwk30iBvjd5W3vQb9/RpRj3KcNK31/LNmqklZtPY2
	 Md356BRnsjmmaH3p519iECBdpkwuV9/s4YhSNelzNoCYoqzj9ara+zbXJcvBrP7xGFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OEqP+Lk3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 327DA606A31D
	for <dm-devel@lists.linux.dev>; Tue, 15 Dec 2026 03:05:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OEqP+Lk3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6615E1F00936;
	Tue, 15 Dec 2026 03:05:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797303905;
	bh=YUfik5EBnACDcL0uqvjESFlu8mBDeP08cHy21tF/dUk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OEqP+Lk3rkagVj/VZbA/6xKUaaAH+fWbC0YLCBMaPI43aey6c++9Q1PeTqYC7aox6
	 cjzjSY/8ycHsuRhWRknsgtgfVF7uZwZvZqHDkHgPA6tHV09LC5PlnjlWu7ir+R3Fgy
	 X9xfvlEZnD1/WSRxWkcJVbVqsssUpBx2oGH9Rgclb7zfL2xGomqnvcnBW0UZDpasYk
	 civdEK2VZXuwyrr1aownB6OKfgm++2FIwrlGDOMKmzQIyW77BGngHd6nvJws426Oip
	 eQNOIhF1t3UtmcDy9rcWTTA8jhA3PK2ObsWYRHdrTJZIglvRmfuJjCR43FyW/fKnhM
	 nXY/kroWdAAjA==
Message-ID: <sashiko-outbox-269882@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] block: warn about and reject a sub-sector discard
 granularity
Reply-To: sashiko-reviews@lists.linux.dev
To: tongzhiwei <tongzhiwei@cmss.chinamobile.com>, "Jens Axboe" <axboe@kernel.dk>, "Alasdair
 Kergon" <agk@redhat.com>, "Mike Snitzer" <snitzer@kernel.org>
Cc: "Mikulas Patocka" <mpatocka@redhat.com>, "Benjamin Marzinski" <bmarzins@redhat.com>, "Christoph
 Hellwig" <hch@infradead.org>, dm-devel@lists.linux.dev
In-Reply-To: <20261215025224.1021-1-tongzhiwei@cmss.chinamobile.com>
References: <20261215025224.1021-1-tongzhiwei@cmss.chinamobile.com>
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
Date: Tue, 15 Dec 2026 03:05:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] block: WARN_ON_ONCE in blk_validate_limits() reachable from
  external inputs
--

commit c43b751bc303de53bc0c1da9228a535dee13ba81
Author: tongzhiwei <tongzhiwei@cmss.chinamobile.com>

block: warn about and reject a sub-sector discard granularity

This commit adds a warning for sub-sector discard_granularity values in
blk_validate_limits() and rejects them with -EINVAL in blk_stack_limits(),
propagating that error out of dm_calculate_queue_limits().

Link: https://lore.kernel.org/r/20261120103040.610-1-tongzhiwei@cmss.chinam=
obile.com

> diff --git a/block/blk-settings.c b/block/blk-settings.c
> index 1f5ee2453269f..20401828e349f 100644
> --- a/block/blk-settings.c
> +++ b/block/blk-settings.c
> @@ -439,6 +439,9 @@ int blk_validate_limits(struct queue_limits *lim)
> =20
>  	lim->max_discard_sectors =3D
>  		min(lim->max_hw_discard_sectors, lim->max_user_discard_sectors);
> +	WARN_ON_ONCE(lim->discard_granularity &&
> +		     lim->discard_granularity < SECTOR_SIZE);

[Severity: High]
Can untrusted userspace trigger this WARN_ON_ONCE() and panic a system with
panic_on_warn=3D1?

ublk_validate_params() only rejects a zero discard_granularity, so an
unprivileged UBLK_F_UNPRIVILEGED_DEV daemon can pass a value in 1..511.
ublk_ctrl_start_dev() copies it into lim.discard_granularity and passes it
to blk_mq_alloc_disk() -> blk_validate_limits().

Loop over FUSE, rnbd-clt, and xen-blkfront also forward externally supplied
discard_granularity values without a SECTOR_SIZE lower bound.

Using pr_warn_once() here (like the logical and physical block size checks
above), or validating discard_granularity in those callers first, would
avoid a userspace-triggerable kernel warning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215025224.1021=
-1-tongzhiwei@cmss.chinamobile.com?part=3D1
