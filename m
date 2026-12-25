Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798222024;
	b=kUZ/UT1ONa2VEPTo2QDtCaPsIQWq5XxTPy3YYVMImkIa+J+qa/LoheVfsBqtlBydSMJU
	 xqYgQC97OpLSTmu6tHsRam1TOoGsIgY9UpwtKw+tJRI69y2wJLLHX4dzHzzpBYQd9n66Y
	 qxiBwweD2v4+qqXIkPTlNt6/oKhfnRuFPs6cf8Gulirz3bOQI8jIdKCNHG41wTWr9VOSC
	 Psrii7lQxT23plZN6g3uPQTPUka2I7rsY9sxGC6el0GkRcjrY/2vC9YpwLakM7IUE0zyr
	 f+tq2UMQRmtAO/luItLmco9Qg2XkAhJ2sn+JxGt9QC1oSsGxslSyhyxywauumjFExiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798222024;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wOJprjHR/8hQwhM2S1JZGou3pQ/kw7bquaH5vMD3ynM=;
	b=42Ki3cKO5u2QC9y92RCeriVOEeSxzKxuyAQiYrG19kSqpEHpAfVmLTyb8d9hnVjQ0sOT
	 SnOdopS6JMI4oi92GiN2h1pSdCow18e5pv8cwUkyaDzv63Uey0MHv6E34p75ZAQuygStr
	 7Wn2YhxFxX0vn73TggXaYvDFZdNFW+JRZJd7T+i5or31t/oP8tVCuPCX8LmI9K/7l2HgB
	 7Hhr0MfR0Fz4IXhXhXm9eHGWrukRM+Mf7YJ+pnRr+CpsarMlCrnmH6ZQG5RTUDp2TZ+Th
	 u5KlKMULjZrzCKVibdKtmRhScDz9JWlEVKQjyALxHx5JBF9Go2L/cizZ/YObNwsbvXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wqmvs6bu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 676E0606A31A
	for <dm-devel@lists.linux.dev>; Fri, 25 Dec 2026 18:07:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wqmvs6bu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 784C11F000D9;
	Fri, 25 Dec 2026 18:07:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798222024;
	bh=wOJprjHR/8hQwhM2S1JZGou3pQ/kw7bquaH5vMD3ynM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Wqmvs6buUbZQVSXlhyqABvK6NTJlAjl1qUeq7Eg8QoOvrRP3gtBKD+HD51vuDQvW3
	 K0ZbI/wW5uyOAZqunalqj378YQNub1XCZ4bTZ/PYJpOzM4/1RiPCVQAtrDrf9VU/hn
	 GKQ5OZYhnsHHWKV5MwfuEL/Xf2KapVUng3i50xPQuWWiqB4YD0NDfmQVDcoVLCOIiO
	 /31n9+IMpNLNUmHH59tsqh+mMjSS3mdOp+ZznJnhHuN3YLtB6HDMq+kiwNmKUph0NA
	 0FCIJgVu1QWBl2Z9bQw9zmId9TRyoiFhhbHlcXNXF06vfS7S6J5hU4En+t+aOWlLTw
	 B+OBDHXf0avVA==
Message-ID: <sashiko-outbox-288390@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 8/9] null_blk: report unwritten blocks with
 SEEK_DATA and SEEK_HOLE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lars Ellenberg" <lars.ellenberg@linbit.com>, "Jens Axboe" <axboe@kernel.dk>, "Alasdair
 Kergon" <agk@redhat.com>, "Mike Snitzer" <snitzer@kernel.org>, "Mikulas
 Patocka" <mpatocka@redhat.com>, "Benjamin Marzinski" <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev, "Stefan Hajnoczi" <stefanha@redhat.com>, "Eric
 Blake" <eblake@redhat.com>, "Christoph Hellwig" <hch@lst.de>, "Ming Lei" <tom.leiming@gmail.com>, "Ville
 Baillie" <ville@vmb-tech.com>
In-Reply-To: <2dd87f69b375bd2027c6cf345e94a38ea97ce843.1798220518.git.lars.ellenberg@linbit.com>
References: <cover.1798220518.git.lars.ellenberg@linbit.com>
 <2dd87f69b375bd2027c6cf345e94a38ea97ce843.1798220518.git.lars.ellenberg@linbit.com>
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
Date: Fri, 25 Dec 2026 18:07:03 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] null_blk: unaligned badblocks handling in
  null_seek_hole_data() and null_seek_step()
- [Medium] null_blk: dev->blocksize =3D=3D 0 causes infinite loop and
  WARN_ON in null_seek_hole_data()
- [Medium] null_blk: UAF in null_seek_hole_data() racing with unlocked
  null_init() err_dev unwind
- [Medium] null_blk: global mutex held across full scan in
  null_seek_hole_data()
- [Medium] null_blk: per-unit XArray walks and 1024-step irq-off lock in
  null_seek_step()
- [Low] null_blk: 32-bit unsigned long truncation of page index in
  null_seek_step()
--

commit a0696976820159a73ce493b0565494ef890af7a4
Author: Lars Ellenberg <lars.ellenberg@linbit.com>

null_blk: report unwritten blocks with SEEK_DATA and SEEK_HOLE

This commit implements ->seek_hole_data() for memory-backed, non-zoned
null_blk devices by scanning the data and cache XArrays and badblocks under
the configfs mutex and per-device spinlock.

> diff --git a/drivers/block/null_blk/main.c b/drivers/block/null_blk/main.c
> index d439f29e52101..f16ba5702d0ad 100644
> --- a/drivers/block/null_blk/main.c
> +++ b/drivers/block/null_blk/main.c
> @@ -1814,11 +1814,123 @@ static void null_config_discard(struct nullb *nu=
llb, struct queue_limits *lim)

[ ... ]

> +/* True if @*sector starts the wanted data or hole, else advance @*secto=
r. */
> +static bool null_seek_step(struct nullb *nullb, sector_t *sector,
> +			   sector_t unit, sector_t end, int whence)
> +{
> +	bool cache =3D null_cache_active(nullb);
> +	sector_t first_bad, bad_sectors;
> +	unsigned long idx;
> +
> +	/* As in copy_from_nullb(), the bit of a unit's first sector is its sta=
te. */
> +	if (whence =3D=3D SEEK_DATA) {
> +		idx =3D *sector >> PAGE_SECTORS_SHIFT;
> +		if (!null_next_page(nullb, &idx)) {
> +			*sector =3D end;
> +			return false;
> +		}
> +		if ((sector_t)idx << PAGE_SECTORS_SHIFT > *sector) {
> +			*sector =3D (sector_t)idx << PAGE_SECTORS_SHIFT;
> +			return false;
> +		}

[Severity: Low]
Can assigning (*sector >> PAGE_SECTORS_SHIFT) to unsigned long idx truncate
the page index on 32-bit kernels?

null_validate_conf() bounds device size by BLK_DEV_MAX_SECTORS, which allows
memory-backed devices larger than 16 TiB (2^32 4 KiB pages) on 32-bit
builds.  For SEEK_DATA at or above 16 TiB, idx wraps modulo 2^32, so
null_next_page() returns a low-region page index where
((sector_t)idx << PAGE_SECTORS_SHIFT > *sector) is false.  The scan then
falls back to stepping unit-by-unit under the global lock and aliases
lower-offset pages as false data hits.

[ ... ]

> +static loff_t null_seek_hole_data(struct gendisk *disk, loff_t pos,
> +				  int whence)
> +{
> +	struct nullb *nullb =3D disk->private_data;
> +	sector_t sector, start, end, unit, first_bad, bad_sectors;
> +	bool found =3D false;
> +	loff_t ret;
> +	int i;
> +
> +	/* null_del_dev() runs under lock and marks the disk dead first. */
> +	mutex_lock(&lock);
> +	if (test_bit(GD_DEAD, &disk->state)) {
> +		ret =3D -ENXIO;
> +		goto out;
> +	}

[Severity: Medium]
Can null_seek_hole_data() race with null_init()'s err_dev unwind and
use-after-free nullb and nullb->dev?

null_init() publishes each device with add_disk() while the module is in
MODULE_STATE_COMING, during which try_module_get() in bdev_open() succeeds.
If a later null_create_dev() or configfs_register_subsystem() fails, err_dev
calls null_destroy_dev() without holding lock:

CPU0                                  CPU1
null_init()
  null_create_dev() -> add_disk()
                                      bdev_open()
                                      null_seek_hole_data()
                                        mutex_lock(&lock)
                                        test_bit(GD_DEAD, ...) =3D=3D false
  configfs_register_subsystem() fails
  err_dev:
    null_destroy_dev(nullb)
      null_del_dev() -> kfree(nullb)
      null_free_dev() -> kfree(dev)
                                        spin_lock_irq(&nullb->lock)
                                          <-- use-after-free

Wrapping the err_dev cleanup loop in scoped_guard(mutex, &lock), matching
null_exit(), closes this window.

[Severity: Medium]
Does holding the module-global lock across the entire scan loop serialize
all null_blk seeks and stall unrelated configfs operations?

The same mutex protects configfs attribute show/store, device creation and
removal, and module unload.  A large SEEK_DATA or SEEK_HOLE scan blocks all
of those operations and forces concurrent seek callers to wait
uninterruptibly on mutex_lock(&lock) despite the fatal_signal_pending()
check.  Using per-device synchronization or keeping device state valid until
->free_disk() would avoid global control-plane contention.

> +
> +	unit =3D min_t(unsigned int, nullb->dev->blocksize, PAGE_SIZE) >>
> +		SECTOR_SHIFT;
> +	start =3D round_down(pos >> SECTOR_SHIFT, unit);

[Severity: Medium]
Can unit evaluate to 0 and cause an infinite loop and WARN_ON when
dev->blocksize is 0?

Neither null_init() nor null_validate_conf() rejects blocksize=3D0 (or bs=
=3D0),
and blk_validate_limits() silently defaults a zero logical_block_size to
SECTOR_SIZE without updating dev->blocksize.  When unit is 0,
null_seek_step() passes sectors=3D0 to badblocks_check() (hitting
WARN_ON(bb->shift < 0 || sectors =3D=3D 0)) and makes no forward progress on
*sector +=3D unit, spinning forever under the global lock until killed.
Using bdev_logical_block_size(disk->part0) or rejecting dev->blocksize =3D=
=3D 0
in null_validate_conf() avoids this.

[ ... ]

> +		spin_lock_irq(&nullb->lock);
> +		for (i =3D 0; i < 1024 && !found && sector < end; i++)
> +			found =3D null_seek_step(nullb, &sector, unit, end, whence);
> +		spin_unlock_irq(&nullb->lock);

[Severity: Medium]
Does stepping unit-by-unit inside a 1024-iteration spin_lock_irq() batch
perform redundant XArray walks and cause long IRQ-off stalls?

With the default 512-byte blocksize, SEEK_HOLE calls null_lookup_page() on
every sector, repeating 8 to 16 root-to-leaf xa_load() walks per 4 KiB page
(up to 256 on 64 KiB pages) instead of walking pages with an XA_STATE cursor
and testing bitmap words.  Holding spin_lock_irq(&nullb->lock) across 1024
steps also blocks concurrent I/O in null_handle_data_transfer() and spikes
local IRQ latency on populated devices.

[ ... ]

> +	sector =3D min(sector, end);
> +	if (whence =3D=3D SEEK_DATA && sector > start &&
> +	    null_sector_is_bad(nullb->dev, start, sector - start, &first_bad,
> +			       &bad_sectors))
> +		sector =3D max(first_bad, start);

[Severity: Medium]
Can unaligned badblocks cause null_seek_hole_data() and null_seek_step() to
report unreadable parts of a bad logical block as a hole?

null_handle_badblocks() fails reads across the entire dev->blocksize logical
block containing any bad 512-byte sector, while configfs allows marking
arbitrary 512-byte sectors bad.  With blocksize=3D4096 and sector 3 bad on =
an
unwritten disk, SEEK_DATA from 0 returns 1536 (reporting bytes 0..1535 as a
hole) whereas SEEK_HOLE from 0 returns 4096, violating the
bdev_seek_hole_data() contract never to report more hole than exists.

When dev->blocksize exceeds PAGE_SIZE (allowed up to 64 KiB under THP),
unit is smaller than block_sectors, so SEEK_HOLE in null_seek_step() only
checks unit sectors and reports unreadable sibling pages of a bad logical
block as holes.  Both SEEK_DATA and SEEK_HOLE need to query and align
badblocks at full dev->blocksize >> SECTOR_SHIFT granularity.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798220518.gi=
t.lars.ellenberg@linbit.com?part=3D8
