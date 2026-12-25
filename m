Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798222003;
	b=z1tKHZH/gXp1Sz/shmeCofGfoDjJPfJMKijMhS1V/OdHMoaI7nB4ijgO+gQzoRk1SiMK
	 oNo6Qk1cM8lONNVoPo2kdtO3nH2/wMj6q52xvX06kmDvN3cvx/ynN2WleWovme8NKPSJs
	 i12VUVlsm3E1Xa/Knrsxo1QV47MqU6vI2O60KW4UY1bxQlphLV0oZQF7sk+b3p05MNvgn
	 rtBATjpm/tEplH1OY6Z8cT15vITCasC1LKbrnI0fc5F5xI1XahBtaBiQtZKmMDNlSk5qq
	 kvrKjcjbEYxnhWFzHMQ0TVUrT8TAP5o4ZzrLVsOKHC0YS1rYgknZpiS05YTBUddDWOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798222003;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TdV8k4PuMIvLpuWoert/PBc2ZfzGZlJJw/DQbYhh5ZA=;
	b=BKj95TG1l5dbD+duOQV+utBxg6/Zi3PCS6RYh5xbX8fVDsop2XxXVu9QJ1djzTlsYTyr
	 QIt6g6SvlVvYpnF39RhVPvFiA1os0BLrCpFvudiJNiIm4qLkTMzA1biC+FKih6T5Hof4o
	 WO+ny3f32WH0zVU5W9UgAejGFzimlqYgLehLyB1C7yuhX4JwdGGdyVthdzQwgccpGya9Z
	 4nM9s3YppAeIWdnM8uzLYpfpPzfOgSwHe0/khFyFrUPfkr6yTvtE4tScHM96khFo0Tpsa
	 /Namm3SUxxucm1eSscMGPAhzSrxQhKGe08FeMfdrE7T7qPUoEt4G1YB+DNdMlR4oNsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aAV3nkQj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70733606A31A
	for <dm-devel@lists.linux.dev>; Fri, 25 Dec 2026 18:06:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aAV3nkQj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E00C1F000D9;
	Fri, 25 Dec 2026 18:06:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798222003;
	bh=TdV8k4PuMIvLpuWoert/PBc2ZfzGZlJJw/DQbYhh5ZA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aAV3nkQj8iVQwe3b5yUxIHD6PAbh3RZdhZUKFEkFI1lXVlDyjsB2Za+A3p+NjoU29
	 MPRGAzwA0qTWRClm1ghUFY3uXMNhodxe+UAsPEZC9ubNIznPhkXfPMird3A23zv3ei
	 ND8Agrc0zyeakLDGHbiziK6Xnt/F4rJ3TgGjnVkYrMu59hn3XhGWSO2c6WHq08U3sH
	 aJ8TdBCXSMYVRB1jLBdIEjh9EliXltSOB2Dxm/+scL9cpICod0T81OzEExZ1ZFxwvx
	 O5BSDsP4ZCYvF7PzGZVxFrJaaFL2YKLM2oTcEJk1gGcdGi+7kc/hNOVxHsWZbUJ/L+
	 uYAZVpDMRV0TA==
Message-ID: <sashiko-outbox-288389@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 4/9] dm-linear: report holes of the underlying
 device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lars Ellenberg" <lars.ellenberg@linbit.com>, "Jens Axboe" <axboe@kernel.dk>, "Alasdair
 Kergon" <agk@redhat.com>, "Mike Snitzer" <snitzer@kernel.org>, "Mikulas
 Patocka" <mpatocka@redhat.com>, "Benjamin Marzinski" <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev, "Stefan Hajnoczi" <stefanha@redhat.com>, "Eric
 Blake" <eblake@redhat.com>, "Christoph Hellwig" <hch@lst.de>, "Ming Lei" <tom.leiming@gmail.com>, "Ville
 Baillie" <ville@vmb-tech.com>
In-Reply-To: <c5d4a79cd0378ced3ac7d9766a6936f1f3519c61.1798220518.git.lars.ellenberg@linbit.com>
References: <cover.1798220518.git.lars.ellenberg@linbit.com>
 <c5d4a79cd0378ced3ac7d9766a6936f1f3519c61.1798220518.git.lars.ellenberg@linbit.com>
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
Date: Fri, 25 Dec 2026 18:06:42 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] dm-linear: unbounded kernel stack recursion in
  linear_seek_hole_data()
- [Medium] dm-linear: unconditional seek_hole_data breaks -EOPNOTSUPP
  and flushes cache
- [Medium] dm-linear: signed loff_t overflow in linear_seek_hole_data()
  on large start
- [Medium] dm: unbounded partition size in bdev/dm_bdev_seek_hole_data()
  on shrunk disk
- [Medium] dm: dm_blk_seek_hole_data() lacks suspend check, racing with
  __bind()
- [Medium] loop: unlocked vfs_llseek() and unordered lo_offset in
  lo_seek_hole_data()
- [Medium] dm-linear: missing ti->len bound in linear_seek_hole_data()
  causes O(N^2) scan
- [Medium] dm: dm_bdev_seek_hole_data() size clamp races with resize and
  shrunk part0
--

commit 9c2d341bd3b37f79647028f09b6d00bb59fa3b0a
Author: Lars Ellenberg <lars.ellenberg@linbit.com>

dm-linear: report holes of the underlying device

This commit implements ->seek_hole_data() on the dm-linear target by
forwarding queries to dm_bdev_seek_hole_data() on the underlying device
with the target's start offset applied, and bumps the target version to
1.6.0.

> diff --git a/drivers/md/dm-linear.c b/drivers/md/dm-linear.c
> index 38c17846deb0a..3dbd173a40f18 100644
> --- a/drivers/md/dm-linear.c
> +++ b/drivers/md/dm-linear.c
> @@ -150,6 +150,19 @@ static int linear_report_zones(struct dm_target *ti,
>  #define linear_report_zones NULL
>  #endif
> =20
> +static loff_t linear_seek_hole_data(struct dm_target *ti, loff_t offset,
> +				    int whence)
> +{
> +	struct linear_c *lc =3D ti->private;
> +	loff_t start =3D (loff_t)lc->start << SECTOR_SHIFT;
> +	loff_t ret;
> +
> +	ret =3D dm_bdev_seek_hole_data(lc->dev->bdev, start + offset, whence);

[Severity: High]
Can calling dm_bdev_seek_hole_data() here overflow the kernel stack on
stacked dm-linear devices?

Each stacked layer recurses synchronously through dm_blk_seek_hole_data()
-> linear_seek_hole_data() -> dm_bdev_seek_hole_data() ->
bdev_seek_hole_data() while nesting srcu_read_lock(&md->io_barrier), with
no depth limit in DM or the block layer.  Since dm_get_device() and
bd_link_disk_holder() only reject direct self-references, a 2-device cycle
(dm-0 -> dm-1 -> dm-0) or a deep acyclic chain causes deterministic stack
overflow and panic on lseek(SEEK_HOLE/SEEK_DATA), and fatal_signal_pending()
in dm_blk_seek_hole_data() is never reached before returning.  Normal bio
I/O avoids this via current->bio_list; enforcing a recursion depth limit
would prevent the crash.

[Severity: Medium]
Does forwarding without a ti->len bound cause quadratic or exponential
scans while holding md->io_barrier SRCU?

Because dm_bdev_seek_hole_data() and ->seek_hole_data() take no length
limit, when a target slice has no match, each linear target over a loop
device scans the backing file's extent tree all the way to EOF via
iomap_seek_hole(), and dm_blk_seek_hole_data() discards results >=3D len and
repeats for the next target.  Over stacked multi-target dm-linear tables,
this walks inner targets O(M * N log N) or O(K^D log K) times while
holding srcu_read_lock(&md->io_barrier) without cond_resched(), stalling
dm_sync_table() and __dm_suspend() and risking soft lockups on
non-preemptible kernels.  Passing a maximum length bound down through
dm_bdev_seek_hole_data() and checking cond_resched() in the target loop
would bound the walk.

[Severity: Medium]
Can linear_seek_hole_data() report past-EOF ranges as holes when a parent
disk shrinks underneath an open partition?

set_capacity() updates only disk->part0 and leaves bdev_nr_bytes() on
existing open partitions unchanged.  When a parent disk shrinks below a
partition's end, bdev_seek_hole_data() does not clamp size to
bdev_nr_bytes(disk->part0) - start, and dm_bdev_seek_hole_data() clamps
-ENXIO to the stale partition size instead of the shrunk parent end.  A
SEEK_DATA query on dm-linear over that partition then returns -ENXIO,
reporting the past-EOF region (which fails I/O with -EIO) as a hole.
Bounding the effective partition size by max_t(loff_t,
bdev_nr_bytes(disk->part0) - start, 0) in both bdev_seek_hole_data() and
dm_bdev_seek_hole_data() would avoid this.

[Severity: Medium]
Can dm_bdev_seek_hole_data()'s unlocked size sampling race with a
shrink-then-grow resize and report live data as a hole?

dm_bdev_seek_hole_data() reads bdev_nr_bytes(bdev) before and after
bdev_seek_hole_data(), while bdev_seek_hole_data() reads it a third time
independently:

CPU0 (SEEK_HOLE on 100M all-data)   CPU1 (resize underlying bdev)
dm_bdev_seek_hole_data()
  size =3D bdev_nr_bytes() // 100M
                                    shrink bdev to 50M
  bdev_seek_hole_data()
    size =3D bdev_nr_bytes() // 50M
    ->seek_hole_data() // LLONG_MAX
    return 50M (transient EOF)
                                    grow bdev back to 100M (live data)
  size =3D min(100M, 100M) // 100M
  ret (50M) < size (100M)
  return 50M  <-- false hole

Similarly, a SEEK_DATA query over [0, 50M) hole and [50M, 100M) live data
sees -ENXIO during the transient shrink and clamps it to 100M, skipping
live data in [50M, 100M).  The same unlocked bdev_nr_bytes() clamping also
misses parent-disk shrinks on open partitions, reporting past-part0 ranges
as holes on SEEK_DATA while SEEK_HOLE treats them as data.

[Severity: Medium]
Does forwarding queries to a loop device hit a data race on
lo->lo_seek_file->f_pos and an unordered lo->lo_offset read in
lo_seek_hole_data()?

Two threads seeking separate fds on the same dm-linear device (or two
dm-linear targets over the same loop device) invoke vfs_llseek()
concurrently on the shared lo->lo_seek_file without f_pos_lock.  Backing
filesystems such as ext4_llseek() drop inode_lock_shared() before calling
vfs_setpos(), causing unlocked read-compare-write races on file->f_pos.

In addition, lo_seek_hole_data() loads lo->lo_offset before checking
READ_ONCE(lo->lo_state) !=3D Lo_bound and smp_rmb(), and without
synchronizing against loop_set_status(), so a concurrent loop_configure()
or LOOP_SET_STATUS can cause a stale or torn offset to query the wrong
backing-file range and report false holes.

> +	if (ret < 0 || ret =3D=3D LLONG_MAX)
> +		return ret;
> +	return ret - start;
> +}

[Severity: Medium]
Can start, start + offset, or ret - start overflow signed loff_t when
lc->start is large?

linear_ctr() accepts any 64-bit sector_t for lc->start, and
device_area_is_invalid() skips start/len checks when the underlying device
has size 0 at table load time (such as an unbound loop device).  For
lc->start =3D 1ULL << 55, start wraps to 0 and can report a hole at offset 0
even though actual I/O maps past EOF and fails with -EIO.

For lc->start =3D 0x00ffffffffffffffULL (start =3D -512) or lc->start =3D
LLONG_MAX >> SECTOR_SHIFT with offset =3D 512, start + offset becomes
negative; if the underlying bdev does not implement ->seek_hole_data,
bdev_seek_hole_data() returns -EOPNOTSUPP before checking pos < 0 and
dm_bdev_seek_hole_data() echoes the negative pos back verbatim, leaking
values like -ERESTARTSYS (-512) or LLONG_MIN to userspace.  Even when the
bdev supports ->seek_hole_data, ret - start can go negative or overflow.
Validating lc->start and checking for overflow before shifting and adding
would prevent this.

[ ... ]

> @@ -201,11 +214,12 @@ static size_t linear_dax_recovery_write(struct dm_t=
arget *ti, pgoff_t pgoff,
> =20
>  static struct target_type linear_target =3D {
>  	.name   =3D "linear",
> -	.version =3D {1, 5, 0},
> +	.version =3D {1, 6, 0},
>  	.features =3D DM_TARGET_PASSES_INTEGRITY | DM_TARGET_NOWAIT |
>  		    DM_TARGET_ZONED_HM | DM_TARGET_PASSES_CRYPTO |
>  		    DM_TARGET_ATOMIC_WRITES,
>  	.report_zones =3D linear_report_zones,
> +	.seek_hole_data =3D linear_seek_hole_data,

[Severity: Medium]
Does unconditionally setting .seek_hole_data on linear_target break the
-EOPNOTSUPP contract for dm-linear volumes over regular disks?

dm_table_reports_holes() only checks whether any target has a non-NULL
type->seek_hole_data, and dm_bdev_seek_hole_data() converts -EOPNOTSUPP
from the underlying device into an all-data answer.  As a result, every
dm-linear or LVM volume over NVMe, SCSI, SATA, or dm-crypt now reports
itself as all data instead of returning -EOPNOTSUPP as established in
commit "block: support SEEK_DATA and SEEK_HOLE on block devices".

Because callers never receive -EOPNOTSUPP to stop probing, every
SEEK_DATA/SEEK_HOLE call runs filemap_fdatawrite_range() and
filemap_fdatawait_range_keep_errors() over the entire remaining dirty page
cache in blkdev_seek_hole_data() and walks all remaining targets.
Checking whether the underlying device actually reports holes before
advertising support in dm_table_reports_holes() would preserve
-EOPNOTSUPP.

[Severity: Medium]
Can enabling seek_hole_data on linear_target expose a missing suspend
check in dm_blk_seek_hole_data() that races with __bind()?

Unlike dm_prepare_ioctl() and dm_blk_report_zones(),
dm_blk_seek_hole_data() acquires the live table without checking
dm_suspended_md(md) or DMF_BLOCK_IO_FOR_SUSPEND.  During an online grow
with clean page cache:

CPU0 (dm_swap_table -> __bind)      CPU1 (lseek SEEK_DATA)
set_capacity(md->disk, new_size)
dm_table_set_restrictions() // sleeps
                                    bdev_seek_hole_data()
                                      size =3D bdev_nr_bytes() // new_size
                                      dm_blk_seek_hole_data()
                                        map =3D old_map // [0, old_size)
                                        dm_table_find_target() // NULL
                                        return LLONG_MAX
                                      return -ENXIO  <-- false hole
rcu_assign_pointer(md->map, t)

Valid data in [old_size, new_size) is reported as a hole, and target
->seek_hole_data() callbacks can also execute while the device is
suspended after dm_table_postsuspend_targets().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798220518.gi=
t.lars.ellenberg@linbit.com?part=3D4
