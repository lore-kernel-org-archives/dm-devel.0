Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798750853;
	b=O8AHMPQcEwltfvyHEv+CGukxO8aXaoVhw6CCj4XhImQObhvpMqq6L8opVnHvcwSJOs7J
	 sTHfpJ3s8gKBDrzSglewFOKYHK4q7Eply1+PeuLH6Tucw+3rsDwD7o1RfejH8V06s5W/p
	 lt6frXzlcszokk7iDwYJdqcsvEshvkbysTIuAcOyDjo4sDbTBDy4+dd+ICPWRCItEBqR3
	 6HGK02rh8JqIPMTzaEjoyg2WGHKhe5M7na7fsP1kY/g3olGRsXYZWqkWkmdo2bg2yKhwr
	 /d+91xVyoEehPOF6X2Cdt/vW4TuxOQ0pTEb+mqT/brXjNr2UsNDixfk3o/5HJSRQulQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750853;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EcfvHh66doNU4WXDXsRfIXughIZOdVUsY8HhCCcByhw=;
	b=Cqb74sAvuoIil+WjGrvxuPt+asIZoMpTjvkC+xDdBvnoBsN5+QaSgHenvO1Fi2MCU41N
	 05nxCUIpW251pKCQ3NLuxwE3JbntBuUtCE6MbSz7qqMTE8Jp1gulxwX3iNafY2KHwHGVR
	 g61SEX4V8PFXFuaOUZa/BYYnD0ke0Yljtyyv8JxjHmtzrxnvtgEqCF3PpFG6SrDUvxfMF
	 elRTr4H1I2mW1cPkB3+kguqzib7o1ldiKlCIiSm+4FTEpw3bG52gnjVHHTIPiR5KbCzwJ
	 dnC+kNOtSQ1LnNdrgzOOEZpJ8EQEXo3di4tKHpbN0ylZm040m3Oxj3FDNuzK+TLErAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j4B3DzD4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C936D606A31F
	for <dm-devel@lists.linux.dev>; Thu, 31 Dec 2026 21:00:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j4B3DzD4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CABA1F000CA;
	Thu, 31 Dec 2026 21:00:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798750853;
	bh=EcfvHh66doNU4WXDXsRfIXughIZOdVUsY8HhCCcByhw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j4B3DzD4Moxkmw00dH4q2/IxOs2/6biu7xn38xMKLVXrP413j4lT7LKTW3faKxT13
	 LVmTtnThQcHAG4Uqin9Z6xIxr9X01D7nHpb+HbbLSkvR9B74tMa9lQ8hBEdt9dnBHy
	 SWw6MZGJMnJxpsCmvXlkx9Fl+CSKA3Ifo2NxwIQi+JGoNCmExGe7HLQRgq8UQa4sju
	 3o9kIp6Yc/byt+SO7Aaf7HpBXOaN/ERZc/xPTqjVSz0ibZn6OhWrHJYG6gf7ePLUlN
	 6+6OfT8Sybqef7pGRpehwsRvLYjiXYtky6Nzs/fAekt/7CMfzEAnUIU+GuAHIjV7Fy
	 cLmZMHH9QyH6Q==
Message-ID: <sashiko-outbox-294268@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dm integrity: drain bitmap work before teardown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuansheng Yang" <0xbeac@gmail.com>, "Alasdair Kergon" <agk@redhat.com>, "Mike
 Snitzer" <snitzer@kernel.org>, "Mikulas Patocka" <mpatocka@redhat.com>, "Benjamin
 Marzinski" <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev
In-Reply-To: <20261231203139.3228789-1-0xbeac@gmail.com>
References: <20261231203139.3228789-1-0xbeac@gmail.com>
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
Date: Thu, 31 Dec 2026 21:00:51 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dm integrity: drain writer_wq after offload_wq and wait_wq in
  postsuspend
- [Medium] dm integrity: dm_integrity_dtr() destroys consumer workqueues
  before producers
--

commit 82221d91b3d3aaa9b6aa32c624e918e4357f592b
Author: Yuansheng Yang <0xbeac@gmail.com>

dm integrity: drain bitmap work before teardown

This commit drains writer_wq, offload_wq, and wait_wq before cancelling
bitmap_flush_work in dm_integrity_postsuspend() for mode B, and reorders
workqueue destruction in dm_integrity_dtr() to destroy writer_wq first.

> diff --git a/drivers/md/dm-integrity.c b/drivers/md/dm-integrity.c
> index b83bddea03661..f1d5d38e8ed63 100644
> --- a/drivers/md/dm-integrity.c
> +++ b/drivers/md/dm-integrity.c
> @@ -3827,8 +3827,12 @@ static void dm_integrity_postsuspend(struct dm_tar=
get *ti)
>  	if (ic->recalc_wq)
>  		drain_workqueue(ic->recalc_wq);
> =20
> -	if (ic->mode =3D=3D 'B')
> +	if (ic->mode =3D=3D 'B') {
> +		drain_workqueue(ic->writer_wq);
> +		drain_workqueue(ic->offload_wq);
> +		drain_workqueue(ic->wait_wq);
>  		cancel_delayed_work_sync(&ic->bitmap_flush_work);
> +	}
> =20
>  	queue_work(ic->commit_wq, &ic->commit_work);
>  	drain_workqueue(ic->commit_wq);

[Severity: Medium]
Should ic->writer_wq be drained after ic->offload_wq and ic->wait_wq
here?

In mode B, integrity_bio_wait() runs on ic->wait_wq and ic->offload_wq
and calls dm_integrity_map_continue(), which unlocks bbs->bio_queue_lock
before calling queue_work(ic->writer_wq, &bbs->work).  If the bio is
popped and completed first, suspend can enter dm_integrity_postsuspend():

CPU0 (offload_wq/wait_wq)         CPU1 (suspend)
dm_integrity_map_continue()
  spin_lock(&bbs->bio_queue_lock)
  bio_list_add(&bbs->bio_queue, bio)
  spin_unlock(&bbs->bio_queue_lock)
  ... (bio completed elsewhere)
                                  dm_integrity_postsuspend()
                                    drain_workqueue(ic->writer_wq)
  queue_work(ic->writer_wq, ...)  <-- WARN_ONCE on draining wq

Because this is a cross-workqueue queue, __queue_work() triggers
WARN_ONCE and drops the work item while ic->writer_wq is draining, or
leaves bitmap_block_work() pending if drain_workqueue(ic->writer_wq)
already returned.

Draining ic->wait_wq and ic->offload_wq before ic->writer_wq (and moving
queue_work() under bbs->bio_queue_lock) avoids this.

> @@ -5553,18 +5557,18 @@ static void dm_integrity_dtr(struct dm_target *ti)
>  	BUG_ON(!RB_EMPTY_ROOT(&ic->in_progress));
>  	BUG_ON(!list_empty(&ic->wait_list));
> =20
> +	if (ic->writer_wq)
> +		destroy_workqueue(ic->writer_wq);
>  	if (ic->mode =3D=3D 'B' && ic->bitmap_flush_work.work.func)
>  		cancel_delayed_work_sync(&ic->bitmap_flush_work);
> -	if (ic->metadata_wq)
> -		destroy_workqueue(ic->metadata_wq);
> -	if (ic->wait_wq)
> -		destroy_workqueue(ic->wait_wq);
>  	if (ic->offload_wq)
>  		destroy_workqueue(ic->offload_wq);
> +	if (ic->wait_wq)
> +		destroy_workqueue(ic->wait_wq);
> +	if (ic->metadata_wq)
> +		destroy_workqueue(ic->metadata_wq);
>  	if (ic->commit_wq)
>  		destroy_workqueue(ic->commit_wq);
> -	if (ic->writer_wq)
> -		destroy_workqueue(ic->writer_wq);
>  	if (ic->recalc_wq)
>  		destroy_workqueue(ic->recalc_wq);
>  	kvfree(ic->bbs);

[Severity: Medium]
Does destroying ic->writer_wq first and reordering the remaining
workqueues tear down consumers before their producers?

In mode J, integrity_commit() on ic->commit_wq queues onto
ic->writer_wq, the opposite direction from mode B.  Destroying
ic->writer_wq before ic->commit_wq can therefore cause a use-after-free
on ic->writer_wq if commit work is still active.

Other producer-to-consumer edges are also inverted here.  In both modes,
dm_integrity_map_continue() on ic->offload_wq and ic->wait_wq queues
onto ic->writer_wq, and integrity_metadata() -> dec_in_flight() on
ic->metadata_wq queues onto ic->offload_wq.

In mode B, integrity_recalc() on ic->recalc_wq also queues
ic->bitmap_flush_work onto ic->commit_wq, yet ic->recalc_wq is destroyed
after both cancel_delayed_work_sync(&ic->bitmap_flush_work) and
ic->commit_wq.

Destroying upstream producers first (recalc_wq, metadata_wq, wait_wq,
offload_wq) and then ordering writer_wq and commit_wq by ic->mode
(writer_wq, cancel_delayed_work_sync(), commit_wq for mode B; commit_wq
then writer_wq for mode J) would keep teardown ordered in both modes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231203139.3228=
789-1-0xbeac@gmail.com?part=3D1
