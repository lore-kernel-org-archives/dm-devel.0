Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798221666;
	b=kC/Fh75KU7ijEUbXfTr2get9X9SrZYBzGamL7jmF1DXRZzisjybtYrAtJFMdNB/RXzQu
	 w3P8SONYh3XZ565LFoWMF7R+hP5U3h7ksbkCfUShVKAREHnXbqrNo50PJ9lTWVu35mGJE
	 6hP5Hzf8G6bsq4G5Ae5KrqwdLag41rTxl5A6BKsXOctsK/SBhfDtXeKaVvlA/+T/GSpQ9
	 qximacQD2+G2Jd/bKeW6a1qSvomGR3WvkQTW6p2w7WmnxRvkUgZ2m2uYzALmZFcCFHmfQ
	 b0VGhPOkVBlC/IqUz7xDhoRB5yKrTOsyj3O0KW+Pu1atzjYxjUR95nSYeZa0gNHXaEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798221666;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SgfLqyeVdZ+aNX0e9BZ7JyNfjCW6t0kx2FPBvfYB+u0=;
	b=JunRYnphVzk1ZBlegFKrW0WTu5y5UoAR1N+70LJ5OQqfLXCLjZw9dkzjoEB7bHzdn0SZ
	 jfXcGEuSQjdRkpQfJLtfXSrDuPfaCWDjMz1Q39YvplFKpL2jdJ103MSy/YM5Xqb2Wg+FD
	 MJgMGTrGqXZSs6m7vQff1GoRhAzEgTnZgnIVESJikcwqln41HdwvBW7BOG3NFZCxICPR9
	 tTb13wI40Qa5kOZmTg+eoGHGXSF2PU5b0m+I/liAnPLWiJxyBP9oOfvDYpT1UFThgtKPZ
	 ZH5P7zU+rijBt4tBZxSdS8CCyd8Vm/XbpB/hLWrvWQ4ZKBhzUAp3HDooVDBC+6NezDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VpmJT7nU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AC19606A31A
	for <dm-devel@lists.linux.dev>; Fri, 25 Dec 2026 18:01:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VpmJT7nU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E4B81F000DA;
	Fri, 25 Dec 2026 18:01:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798221666;
	bh=SgfLqyeVdZ+aNX0e9BZ7JyNfjCW6t0kx2FPBvfYB+u0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VpmJT7nUmXLT41EYMngm9lsjjZLJiWkM/8bDzgOOYy6g58A8kaHdtPPRJxaPU5MkU
	 ZPwxKwJcNkV4JRZe3STKK9Ja9r3SSHhaekbfnTObNByys68PXXGqiNi/E5hwNc/Z/K
	 UdHwdivA6CQ97+8V3paGsdr6uL0OqBOaXH/LqsijKk5f70VZ1EStgPiP751vyENeDO
	 YDMilns+Us3GA690Od44EE7cvueRIKM1grPBHsyLKw+3z0X2E0hTxESiSSQS4sJ9zL
	 KWG71Uhm6U/nFwd+j0u7gSnnq6Js5CTKS9GiwiqEhETKRtFRYvRXtsS7XDg0qC8cIr
	 Jfr4Tp8QrWBSw==
Message-ID: <sashiko-outbox-288385@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 3/9] dm: support SEEK_DATA and SEEK_HOLE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lars Ellenberg" <lars.ellenberg@linbit.com>, "Jens Axboe" <axboe@kernel.dk>, "Alasdair
 Kergon" <agk@redhat.com>, "Mike Snitzer" <snitzer@kernel.org>, "Mikulas
 Patocka" <mpatocka@redhat.com>, "Benjamin Marzinski" <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev, "Stefan Hajnoczi" <stefanha@redhat.com>, "Eric
 Blake" <eblake@redhat.com>, "Christoph Hellwig" <hch@lst.de>, "Ming Lei" <tom.leiming@gmail.com>, "Ville
 Baillie" <ville@vmb-tech.com>
In-Reply-To: <6c08429d2dd574338a75f3d6bc1b0268681b21e5.1798220518.git.lars.ellenberg@linbit.com>
References: <cover.1798220518.git.lars.ellenberg@linbit.com>
 <6c08429d2dd574338a75f3d6bc1b0268681b21e5.1798220518.git.lars.ellenberg@linbit.com>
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
Date: Fri, 25 Dec 2026 18:01:05 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] dm: dm_blk_seek_hole_data() omits suspend checks before target
  calls
- [Medium] dm: unconditional seek_hole_data breaks -EOPNOTSUPP and
  forces writeback
- [Medium] dm: dm_bdev_seek_hole_data() ignores disk->part0 capacity for
  partitions
- [Medium] block: bdev_seek_hole_data() ignores disk->part0 bound for
  partitions
- [Medium] dm: ABA resize race in dm_bdev_seek_hole_data() reports false
  holes
- [Medium] dm: dm_blk_seek_hole_data() races with __bind() capacity
  update
- [Medium] dm: unbounded recursion in dm_blk_seek_hole_data() can
  overflow stack
- [Low] dm: per-call O(N) table scan and repeated B-tree lookups in
  seek_hole_data
--

commit b5d5e0991e6bc479e73059a1c864dc5e545f919e
Author: Lars Ellenberg <lars.ellenberg@linbit.com>

dm: support SEEK_DATA and SEEK_HOLE

This commit adds a ->seek_hole_data() callback to struct target_type,
wires up dm_blk_seek_hole_data() for bio-based device-mapper devices, and
exports dm_bdev_seek_hole_data() for targets that forward hole queries to
an underlying block device.

> diff --git a/drivers/md/dm.c b/drivers/md/dm.c
> index 27463872da0ab..435370cfb7d5c 100644
> --- a/drivers/md/dm.c
> +++ b/drivers/md/dm.c
> @@ -410,6 +410,95 @@ static int dm_blk_getgeo(struct gendisk *disk, struc=
t hd_geometry *geo)
>  	return dm_get_geometry(md, geo);
>  }
> =20
> +/**
> + * dm_bdev_seek_hole_data - bdev_seek_hole_data() for a target's device
> + * @bdev:	device that a target maps to
> + * @pos:	byte offset into @bdev
> + * @whence:	%SEEK_DATA or %SEEK_HOLE
> + *
> + * I/O past the end of @bdev fails, for example after @bdev shrank, so t=
hat
> + * range is data. A device without hole support is all data.
> + *
> + * Return: the offset into @bdev of the first data or hole at or after @=
pos,
> + * %LLONG_MAX if there is none, or a negative error.
> + */
> +loff_t dm_bdev_seek_hole_data(struct block_device *bdev, loff_t pos,
> +			      int whence)
> +{
> +	loff_t size =3D bdev_nr_bytes(bdev);
> +	loff_t ret;
> +
> +	ret =3D bdev_seek_hole_data(bdev, pos, whence);

[Severity: Medium]
Can bdev_seek_hole_data() report a hole past the end of a shrunk whole
disk when queried through a partition?

In commit "block: support SEEK_DATA and SEEK_HOLE on block devices",
bdev_seek_hole_data() checks start + pos against bdev_nr_bytes(disk->part0)
on entry, but clamps the driver's return value only against
bdev_nr_bytes(bdev):

block/bdev.c:bdev_seek_hole_data() {
    ...
	ret =3D disk->fops->seek_hole_data(disk, start + pos, whence);
	if (ret < 0)
		return ret;
	ret =3D max(ret - start, pos);
	if (ret >=3D size)
		return whence =3D=3D SEEK_DATA ? -ENXIO : size;
	return ret;
}

When a whole disk shrinks below start + size while a partition is open, a
driver returning the disk size (per the ->seek_hole_data() contract for
nothing found) or an offset past disk->part0 produces ret < size.  That
reports an unreachable range where reads fail with I/O errors as a hole
inside the partition.

> +	if (ret =3D=3D -EOPNOTSUPP)
> +		return whence =3D=3D SEEK_DATA ? pos : LLONG_MAX;
> +	if (ret < 0 && ret !=3D -ENXIO)
> +		return ret;
> +
> +	/* before and after the query: a concurrent resize never adds a hole */
> +	size =3D min(size, bdev_nr_bytes(bdev));
> +	if (whence =3D=3D SEEK_HOLE)
> +		return ret =3D=3D -ENXIO || ret >=3D size ? LLONG_MAX : ret;
> +	if (ret =3D=3D -ENXIO || ret > size)
> +		ret =3D size;
> +	return max(ret, pos);
> +}

[Severity: Medium]
Does dm_bdev_seek_hole_data() also miss the disk->part0 capacity bound for
partitions?

set_capacity() updates only disk->part0 and leaves open partition
bdev_nr_bytes(bdev) unchanged.  When a DM target maps a partition on a
shrunk or dead disk, bdev_seek_hole_data() returns -ENXIO for offsets past
disk->part0, and dm_bdev_seek_hole_data() turns that -ENXIO into
bdev_nr_bytes(bdev) for SEEK_DATA (and compares against bdev_nr_bytes(bdev)
for SEEK_HOLE).  That reports unbacked sectors where reads fail with I/O
errors as holes, so sparse-copy tools can synthesize zeroes instead of
seeing the read error.

[Severity: Medium]
Can a shrink-then-grow resize around bdev_seek_hole_data() cause
dm_bdev_seek_hole_data() to report allocated data as a hole?

bdev_seek_hole_data() reads its own snapshot of bdev_nr_bytes(bdev) and
uses it to return virtual EOF (or -ENXIO) without exposing that snapshot:

CPU0                                  CPU1
dm_bdev_seek_hole_data(..., SEEK_HOLE)
  size =3D bdev_nr_bytes(bdev) /*100M*/
                                      shrink bdev to 50M
  bdev_seek_hole_data(bdev, 0, ...)
    size =3D bdev_nr_bytes(bdev) /*50M*/
    returns 50M (virtual EOF)
                                      grow bdev to 100M (with data)
  size =3D min(100M, 100M) /* 100M */
  ret (50M) < size (100M) -> 50M      <-- false hole

The same race affects SEEK_DATA: a transient -ENXIO during the shrink is
clamped to the regrown size, falsely claiming the range is a hole and
allowing sparse-copy tools to skip allocated data.

> +EXPORT_SYMBOL_GPL(dm_bdev_seek_hole_data);
> +
> +static bool dm_table_reports_holes(struct dm_table *t)
> +{
> +	for (unsigned int i =3D 0; i < t->num_targets; i++)
> +		if (dm_table_get_target(t, i)->type->seek_hole_data)
> +			return true;
> +	return false;
> +}
> +
> +static loff_t dm_blk_seek_hole_data(struct gendisk *disk, loff_t pos,
> +				    int whence)
> +{
> +	struct mapped_device *md =3D disk->private_data;
> +	struct dm_target *ti;
> +	struct dm_table *map;
> +	loff_t begin, len, ret =3D -ENXIO;
> +	int srcu_idx;
> +
> +	map =3D dm_get_live_table(md, &srcu_idx);
> +	if (!map)
> +		goto out;

[Severity: High]
Does dm_blk_seek_hole_data() need to check for device suspension before
calling target callbacks?

Sibling entry points such as dm_blk_report_zones(), dm_prepare_ioctl(),
and dm_call_pr() check dm_suspended_md(md) and return -EAGAIN, while
dm_submit_bio() checks DMF_BLOCK_IO_FOR_SUSPEND.  Without checking
DMF_BLOCK_IO_FOR_SUSPEND, dm_suspended_md(md), and
dm_suspended_internally_md(md), target ->seek_hole_data() can run while
the device is suspended, during dm_table_postsuspend_targets() or
dm_internal_suspend_fast(), or after dm_swap_table() publishes a new table
before dm_resume() runs target preresume()/resume() hooks.

[Severity: Medium]
Can dm_blk_seek_hole_data() race with __bind() between set_capacity() and
publishing md->map?

CPU0                                  CPU1
__bind() (under suspend_lock)
  set_capacity(md->disk, new_size)
                                      bdev_seek_hole_data()
                                        pos < new_size -> enters DM
                                        dm_blk_seek_hole_data()
                                          dm_get_live_table() -> NULL
                                          returns -ENXIO  <-- false hole
  rcu_assign_pointer(md->map, t)

On initial bind, returning -ENXIO makes SEEK_DATA treat the newly bound
device as all hole.  On table growth, dm_table_find_target() on the old
table returns NULL and yields LLONG_MAX, which bdev_seek_hole_data() turns
into -ENXIO and falsely reports the extended range as a hole.  Rejecting
queries while suspended would close this window as well.

> +
> +	ret =3D -EOPNOTSUPP;
> +	if (!dm_table_reports_holes(map))
> +		goto out;
> +
> +	ret =3D LLONG_MAX;
> +	while ((ti =3D dm_table_find_target(map, pos >> SECTOR_SHIFT))) {

[Severity: Low]
Can dm_table_reports_holes() be precomputed at table load time, and can
the walk advance sequentially instead of repeating B-tree lookups?

dm_table_reports_holes() scans map->targets linearly on every SEEK_DATA
and SEEK_HOLE call, whereas struct dm_table is immutable after
dm_table_complete() and already has spare bitfield bits next to
flush_bypasses_map for an O(1) flag set in dm_table_add_target().
Likewise, adjoin() guarantees targets in map->targets[] are contiguous
with no gaps, so after one initial dm_table_find_target() lookup the loop
can step with ti++ instead of descending the table B-tree at every target
boundary.

> +		begin =3D (loff_t)ti->begin << SECTOR_SHIFT;
> +		len =3D (loff_t)ti->len << SECTOR_SHIFT;
> +
> +		ret =3D -EOPNOTSUPP;
> +		if (ti->type->seek_hole_data)
> +			ret =3D ti->type->seek_hole_data(ti, pos - begin, whence);

[Severity: Medium]
Can recursive ->seek_hole_data() calls across stacked DM or loop devices
overflow the kernel stack?

Unlike bio submission, which avoids recursion via current->bio_list,
forwarding targets call dm_bdev_seek_hole_data() -> bdev_seek_hole_data()
-> dm_blk_seek_hole_data() synchronously on the same stack with no depth
limit.  Neither dm_get_device() nor bd_link_disk_holder() prevents
multi-device cycles (such as dm-0 -> dm-1 -> dm-0) or caps stacking depth,
and loop_validate_file() does not catch cross-driver cycles (loop0 -> dm-0
-> loop0).  On a cycle, ti->type->seek_hole_data() never returns to the
fatal_signal_pending() check, overflowing the kernel stack.

[ ... ]

> @@ -3813,6 +3902,7 @@ static const struct block_device_operations dm_blk_=
dops =3D {
>  	.ioctl =3D dm_blk_ioctl,
>  	.getgeo =3D dm_blk_getgeo,
>  	.report_zones =3D dm_blk_report_zones,
> +	.seek_hole_data =3D dm_blk_seek_hole_data,
>  	.get_unique_id =3D dm_blk_get_unique_id,
>  	.pr_ops =3D &dm_pr_ops,
>  	.owner =3D THIS_MODULE

[Severity: Medium]
Does setting .seek_hole_data unconditionally on dm_blk_dops break
-EOPNOTSUPP semantics and force page-cache writeback on tables without
hole-reporting targets?

blkdev_seek_hole_data() checks bounds and flushes dirty page cache before
calling into the driver:

block/fops.c:blkdev_seek_hole_data() {
    ...
	if (!bdev->bd_disk->fops->seek_hole_data)
		return -EOPNOTSUPP;
	if (offset < 0 || offset >=3D bdev_nr_bytes(bdev))
		return -ENXIO;

	/* the driver does not see dirty page cache: write it back first */
	error =3D filemap_fdatawrite_range(file->f_mapping, offset, LLONG_MAX);
	if (error)
		return error;
	filemap_fdatawait_range_keep_errors(file->f_mapping, offset, LLONG_MAX);
    ...
}

Because fops->seek_hole_data is always non-NULL, out-of-range seeks
(including at EOF or on an empty DM device) return -ENXIO instead of
-EOPNOTSUPP.  In-range seeks synchronously write back and wait on all
dirty page cache across [offset, LLONG_MAX] before dm_blk_seek_hole_data()
returns -EOPNOTSUPP, which causes latency stalls, lets writeback errors
override -EOPNOTSUPP, and can block on suspended devices with dirty cache.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798220518.gi=
t.lars.ellenberg@linbit.com?part=3D3
