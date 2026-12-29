Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798562026;
	b=VhOOCoADxBrNmMO0V/GdvI1F95q7Ro95MOo+IpDfhptJugxW/vfhG8fLp3bAUIksKANj
	 a99aoVz2imdcecJ9Qc+DMEvh+TvujSN1zpND/w1czTxdbRdEk/+3BYbvTHecQp+wnhHFs
	 5f8BLW/GAYcPt3PKWL2odf3iV8mGaDDfzpmQsoT+wYFWfUh/RyXDfKeiqsp6A/1OTLhS1
	 gpjCfPZowVtDIY7PWNE+KbQPMdSWXB5nf2lo6scX6FXcvnAkK4gbq/HJXxxsHDb8LS4ql
	 QL6HgTzViKLGg6mXF61OvDLyH0Lwp5EllYdpDSkOIIv1zI3xE243jH35lTGfRCVppqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798562026;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qDjx+bDT6hnD5gFGg/2rREazXE4QwazBUSSnDC0JdpA=;
	b=fVAMTTuhQ+VI72TeRK+AY0PeyplGD5GfuXrXkDTD97v5+50MgmiwFhN/UzKLNqGCvWY1
	 Mzs1078IEBdLBFvCLFTqpdsUh3V5TO3FXE9BzXUce/qZFtmjmihapxlM3o4TUT+yJFnan
	 txM2l9HDoSg09YCpIOZeWAJ6EzE/oZdlpOzaUkj83CavNF2faIVANH/CvCSmu1fw+IFLK
	 /stRtKVhA0iIsPF4zA/66qnRX1w6d6eHtn7rHSTKl3vBlQSISooY905w+6gYxnrBbQgDG
	 DHImAcWQgSOYVxHbC/GxuhcIuB29DvLgZQlwnLFEDizL4TkKVTut1yybTrchetV28PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DjHvLdr6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4297606A335
	for <dm-devel@lists.linux.dev>; Tue, 29 Dec 2026 16:33:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DjHvLdr6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5807E1F000D9;
	Tue, 29 Dec 2026 16:33:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798562026;
	bh=qDjx+bDT6hnD5gFGg/2rREazXE4QwazBUSSnDC0JdpA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DjHvLdr602wNTrqia7DeuIRYLTn8O6rzXmOg31dloDL32TX7mNEcvDxIeSK1JvyX6
	 fGu2QalJF3wImi4Mm35/vIg1RNIs8xAn5B3GjTN+kjVadYfkCHwzWmr1JYqUErrFs1
	 o7uMEtPAOFPRg9NS7xT/7I8fcTHAsfKKNemM68sZV7dLcbl04nQtHIV57ew0aX+dML
	 nUcJxc9LnLjtT1//ibfHyFUBNV0cBoNRHryPfii+LAW3ChlwZMC+Z+tJe/J01pgH3e
	 t4wgewyVWa24iY1lGzcwXti3WbJ3PGLl6FviuqC/c4selEI4ZIMksxaz2joaKOORhW
	 Er2ZPkzqQ7FHA==
Message-ID: <sashiko-outbox-291798@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dm-io: do not submit an uninitialized bio in
 do_region()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Antipov" <dmantipov@yandex.ru>, "Alasdair Kergon" <agk@redhat.com>, "Mike
 Snitzer" <snitzer@kernel.org>, "Mikulas Patocka" <mpatocka@redhat.com>, "Benjamin
 Marzinski" <bmarzins@redhat.com>
Cc: "Taiqi Ding" <yinshibai114@gmail.com>, dm-devel@lists.linux.dev
In-Reply-To: <20261229162055.1142703-1-dmantipov@yandex.ru>
References: <20261229162055.1142703-1-dmantipov@yandex.ru>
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
Date: Tue, 29 Dec 2026 16:33:45 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Critical] dm-io: zero-sized REQ_PREFLUSH bios silently dropped in
  do_region()
- [Critical] dm-io: infinite loop on discard and write-zeroes in
  do_region()
- [Low] dm-io: missing Fixes trailer for commit 06a0b333e584
--

commit ef0e9af7499554dfb7b993d6871159034f87754a
Author: Dmitry Antipov <dmantipov@yandex.ru>

> dm-io: do not submit an uninitialized bio in do_region()
>
> Testing around [1] with AI-suggested patch [2], I've noticed the followin=
g:
>
> BUG: KMSAN: uninit-value in blk_mq_submit_bio+0x31a2/0x3550
>  blk_mq_submit_bio+0x31a2/0x3550
>  __submit_bio+0x6e/0x7e0
>  submit_bio_noacct_nocheck+0x2f9/0x10d0
>  submit_bio_noacct+0xef3/0x1370
>  submit_bio+0x492/0x4c0
>  async_io+0xed7/0x17c0
>  dm_io+0x5b9/0x910
>  dm_bufio_write_dirty_buffers+0xf83/0x1250
>  dm_bm_flush+0x6d/0xc0
>  dm_tm_pre_commit+0xd3/0x160
>  __create_persistent_data_structures+0x870/0x1340
>  dm_clone_metadata_open+0x2d2/0x1070
>  clone_ctr+0xca5/0x1990
>  dm_table_add_target+0xa45/0x1510
>  table_load+0x49e/0x1390
>  dm_ctl_ioctl+0xe64/0x1450
>  __se_sys_ioctl+0x1ae/0x370
>  __x64_sys_ioctl+0x92/0xf0
>  x64_sys_call+0x302f/0x3350
>  do_syscall_64+0x12b/0x370
>  entry_SYSCALL_64_after_hwframe+0x77/0x7f
>
> This report is triggered by the following scenario:
>
> 1) dispatch_io() calls do_region() due to RQ_PREFLUSH with
>    where[i].count is 0.
> 2) do_region() extracts an op, which is REQ_OP_WRITE, and makes
>    an attempt to create suitable bio using bio_alloc_bioset().
> 3) since 'remaining' is 0, bio_max_segs(...) returns 1, and
>    resulting bio has 1 I/O vector.
> 4) again, since 'remaining' is 0, this vector is never filled
>    by bio_add_page() and passed uninitialized to submit_bio().
>
> Fix this issue by adjusting the bio submission loop in do_region()
> so it's never ever entered if there is no data to submit, except
> the REQ_OP_DISCARD and REQ_OP_WRITE_ZEROES cases.
>
> [1] https://syzkaller.appspot.com/bug?extid=3D3de65d76e09d6917dd63
> [2] https://lore.kernel.org/all/179825348110.35552.18442404284937488341@g=
mail.com
>
> Signed-off-by: Dmitry Antipov <dmantipov@yandex.ru>

[Severity: Low]
This fixes the uninitialized bio_vec allocation introduced when remaining
is zero.  Should this include:

  Fixes: 06a0b333e584 ("dm io: bump num_bvecs to handle offset memory")

> diff --git a/drivers/md/dm-io.c b/drivers/md/dm-io.c
> index 777b917be4002..ee7223abe4ee0 100644
> --- a/drivers/md/dm-io.c
> +++ b/drivers/md/dm-io.c
> @@ -318,7 +318,8 @@ static void do_region(const blk_opf_t opf, unsigned i=
nt region,
>  	 * where->count may be zero if op holds a flush and we need to
>  	 * send a zero-sized flush.
>  	 */
> -	do {
> +	while ((op =3D=3D REQ_OP_DISCARD ||
> +		op =3D=3D REQ_OP_WRITE_ZEROES) || remaining) {
>  		/*
>  		 * Allocate a suitably sized-bio.
>  		 */

[Severity: Critical]
Does this silently drop zero-sized REQ_PREFLUSH bios?

Callers such as dm_bufio_issue_flush() issue REQ_OP_WRITE | REQ_PREFLUSH
with where->count =3D=3D 0 and dp->orig_bio =3D=3D NULL.  Since op is REQ_O=
P_WRITE
and remaining is 0, the while loop is never entered and dispatch_io() then
completes the request with success without flushing the underlying device,
risking data or metadata corruption on crash or power loss.

Keeping the do { ... } while (remaining) loop and setting num_bvecs =3D 0
when remaining =3D=3D 0 would fix the uninitialized bio_vec without dropping
empty flushes.

[Severity: Critical]
Can this loop forever on REQ_OP_DISCARD and REQ_OP_WRITE_ZEROES?

op is constant inside do_region(), so the loop condition stays true even
after remaining reaches 0.  Any supported discard or write-zeroes request
without dp->orig_bio, such as from dm_bufio_issue_discard() or
dm_kcopyd_copy(), will keep allocating and submitting zero-sized bios
indefinitely, exhausting io->client->bios and hanging the caller.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229162055.1142=
703-1-dmantipov@yandex.ru?part=3D1
