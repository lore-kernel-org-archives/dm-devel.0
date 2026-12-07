Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654496;
	b=VSltr3ZWpLrCGxxWMeilDTK2Iip5x+93+z1AmR4/6+9/owjbT8x3SKuEaYOFsSQJekKP
	 Vn2KvFbCzmwg2nl6jEqq2zUzZao0VlLJmppWdywpNJii558ayJa6sw1by/ArJGBlf40Eu
	 fT/B4phRgCQ4Nlo7q4dkhJuVwUgmLewX8YEqff88fZOuTK540acFTaFBMf7i0UlzPo4qK
	 xaLN3cY/k2ZsugWAMYCLjCFQBYNdO/S4HQwIsPJd5+Yft7Cv2UADHXPtndvl+tRidJTXj
	 e6Ugr9/9ilczZQIVS51yJK/4E0hq4ehNZwI7p/bKIPNa2kcsh2KWWbwzX6OH0n8fXpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654496;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=/OYLeTWDfzme8jgo8zdsUd0Jucl45UOMik5Pl8UH56Q=;
	b=JXYMDSBd9yohunJoqpsSCkKWU2iyIqHKcyM20a8FKJEh0jNuBULqoL6NMbl4MlASJaVi
	 AndhSvKedgUECmQUVW6ii0OcOwpMiCPeHL5ItYkydiIS3NLaMCL1thEbh1NkGmp1WBjUb
	 HfazrUrdh7q1d027YVg3DZggicVrEOdoOE7bHh07GUj64sSXJnbgDOz/k/adDKNmyGeFb
	 uZVP0em8oNvBHPnOgPfDffccJZfe8BQG7cESKdlL96qVeoUGMxe7tdsAlFkI2dVZ9jnqI
	 eZG06KjuQnzJ2jVU98kI9JggqTg02nXfNmdnfSkNBBQ0qVw0u5e8n//sd3t3+t6YpHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j5iq0SU7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 755E5606A31D
	for <dm-devel@lists.linux.dev>; Mon,  7 Dec 2026 14:41:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j5iq0SU7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D9EF1F00A11;
	Mon,  7 Dec 2026 14:41:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654496;
	bh=/OYLeTWDfzme8jgo8zdsUd0Jucl45UOMik5Pl8UH56Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j5iq0SU729VjGzozRTkrDDKMpA3tcduHtMCRDblVdCyAfwMQkfsr82jioCR7NS5Dm
	 oUyq47XAHDmOjaTCtCJG0lVGmZsb6AHXeGFn3WcNPTbHTUJ8rZSU1/C4BykD+IMEp0
	 M4V2Wal8G9AuqIx/RbW3cQnEIkJhs7C43/7zLi6IVuzvliNTuCdTLwTjZSXhHPjyY3
	 pgPzrELn/0zABbaDO78bk3kWGyKzLYeoxgZtKkkqKAViodDObK+7uezteNPW7lhwiE
	 pQlQWevtDsRX6BkjSupmgLvKsfbDl4tMUt4GoegjHKXrPeZj8aUroT1T4jIyIzXJ15
	 3TP0Oc1tfbaPw==
Message-ID: <sashiko-outbox-254266@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dm thin: Add a presuspend_undo hook for noflush suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alex Guo" <alexguo1023@gmail.com>, "Alasdair Kergon" <agk@redhat.com>, "Mike
 Snitzer" <snitzer@kernel.org>, "Mikulas Patocka" <mpatocka@redhat.com>, "Benjamin
 Marzinski" <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev
In-Reply-To: <179665294268.1166597.16688573948862661343@gmail.com>
References: <179665294268.1166597.16688573948862661343@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 14:41:35 +0000
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] dm thin: thin_presuspend_undo() runs after dm_queue_flush(),
  causing -EIO
- [Medium] dm thin: thin_presuspend_undo() blocks on pool->wq on flush
  suspend abort
--

commit fecef3a96d4f22f4891a6f7afc8d5fb96a7d8c2d
Author: Alex Guo <alexguo1023@gmail.com>

dm thin: Add a presuspend_undo hook for noflush suspend

This commit adds a presuspend_undo hook to the dm-thin target that runs
do_noflush_stop() via noflush_work() to clear tc->requeue_mode when a
suspend is aborted.

> diff --git a/drivers/md/dm-thin.c b/drivers/md/dm-thin.c
> index e695fc356c4dc..56006cea7e78e 100644
> --- a/drivers/md/dm-thin.c
> +++ b/drivers/md/dm-thin.c
> @@ -4388,6 +4388,17 @@ static void thin_presuspend(struct dm_target *ti)
>  		noflush_work(tc, do_noflush_start);
>  }
> =20
> +static void thin_presuspend_undo(struct dm_target *ti)
> +{
> +	struct thin_c *tc =3D ti->private;
> +
> +	/*
> +	 * DMF_NOFLUSH_SUSPENDING is already cleared when this is called,
> +	 * so don't test dm_noflush_suspending() here.
> +	 */
> +	noflush_work(tc, do_noflush_stop);
> +}

[Severity: High]
Can live I/O still fail with -EIO during the window between dm_queue_flush()
and do_noflush_stop()?

When dm_wait_for_completion() is interrupted by a signal, __dm_suspend()
calls dm_queue_flush() before dm_table_presuspend_undo_targets().
dm_queue_flush() clears DMF_NOFLUSH_SUSPENDING and DMF_BLOCK_IO_FOR_SUSPEND
and kicks dm_wq_work() while tc->requeue_mode is still true:

CPU0 (__dm_suspend)               kworker (dm_wq_work)
dm_wait_for_completion()
  -> -ERESTARTSYS
dm_queue_flush(md)
  clear DMF_NOFLUSH_SUSPENDING
  clear DMF_BLOCK_IO_FOR_SUSPEND
  queue_work(md->wq, &md->work)
                                  dm_wq_work()
                                    ... -> thin_bio_map()
                                      tc->requeue_mode =3D=3D true
                                      bi_status =3D BLK_STS_DM_REQUEUE
                                      dm_handle_requeue()
                                        __noflush_suspending() =3D=3D false
                                        io->status =3D BLK_STS_IOERR  <-- -=
EIO
unlock_fs(md)
dm_table_presuspend_undo_targets()
  thin_presuspend_undo()
    noflush_work(..., do_noflush_stop)

Any deferred bio replayed by dm_wq_work() or newly submitted bio that reach=
es
thin_bio_map() before do_noflush_stop() runs on tc->pool->wq completes with
BLK_STS_DM_REQUEUE, which dm_handle_requeue() converts into BLK_STS_IOERR
because DMF_NOFLUSH_SUSPENDING is already cleared.

Running do_noflush_stop() after I/O is unblocked also introduces a data race
on the tc->requeue_mode bitfield between do_noflush_stop() and
thin_bio_map().  Calling dm_table_presuspend_undo_targets() before
dm_queue_flush() in __dm_suspend(), matching __dm_resume(), would avoid both
problems.

[Severity: Medium]
Should thin_presuspend_undo() avoid queuing work on tc->pool->wq when a
normal flush suspend is aborted?

On a flush suspend, thin_presuspend() never sets tc->requeue_mode, yet a
lock_fs() failure or signal in dm_wait_for_completion() still invokes
thin_presuspend_undo().  Unconditionally calling noflush_work() then sleeps
uninterruptibly in pool_work_wait() on the pool-wide ordered workqueue
tc->pool->wq while holding md->suspend_lock.

If an administrator interrupts a flush suspend because tc->pool->wq is
stalled on hung storage, the aborting process hangs in D-state instead of
returning -ERESTARTSYS.  Testing dm_noflush_suspending(ti) (once undo runs
before dm_queue_flush()) or skipping noflush_work() when tc->requeue_mode is
false would prevent this wait.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179665294268.116659=
7.16688573948862661343@gmail.com?part=3D1
